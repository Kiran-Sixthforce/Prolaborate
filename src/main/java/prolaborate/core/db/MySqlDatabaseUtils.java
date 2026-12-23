package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;
import java.util.concurrent.locks.ReentrantLock;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * MySQL implementation of the database smart-restore flow.

 * Prolaborate DB : table-level restore (UPDATE_TIME detection + baseline .sql dump).
 * EA DB          : row-level restore (binlog detection + ea_db_baseline database).

 * New OPTIONAL config keys (all have defaults unless stated):
 *   db.restore.allowed_hosts      REQUIRED. Comma separated hosts restore may run against.
 *   db.ea_baseline_database       default: ea_db_baseline
 *   mysqlbinlog.path              default: C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqlbinlog.exe
 *   mysqlbinlog.login_path        default: ea_restore
 *   ea.restore.fail_on_unsupported default: false (true = fail when a scenario touches an EA table
 *                                  that is not in EA_PRIMARY_KEYS; false = print a WARNING)
 */
public class MySqlDatabaseUtils implements DatabaseService {

    // =====================================================
    // 0. PATTERNS USED DURING CONFIG VALIDATION (must come first)
    // =====================================================

    private static final Pattern SAFE_NAME = Pattern.compile("[A-Za-z0-9_$]+");
    private static final Pattern SAFE_HOST = Pattern.compile("[A-Za-z0-9._-]+");
    private static final Pattern SAFE_PORT = Pattern.compile("\\d{1,5}");

    // =====================================================
    // 1. DATABASE CONFIGURATION
    // =====================================================

    private static final String dbHost = requireConfig("db.host", SAFE_HOST);
    private static final String dbPort = requireConfig("db.port", SAFE_PORT);
    private static final String dbUser = requireConfig("db.username", null);
    private static final String dbPassword = optionalRaw("db.password");

    private static final String prolaborateDB = requireConfig("db.prolaborate_database", SAFE_NAME);
    private static final String EA_DB = requireConfig("db.ea_database", SAFE_NAME);
    private static final String EA_BASELINE_DB = requireConfig("db.ea_baseline_database", SAFE_NAME);

    private static final long MYSQL_BINLOG_TIMEOUT_SECONDS = 120;
    private static final boolean VALIDATE_BASELINE =
            Boolean.parseBoolean(requireConfig("validate.baseline", SAFE_NAME));
    private static final boolean FAIL_ON_UNSUPPORTED_EA_TABLE =
            Boolean.parseBoolean(configOrDefault("ea.restore.fail_on_unsupported", "false"));

    // =====================================================
    // 2. DATABASE CONNECTION URLS
    // =====================================================
    // allowMultiQueries and autoReconnect were removed on purpose:
    //  - allowMultiQueries turns any injection into stacked statements.
    //  - autoReconnect can silently open a new session in the middle of a transaction, which loses the
    //    transaction AND the session-level FOREIGN_KEY_CHECKS=0 setting.
    // Credentials are passed separately to DriverManager, never inside the URL.

    private static String jdbcUrl(String database) {
        return "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + database
                + "?connectTimeout=30000"
                + "&socketTimeout=600000"
                + "&tcpKeepAlive=true";
    }

    static final String prolaborate_url = jdbcUrl(prolaborateDB);
    static final String ea_url = jdbcUrl(EA_DB);

    // =====================================================
    // 3. MYSQL BINLOG CONFIGURATION
    // =====================================================

    private static final String MYSQL_BINLOG = configOrDefault("mysqlbinlog.path",
            "C:\\Program Files\\MySQL\\MySQL Server 8.0\\bin\\mysqlbinlog.exe");
    private static final String BINLOG_LOGIN_PATH = configOrDefault("mysqlbinlog.login_path", "ea_restore");

    // =====================================================
    // 4. BASELINE CONFIGURATION
    // =====================================================

    static final String prolaborateBaselineSQL = readConfig("db.prolaborate_baseline.sql");

    private static final Set<String> prolaborateIgnoredTables = Set.of(
            "oidctokens",
            "userlogons"
    );

    /** Parsed baseline. Immutable once built, so it is safe to share between threads. */
    private static final class Baseline {
        private final Set<String> tables;
        private final Map<String, List<String>> inserts;

        private Baseline(Set<String> tables, Map<String, List<String>> inserts) {
            this.tables = Collections.unmodifiableSet(tables);
            this.inserts = Collections.unmodifiableMap(inserts);
        }
    }

    private static Baseline baselineCache; // guarded by the class lock (getBaseline is static synchronized)

    // Serialises restore operations inside this JVM. It does NOT isolate parallel scenarios from each
    // other; that has to be done in the hooks (see notes).
    private static final ReentrantLock RESTORE_LOCK = new ReentrantLock();

    // =====================================================
    // 5. SQL / BINLOG PARSING PATTERNS
    // =====================================================

    private static final Pattern INSERT_PATTERN = Pattern.compile(
            "^INSERT\\s+(?:IGNORE\\s+)?INTO\\s+(?:`?[\\w$]+`?\\.)?`?([\\w$]+)`?",
            Pattern.CASE_INSENSITIVE);

    private static final Pattern CREATE_TABLE_PATTERN = Pattern.compile(
            "^CREATE\\s+TABLE\\s+(?:IF\\s+NOT\\s+EXISTS\\s+)?(?:`?[\\w$]+`?\\.)?`?([\\w$]+)`?",
            Pattern.CASE_INSENSITIVE);

    private static final Pattern ROW_EVENT_PATTERN = Pattern.compile(
            "^###\\s+(UPDATE|INSERT INTO|DELETE FROM)\\s+`([^`]+)`\\.`([^`]+)`",
            Pattern.CASE_INSENSITIVE);

    // Possessive quantifier avoids catastrophic backtracking on odd input.
    private static final Pattern FIRST_COLUMN_PATTERN = Pattern.compile(
            "^###\\s+@1=(?:'((?:\\\\.|''|[^'\\\\])*+)'|(\\S+))");

    private static final Map<String, String> EA_PRIMARY_KEYS = Map.of(
            "t_objectproperties", "PropertyID",
            "t_connector", "Connector_ID",
            "t_xref", "XrefID",
            "t_connectortag", "PropertyID"
    );

    // =====================================================
    // 6. EA BINLOG TRACKING
    // =====================================================

    private final ThreadLocal<List<EaRowChange>> detectedEaRowChanges =
            ThreadLocal.withInitial(ArrayList::new);

    // =====================================================
    // CONFIG / SAFETY HELPERS
    // =====================================================

    /** ConfigReader.get() throws when a key is absent, so absent keys are mapped to null here. */
    private static String readConfig(String key) {
        try {
            return ConfigReader.get(key);
        } catch (RuntimeException keyNotFound) {
            return null;
        }
    }

    private static String requireConfig(String key, Pattern allowed) {
        String value = readConfig(key);
        if (value == null || value.isBlank()) {
            throw new IllegalStateException("Missing required config property: " + key);
        }
        value = value.trim();
        if (allowed != null && !allowed.matcher(value).matches()) {
            throw new IllegalStateException("Config property '" + key + "' contains unsupported characters.");
        }
        return value;
    }

    private static String configOrDefault(String key, String defaultValue) {
        String value = readConfig(key);
        return (value == null || value.isBlank()) ? defaultValue : value.trim();
    }

    /** Passwords are not trimmed and may legitimately be empty. */
    private static String optionalRaw(String key) {
        String value = readConfig(key);
        return value == null ? "" : value;
    }

    /** Quotes an identifier for MySQL. Identifiers cannot be bound as parameters. */
    static String quoteIdentifier(String identifier) {
        if (identifier == null || identifier.isEmpty() || identifier.indexOf('\0') >= 0) {
            throw new IllegalArgumentException("Invalid SQL identifier.");
        }
        return "`" + identifier.replace("`", "``") + "`";
    }

    /** Refuses to run destructive restore against a host that is not explicitly allowed. */
    private static void assertRestoreTargetAllowed() {
        Set<String> allowed = Arrays.stream(configOrDefault("db.restore.allowed_hosts", "").split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .map(s -> s.toLowerCase(Locale.ROOT))
                .collect(Collectors.toSet());

        if (allowed.isEmpty()) {
            throw new IllegalStateException(
                    "db.restore.allowed_hosts is not configured. Restore deletes data and will not run "
                            + "until the allowed (non-production) hosts are listed.");
        }
        if (!allowed.contains(dbHost.toLowerCase(Locale.ROOT))) {
            throw new IllegalStateException(
                    "Refusing to restore: host '" + dbHost + "' is not listed in db.restore.allowed_hosts.");
        }
    }

    /** Keeps error output short; SQL error messages can contain statement text / row data. */
    private static String safeMessage(Throwable t) {
        String message = t.getMessage();
        if (message == null) {
            return t.getClass().getSimpleName();
        }
        return message.length() > 300 ? message.substring(0, 300) + "..." : message;
    }

    private static double elapsedSeconds(long startTime) {
        return (System.nanoTime() - startTime) / 1_000_000_000.0;
    }

    // =====================================================
    // PROLABORATE DATABASE RESTORE
    // =====================================================

    @Override
    public String getCurrentDbTimestamp() throws Exception {
        try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT NOW()")) {

            return rs.next() ? rs.getString(1) : null;
        }
    }

    @Override
    public List<String> getProlaborateModifiedTables(String startTime) throws Exception {

        if (startTime == null || startTime.isBlank()) {
            throw new IllegalArgumentException("Start timestamp is required.");
        }

        List<String> modifiedTables = new ArrayList<>();

        String query =
                "SELECT TABLE_NAME " +
                        "FROM information_schema.tables " +
                        "WHERE TABLE_SCHEMA = ? " +
                        "AND TABLE_TYPE = 'BASE TABLE' " +
                        "AND UPDATE_TIME >= ?";

        try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword)) {

            // Fresh statistics instead of cached information_schema values.
            try (Statement stmt = conn.createStatement()) {
                stmt.execute("SET @@information_schema_stats_expiry = 0");
            }

            try (PreparedStatement ps = conn.prepareStatement(query)) {
                ps.setString(1, prolaborateDB);
                ps.setString(2, startTime);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        modifiedTables.add(rs.getString("TABLE_NAME"));
                    }
                }
            }
        }
        return modifiedTables;
    }

    @Override
    public void prolaborateSmartRestore(List<String> modifiedTables) throws Exception {
        long startTime = System.nanoTime();
        int modifiedCount = modifiedTables == null ? 0 : modifiedTables.size();
        int restoredCount = 0;
        int skippedCount = 0;
        String currentTable = null;

        System.out.println("\n========== DATABASE RESTORE STARTED ==========");
        System.out.println("Modified tables: " + modifiedCount);

        if (modifiedCount == 0) {
            System.out.println("No tables modified.");
            System.out.println("========== DATABASE RESTORE COMPLETED ==========");
            System.out.printf("Duration: %.1f seconds%n", elapsedSeconds(startTime));
            return;
        }

        assertRestoreTargetAllowed();

        RESTORE_LOCK.lock();
        try {
            Baseline baseline = getBaseline();

            // Validate everything BEFORE touching any data, and report all problems at once.
            List<String> toRestore = new ArrayList<>();
            List<String> notInBaseline = new ArrayList<>();

            for (String tableName : modifiedTables) {
                String normalized = tableName.toLowerCase(Locale.ROOT);

                if (prolaborateIgnoredTables.contains(normalized)) {
                    System.out.println("Skipping ignored table: " + tableName);
                    skippedCount++;
                } else if (!baseline.tables.contains(normalized)) {
                    notInBaseline.add(tableName);
                } else {
                    toRestore.add(tableName);
                }
            }

            if (!notInBaseline.isEmpty()) {
                throw new IllegalStateException(
                        "Modified tables not found in baseline SQL (no data was changed): " + notInBaseline);
            }

            try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword);
                 Statement stmt = conn.createStatement()) {

                stmt.execute("SET FOREIGN_KEY_CHECKS = 0");
                conn.setAutoCommit(false);

                try {
                    for (String tableName : toRestore) {
                        currentTable = tableName;

                        System.out.print("Restoring: " + tableName + " ... ");

                        stmt.execute("DELETE FROM " + quoteIdentifier(tableName));

                        List<String> inserts = baseline.inserts.getOrDefault(
                                tableName.toLowerCase(Locale.ROOT), Collections.emptyList());

                        for (String insert : inserts) {
                            stmt.executeUpdate(insert);
                        }

                        System.out.println("SUCCESS");
                        restoredCount++;
                    }

                    currentTable = null;
                    conn.commit();

                } catch (Exception e) {
                    try {
                        conn.rollback();
                    } catch (SQLException rollbackException) {
                        e.addSuppressed(rollbackException);
                    }
                    throw e;

                } finally {
                    try {
                        stmt.execute("SET FOREIGN_KEY_CHECKS = 1");
                    } catch (SQLException fkException) {
                        System.err.println("WARNING: Failed to reset FOREIGN_KEY_CHECKS: "
                                + safeMessage(fkException));
                    }
                }
            }

            System.out.println("Restored: " + restoredCount + ", skipped: " + skippedCount);
            System.out.println("========== DATABASE RESTORE COMPLETED ==========");
            System.out.printf("Duration: %.1f seconds%n", elapsedSeconds(startTime));

        } catch (Exception e) {
            System.err.println();
            if (currentTable != null) {
                System.err.println("Restoration FAILED for table: " + currentTable
                        + " (transaction rolled back, no table was changed)");
            } else {
                System.err.println("Database restoration FAILED.");
            }
            System.err.println("Reason: " + safeMessage(e));
            System.err.println("Tables processed before failure (rolled back): " + restoredCount
                    + ", skipped: " + skippedCount);
            System.err.printf("Duration before failure: %.1f seconds%n", elapsedSeconds(startTime));
            throw e;

        } finally {
            RESTORE_LOCK.unlock();
        }
    }

    // =====================================================
    // PROLABORATE BASELINE SQL LOADING
    // =====================================================

    /** Parsed once per JVM; the old version re-parsed the whole dump after every scenario. */
    private static synchronized Baseline getBaseline() throws Exception {
        if (baselineCache == null) {
            baselineCache = loadBaseline();
        }
        return baselineCache;
    }

    private static Baseline loadBaseline() throws Exception {

        if (prolaborateBaselineSQL == null || prolaborateBaselineSQL.isBlank()) {
            throw new IllegalStateException("Config property db.prolaborate_baseline.sql is not set.");
        }

        Path path = Paths.get(prolaborateBaselineSQL).toAbsolutePath();

        if (!Files.isRegularFile(path)) {
            throw new IllegalStateException("Baseline SQL file not found: " + path);
        }

        String sqlContent = Files.readString(path, StandardCharsets.UTF_8);
        if (!sqlContent.isEmpty() && sqlContent.charAt(0) == '\uFEFF') {
            sqlContent = sqlContent.substring(1); // strip UTF-8 BOM
        }
        sqlContent = removeComments(sqlContent);

        List<String> statements = splitSqlStatements(sqlContent);
        Map<String, List<String>> tableInserts = new HashMap<>();
        Set<String> baselineTables = new HashSet<>();

        for (String sql : statements) {
            String trimmed = sql.trim();

            Matcher createMatcher = CREATE_TABLE_PATTERN.matcher(trimmed);
            if (createMatcher.find()) {
                baselineTables.add(createMatcher.group(1).toLowerCase(Locale.ROOT));
            }

            if (!INSERT_PATTERN.matcher(trimmed).find()) {
                continue;
            }

            String table = extractTableName(trimmed);
            if (table.isEmpty()) {
                throw new IllegalStateException("Unable to extract table name from a baseline INSERT statement.");
            }

            tableInserts.computeIfAbsent(table.toLowerCase(Locale.ROOT), key -> new ArrayList<>())
                    .add(trimmed);
        }

        if (VALIDATE_BASELINE) {
            validateProlaborateBaseline(baselineTables, tableInserts);
        }

        return new Baseline(baselineTables, tableInserts);
    }

    private static void validateProlaborateBaseline(
            Set<String> baselineTables,
            Map<String, List<String>> tableInserts) throws Exception {

        Set<String> tablesWithoutInserts = new TreeSet<>(baselineTables);
        tablesWithoutInserts.removeAll(tableInserts.keySet());

        System.out.println("\n========== PROLABORATE BASELINE VALIDATION ==========");
        System.out.println("Total baseline tables: " + baselineTables.size());
        System.out.println("Tables containing INSERT statements: " + tableInserts.size());
        System.out.println("Tables without INSERT statements: " + tablesWithoutInserts.size());

        if (!tablesWithoutInserts.isEmpty()) {
            try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword)) {

                System.out.println("\nTables without INSERT statements:");

                for (String table : tablesWithoutInserts) {
                    long recordCount = getTableRecordCount(conn, table);
                    System.out.println(" - " + table + " | Current DB records: " + recordCount);
                }
            }
        }

        System.out.println("=====================================================");
    }

    private static long getTableRecordCount(Connection conn, String tableName) throws SQLException {

        String query = "SELECT COUNT(*) FROM " + quoteIdentifier(tableName);

        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            return rs.next() ? rs.getLong(1) : 0;
        }
    }

    // =====================================================
    // SQL DUMP PARSING HELPERS
    // =====================================================

    /**
     * Removes -- , # and block comments while leaving quoted text untouched.
     * Note: /*! ... *&#47; conditional comments are removed too; only INSERT / CREATE TABLE statements
     * are used from the dump, so that is harmless.
     */
    static String removeComments(String sql) {

        StringBuilder result = new StringBuilder(sql.length());

        boolean singleQuote = false;
        boolean doubleQuote = false;
        boolean backtick = false;
        boolean lineComment = false;
        boolean blockComment = false;

        for (int i = 0; i < sql.length(); i++) {

            char current = sql.charAt(i);
            char next = (i + 1 < sql.length()) ? sql.charAt(i + 1) : '\0';

            if (lineComment) {
                if (current == '\n' || current == '\r') {
                    lineComment = false;
                    result.append(current);
                }
                continue;
            }

            if (blockComment) {
                if (current == '*' && next == '/') {
                    blockComment = false;
                    i++;
                }
                continue;
            }

            if (!singleQuote && !doubleQuote && !backtick) {

                if (current == '-' && next == '-'
                        && (i + 2 >= sql.length() || Character.isWhitespace(sql.charAt(i + 2)))) {
                    lineComment = true;
                    i++;
                    continue;
                }

                if (current == '#') {
                    lineComment = true;
                    continue;
                }

                if (current == '/' && next == '*') {
                    blockComment = true;
                    i++;
                    continue;
                }
            }

            result.append(current);

            if (current == '\\' && !backtick && (singleQuote || doubleQuote) && i + 1 < sql.length()) {
                result.append(sql.charAt(++i));
                continue;
            }

            if (current == '\'' && !doubleQuote && !backtick) {
                if (singleQuote && next == '\'') {
                    result.append(sql.charAt(++i));
                } else {
                    singleQuote = !singleQuote;
                }
            } else if (current == '"' && !singleQuote && !backtick) {
                if (doubleQuote && next == '"') {
                    result.append(sql.charAt(++i));
                } else {
                    doubleQuote = !doubleQuote;
                }
            } else if (current == '`' && !singleQuote && !doubleQuote) {
                if (backtick && next == '`') {
                    result.append(sql.charAt(++i));
                } else {
                    backtick = !backtick;
                }
            }
        }

        return result.toString();
    }

    static String extractTableName(String sql) {
        Matcher matcher = INSERT_PATTERN.matcher(sql);
        return matcher.find() ? matcher.group(1) : "";
    }

    /**
     * Splits on ';' outside quotes. Backslash escapes are handled BEFORE the doubled-quote check.
     * The previous version looked at the doubled-quote case first, so a value ending in an escaped
     * apostrophe, written by mysqldump as 'abc\'' , left the string "open" and swallowed the
     * following statements.
     */
    static List<String> splitSqlStatements(String sql) {
        List<String> statements = new ArrayList<>();
        StringBuilder current = new StringBuilder();

        char quote = 0;
        int length = sql.length();

        for (int i = 0; i < length; i++) {
            char c = sql.charAt(i);

            if (quote != 0) {
                current.append(c);

                if (c == '\\' && quote != '`' && i + 1 < length) {
                    current.append(sql.charAt(++i)); // escaped character, never a terminator
                } else if (c == quote) {
                    if (i + 1 < length && sql.charAt(i + 1) == quote) {
                        current.append(sql.charAt(++i)); // doubled quote inside the literal
                    } else {
                        quote = 0;
                    }
                }
            } else if (c == '\'' || c == '"' || c == '`') {
                quote = c;
                current.append(c);
            } else if (c == ';') {
                String statement = current.toString().trim();
                if (!statement.isEmpty()) {
                    statements.add(statement);
                }
                current.setLength(0);
            } else {
                current.append(c);
            }
        }

        String remaining = current.toString().trim();
        if (!remaining.isEmpty()) {
            statements.add(remaining);
        }

        return statements;
    }

    // =====================================================
    // SHARED DATABASE CONNECTION HELPER
    // =====================================================

    private static Connection getConnectionWithRetry(String url, String user, String password)
            throws InterruptedException {

        SQLException lastException = null;

        for (int i = 1; i <= 3; i++) {
            try {
                return DriverManager.getConnection(url, user, password);

            } catch (SQLException e) {
                lastException = e;

                System.err.println("Database connection attempt " + i + " failed: " + safeMessage(e));

                // Wrong credentials will not fix themselves; do not retry (avoids account lock-outs).
                if ("28000".equals(e.getSQLState())) {
                    break;
                }

                if (i < 3) {
                    try {
                        Thread.sleep(2000);
                    } catch (InterruptedException interrupted) {
                        Thread.currentThread().interrupt();
                        throw interrupted;
                    }
                }
            }
        }

        throw new RuntimeException("Unable to connect to the database.", lastException);
    }

    // =====================================================
    // EA DATABASE PROPERTY UPDATE UTILITY
    // =====================================================

    @Override
    public void updateObjectProperty(String objectId, String propertyName, String value) throws Exception {

        // NOT (Value <=> ?) is NULL-safe; the old "Value != ?" never matched rows where Value IS NULL.
        String query =
                "UPDATE " + eaTable("t_objectproperties") + " " +
                        "SET `Value` = ? " +
                        "WHERE `Property` = ? " +
                        "AND `Object_ID` = ? " +
                        "AND NOT (`Value` <=> ?)";

        try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword);
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, value);
            ps.setString(2, propertyName);
            ps.setString(3, objectId);
            ps.setString(4, value);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("Updated EA property '" + propertyName
                        + "' for Object_ID=" + objectId + ".");
            }
        }
    }

    // =====================================================
    // EA BINLOG POSITION
    // =====================================================

    @Override
    public String getEaBinlogPosition() throws Exception {

        try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword)) {
            try {
                // MySQL 8.2+ (the only form that exists in 8.4+)
                return readBinlogStatus(conn, "SHOW BINARY LOG STATUS");
            } catch (SQLException newSyntaxUnavailable) {
                // MySQL 8.0 / 8.1
                return readBinlogStatus(conn, "SHOW MASTER STATUS");
            }
        }
    }

    private static String readBinlogStatus(Connection conn, String statement) throws SQLException {
        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(statement)) {

            if (rs.next()) {
                return rs.getString("File") + ":" + rs.getLong("Position");
            }
            throw new IllegalStateException(
                    "Unable to retrieve MySQL binary log position (is log_bin enabled?).");
        }
    }

    private List<String> getAvailableBinlogFiles() throws Exception {

        List<String> binlogFiles = new ArrayList<>();

        try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SHOW BINARY LOGS")) {

            while (rs.next()) {
                binlogFiles.add(rs.getString("Log_name"));
            }
        }

        return binlogFiles;
    }

    // =====================================================
    // EA CHANGE DETECTION
    // =====================================================

    @Override
    public List<String> getEaModifiedTables(String startPosition, String endPosition) throws Exception {

        detectedEaRowChanges.remove();

        String[] start = parseBinlogPosition(startPosition);
        String[] end = parseBinlogPosition(endPosition);

        String startFile = start[0];
        long startPos = Long.parseLong(start[1]);

        String endFile = end[0];
        long endPos = Long.parseLong(end[1]);

        if (startFile.equals(endFile)) {
            if (startPos == endPos) {
                // Nothing was written to the binlog during the scenario. This is NOT an error
                // (the old code threw here, failing every scenario that did not change the server).
                System.out.println("No binary log activity during the scenario.");
                return new ArrayList<>();
            }
            if (startPos > endPos) {
                throw new IllegalArgumentException("End position is before start position.");
            }
        }

        List<String> availableBinlogs = getAvailableBinlogFiles();

        if (!availableBinlogs.contains(startFile)) {
            throw new IllegalStateException("Starting binary log file is not available: " + startFile);
        }
        if (!availableBinlogs.contains(endFile)) {
            throw new IllegalStateException("Ending binary log file is not available: " + endFile);
        }

        int startIndex = availableBinlogs.indexOf(startFile);
        int endIndex = availableBinlogs.indexOf(endFile);

        if (startIndex > endIndex) {
            throw new IllegalArgumentException("End binary log file occurs before start binary log file.");
        }

        EaBinlogParser parser = new EaBinlogParser();

        for (int i = startIndex; i <= endIndex; i++) {
            String currentFile = availableBinlogs.get(i);
            long currentStart = (i == startIndex) ? startPos : 4;
            Long currentStop = (i == endIndex) ? endPos : null;

            parser.startNewFile();
            runMysqlBinlog(currentFile, currentStart, currentStop, parser);
        }

        detectedEaRowChanges.get().addAll(parser.changes());

        // Tables the scenario touched that this framework cannot restore. Previously these were
        // dropped silently by the parser, leaving the EA data dirty with no warning.
        Set<String> unsupported = new TreeSet<>(parser.touchedTables());
        unsupported.removeAll(EA_PRIMARY_KEYS.keySet());

        if (!unsupported.isEmpty()) {
            String message = "Scenario modified EA tables that are NOT restorable "
                    + "(not in EA_PRIMARY_KEYS): " + unsupported;
            if (FAIL_ON_UNSUPPORTED_EA_TABLE) {
                throw new IllegalStateException(message);
            }
            System.err.println("WARNING: " + message);
        }

        return new ArrayList<>(parser.touchedTables());
    }

    // =====================================================
    // EA DATABASE SMART RESTORE
    // =====================================================

    @Override
    public void eaSmartRestore(List<String> modifiedTables) throws Exception {

        List<EaRowChange> changes = new ArrayList<>(detectedEaRowChanges.get());
        detectedEaRowChanges.remove();

        if (changes.isEmpty()) {
            System.out.println("No restorable EA row changes detected. Restore skipped.");
            return;
        }

        if (modifiedTables == null || modifiedTables.isEmpty()) {
            throw new IllegalStateException("EA row changes detected, but modified tables list is empty.");
        }

        assertRestoreTargetAllowed();

        RESTORE_LOCK.lock();
        try {
            System.out.println("\n========== EA SMART RESTORE STARTED ==========");

            // One restore per (table, primary key). The decision below is state based, so event order
            // does not matter (insert-then-delete => skip, update-then-update => single restore).
            Map<String, EaRowChange> uniqueRecords = new LinkedHashMap<>();
            for (EaRowChange change : changes) {
                String recordKey = change.getTableName().toLowerCase(Locale.ROOT) + ":" + change.getPrimaryKey();
                uniqueRecords.put(recordKey, change);
            }

            try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword)) {

                conn.setAutoCommit(false);

                try {
                    for (EaRowChange change : uniqueRecords.values()) {
                        restoreSingleRecord(conn, change.getTableName(), change.getPrimaryKey());
                    }
                    conn.commit();

                } catch (Exception e) {
                    try {
                        conn.rollback();
                    } catch (SQLException rollbackException) {
                        e.addSuppressed(rollbackException);
                    }
                    System.err.println("EA restore FAILED and was rolled back: " + safeMessage(e));
                    throw e;
                }
            }

            System.out.println("========== EA SMART RESTORE COMPLETED ==========");

        } finally {
            RESTORE_LOCK.unlock();
        }
    }

    private void restoreSingleRecord(Connection conn, String tableName, String primaryKey) throws Exception {

        System.out.println("Restoring " + tableName + " | PrimaryKey: " + primaryKey);

        Map<String, Object> baselineRecord = getEaBaselineRecord(conn, tableName, primaryKey);
        boolean currentRecordExists = doesEaRecordExist(conn, tableName, primaryKey);

        if (baselineRecord.isEmpty()) {
            if (currentRecordExists) {
                deleteEaInsertedRecord(conn, tableName, primaryKey);
                System.out.println("SUCCESS: Removed newly inserted record from " + tableName
                        + " | PrimaryKey: " + primaryKey);
            } else {
                System.out.println("SKIPPED: Record absent in both baseline and current DB. Table: "
                        + tableName + " | PrimaryKey: " + primaryKey);
            }
        } else if (currentRecordExists) {
            restoreEaRecord(conn, tableName, baselineRecord);
            System.out.println("SUCCESS: Restored original record in " + tableName
                    + " | PrimaryKey: " + primaryKey);
        } else {
            restoreDeletedEaRecord(conn, tableName, baselineRecord);
            System.out.println("SUCCESS: Reinserted deleted record into " + tableName
                    + " | PrimaryKey: " + primaryKey);
        }
    }

    // =====================================================
    // EA BINLOG EXECUTION AND POSITION PARSING
    // =====================================================

    /**
     * Runs mysqlbinlog and feeds the "###" row-event lines straight into the parser, so the full
     * decoded output is never held in memory. Non-"###" lines (errors / warnings) are kept only as a
     * bounded tail for the failure message. Decoded row data is never logged.
     */
    private void runMysqlBinlog(String binlogFile, long startPosition, Long stopPosition,
                                EaBinlogParser parser) throws Exception {

        List<String> command = new ArrayList<>();

        command.add(MYSQL_BINLOG);
        command.add("--login-path=" + BINLOG_LOGIN_PATH);
        command.add("--read-from-remote-server");
        command.add("--host=" + dbHost);
        command.add("--port=" + dbPort);
        command.add("--start-position=" + startPosition);

        if (stopPosition != null) {
            command.add("--stop-position=" + stopPosition);
        }

        command.add("--base64-output=DECODE-ROWS");
        command.add("-vv");
        command.add(binlogFile); // validated against SHOW BINARY LOGS by the caller

        ProcessBuilder processBuilder = new ProcessBuilder(command);
        processBuilder.redirectErrorStream(true);

        Process process = processBuilder.start();
        process.getOutputStream().close();

        Deque<String> tail = new ArrayDeque<>();
        AtomicReference<Throwable> readerError = new AtomicReference<>();

        Thread reader = new Thread(() -> {
            try (BufferedReader in = new BufferedReader(
                    new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8))) {

                String line;
                while ((line = in.readLine()) != null) {
                    if (line.startsWith("###")) {
                        parser.accept(line);
                    } else {
                        synchronized (tail) {
                            if (tail.size() >= 30) {
                                tail.removeFirst();
                            }
                            tail.addLast(line);
                        }
                    }
                }
            } catch (Throwable t) {
                readerError.set(t);
            }
        }, "mysqlbinlog-reader");

        reader.setDaemon(true);
        reader.start();

        boolean completed;
        try {
            completed = process.waitFor(MYSQL_BINLOG_TIMEOUT_SECONDS, TimeUnit.SECONDS);
        } catch (InterruptedException e) {
            process.destroyForcibly();
            Thread.currentThread().interrupt();
            throw e;
        }

        if (!completed) {
            process.destroyForcibly();
            reader.join(2000);
            throw new RuntimeException("mysqlbinlog execution timed out after "
                    + MYSQL_BINLOG_TIMEOUT_SECONDS + " seconds. Binlog file: " + binlogFile);
        }

        reader.join(10_000);
        if (reader.isAlive()) {
            process.getInputStream().close();
            reader.join(2000);
        }

        if (readerError.get() != null) {
            throw new IllegalStateException("Failed while reading mysqlbinlog output.", readerError.get());
        }

        int exitCode = process.exitValue();
        if (exitCode != 0) {
            String details;
            synchronized (tail) {
                details = String.join("\n", tail);
            }
            throw new RuntimeException("mysqlbinlog execution failed (exit code " + exitCode + "): " + details);
        }
    }

    static String[] parseBinlogPosition(String position) {

        if (position == null || !position.contains(":")) {
            throw new IllegalArgumentException("Invalid binary log position: " + position);
        }

        String[] parts = position.split(":", 2);

        if (!parts[0].matches("[a-zA-Z0-9_-]+\\.\\d+") || !parts[1].matches("\\d{1,18}")) {
            throw new IllegalArgumentException("Invalid binary log position: " + position);
        }

        return parts;
    }

    // =====================================================
    // EA BINLOG ROW-CHANGE MODEL AND PARSER
    // =====================================================

    static final class EaRowChange {

        private final String tableName;
        private final String operation;
        private final String primaryKey;

        EaRowChange(String tableName, String operation, String primaryKey) {
            this.tableName = tableName;
            this.operation = operation;
            this.primaryKey = primaryKey;
        }

        String getTableName() {
            return tableName;
        }

        String getOperation() {
            return operation;
        }

        String getPrimaryKey() {
            return primaryKey;
        }
    }

    /**
     * Line-by-line parser for "mysqlbinlog -vv --base64-output=DECODE-ROWS" output.
     * Assumes the primary key is the FIRST column (@1) of every supported table.
     * For UPDATE both the old (WHERE) and the new (SET) key are collected, so an UPDATE that
     * changes the primary key no longer leaves the new-key row behind.
     */
    static final class EaBinlogParser {

        private final List<EaRowChange> changes = new ArrayList<>();
        private final Set<String> touchedTables = new LinkedHashSet<>();

        private String currentTable;
        private String currentOperation;
        private boolean capturePrimaryKey;

        List<EaRowChange> changes() {
            return changes;
        }

        Set<String> touchedTables() {
            return touchedTables;
        }

        void startNewFile() {
            currentTable = null;
            currentOperation = null;
            capturePrimaryKey = false;
        }

        void accept(String line) {

            Matcher event = ROW_EVENT_PATTERN.matcher(line);

            if (event.find()) {
                currentTable = null;
                currentOperation = null;
                capturePrimaryKey = false;

                if (!EA_DB.equalsIgnoreCase(event.group(2))) {
                    return;
                }

                String table = event.group(3).toLowerCase(Locale.ROOT);
                touchedTables.add(table);

                if (!EA_PRIMARY_KEYS.containsKey(table)) {
                    return;
                }

                currentTable = table;
                String operation = event.group(1).toUpperCase(Locale.ROOT);
                currentOperation = operation.startsWith("INSERT") ? "INSERT"
                        : operation.startsWith("DELETE") ? "DELETE" : "UPDATE";
                return;
            }

            if (currentOperation == null) {
                return;
            }

            String trimmed = line.trim();

            if (trimmed.equalsIgnoreCase("### WHERE")) {
                capturePrimaryKey = !currentOperation.equals("INSERT");
                return;
            }

            if (trimmed.equalsIgnoreCase("### SET")) {
                capturePrimaryKey = !currentOperation.equals("DELETE");
                return;
            }

            if (!capturePrimaryKey) {
                return;
            }

            Matcher key = FIRST_COLUMN_PATTERN.matcher(line);

            if (key.find()) {
                String primaryKey = key.group(1) != null
                        ? unescapeBinlogString(key.group(1))
                        : key.group(2);

                changes.add(new EaRowChange(currentTable, currentOperation, primaryKey));
                capturePrimaryKey = false;
            }
        }
    }

    static String unescapeBinlogString(String value) {
        StringBuilder sb = new StringBuilder(value.length());
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c == '\\' && i + 1 < value.length()
                    && (value.charAt(i + 1) == '\\' || value.charAt(i + 1) == '\'')) {
                sb.append(value.charAt(++i));
            } else if (c == '\'' && i + 1 < value.length() && value.charAt(i + 1) == '\'') {
                sb.append('\'');
                i++;
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    // =====================================================
    // EA TABLE / BASELINE RECORD OPERATIONS
    // =====================================================

    private static String eaPrimaryKeyColumn(String tableName) {
        String column = EA_PRIMARY_KEYS.get(tableName.toLowerCase(Locale.ROOT));
        if (column == null) {
            throw new IllegalStateException("Unsupported EA table: " + tableName);
        }
        return column;
    }

    private static String eaTable(String tableName) {
        return quoteIdentifier(EA_DB) + "." + quoteIdentifier(tableName.toLowerCase(Locale.ROOT));
    }

    private static String eaBaselineTable(String tableName) {
        return quoteIdentifier(EA_BASELINE_DB) + "." + quoteIdentifier(tableName.toLowerCase(Locale.ROOT));
    }

    private Map<String, Object> getEaBaselineRecord(
            Connection conn, String tableName, String primaryKey) throws Exception {

        String query = "SELECT * FROM " + eaBaselineTable(tableName)
                + " WHERE " + quoteIdentifier(eaPrimaryKeyColumn(tableName)) + " = ?";

        Map<String, Object> record = new LinkedHashMap<>();

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ResultSetMetaData metadata = rs.getMetaData();
                    for (int i = 1; i <= metadata.getColumnCount(); i++) {
                        record.put(metadata.getColumnLabel(i), rs.getObject(i));
                    }
                }
            }
        }

        return record;
    }

    private void restoreEaRecord(Connection conn, String tableName, Map<String, Object> record)
            throws Exception {

        if (record == null || record.isEmpty()) {
            throw new IllegalArgumentException("Cannot restore EA record. Baseline record is empty.");
        }

        String primaryKeyColumn = eaPrimaryKeyColumn(tableName);

        String actualPrimaryKeyColumn = record.keySet().stream()
                .filter(column -> column.equalsIgnoreCase(primaryKeyColumn))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException(
                        "Primary key column missing from baseline record: " + primaryKeyColumn));

        Object primaryKeyValue = record.get(actualPrimaryKeyColumn);

        List<String> columnsToUpdate = record.keySet().stream()
                .filter(column -> !column.equalsIgnoreCase(primaryKeyColumn))
                .toList();

        if (columnsToUpdate.isEmpty()) {
            throw new IllegalStateException("No columns available to update in table: " + tableName);
        }

        String setClause = columnsToUpdate.stream()
                .map(column -> quoteIdentifier(column) + " = ?")
                .collect(Collectors.joining(", "));

        String query = "UPDATE " + eaTable(tableName)
                + " SET " + setClause
                + " WHERE " + quoteIdentifier(actualPrimaryKeyColumn) + " = ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            int index = 1;
            for (String column : columnsToUpdate) {
                ps.setObject(index++, record.get(column));
            }
            ps.setObject(index, primaryKeyValue);

            int affectedRows = ps.executeUpdate();

            // 0 can also mean "values already identical" if useAffectedRows is ever enabled, so confirm.
            if (affectedRows == 0 && !doesEaRecordExist(conn, tableName, String.valueOf(primaryKeyValue))) {
                throw new IllegalStateException(
                        "EA record not found. Table: " + tableName + " | PrimaryKey: " + primaryKeyValue);
            }
        }
    }

    private void restoreDeletedEaRecord(Connection conn, String tableName, Map<String, Object> record)
            throws Exception {

        if (record == null || record.isEmpty()) {
            throw new IllegalArgumentException("Cannot restore EA record. Baseline record is empty.");
        }

        eaPrimaryKeyColumn(tableName); // rejects unsupported tables

        String columns = record.keySet().stream()
                .map(MySqlDatabaseUtils::quoteIdentifier)
                .collect(Collectors.joining(", "));

        String placeholders = record.keySet().stream()
                .map(column -> "?")
                .collect(Collectors.joining(", "));

        String query = "INSERT INTO " + eaTable(tableName) + " (" + columns + ") VALUES (" + placeholders + ")";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            int index = 1;
            for (Object value : record.values()) {
                ps.setObject(index++, value);
            }

            int affectedRows = ps.executeUpdate();

            if (affectedRows != 1) {
                throw new IllegalStateException("Failed to restore deleted EA record. Table: " + tableName);
            }
        }
    }

    private void deleteEaInsertedRecord(Connection conn, String tableName, String primaryKey)
            throws Exception {

        String query = "DELETE FROM " + eaTable(tableName)
                + " WHERE " + quoteIdentifier(eaPrimaryKeyColumn(tableName)) + " = ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            int affectedRows = ps.executeUpdate();

            if (affectedRows != 1) {
                throw new IllegalStateException(
                        "Expected to delete one inserted EA record, but deleted " + affectedRows
                                + ". Table: " + tableName + ", PrimaryKey: " + primaryKey);
            }
        }
    }

    private boolean doesEaRecordExist(Connection conn, String tableName, String primaryKey)
            throws Exception {

        String query = "SELECT COUNT(*) FROM " + eaTable(tableName)
                + " WHERE " + quoteIdentifier(eaPrimaryKeyColumn(tableName)) + " = ?";

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getLong(1) > 0;
            }
        }
    }
}