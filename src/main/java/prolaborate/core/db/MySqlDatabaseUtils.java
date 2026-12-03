package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

public class MySqlDatabaseUtils implements DatabaseService {

    // =====================================================
    // 1. DATABASE CONFIGURATION
    // =====================================================

    private static final String dbHost = ConfigReader.get("db.host");
    private static final String dbPort = ConfigReader.get("db.port");
    private static final String dbUser = ConfigReader.get("db.username");
    private static final String dbPassword = ConfigReader.get("db.password");

    private static final String prolaborateDB = ConfigReader.get("db.prolaborate_database");
    private static final String EA_DB = ConfigReader.get("db.ea_database");

    private static final long MYSQL_BINLOG_TIMEOUT_SECONDS = 120;

    private static final boolean VALIDATE_BASELINE = Boolean.parseBoolean(ConfigReader.get("validate.baseline"));


    // =====================================================
    // 2. DATABASE CONNECTION URLS
    // =====================================================

    // Added rewriteBatchedStatements for 10x faster performance on RDS
    static String prolaborate_url = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + prolaborateDB +
            "?allowMultiQueries=true" +
            "&rewriteBatchedStatements=true" +
            "&autoReconnect=true" +
            "&connectTimeout=30000" +
            "&socketTimeout=600000" +
            "&tcpKeepAlive=true";

    static String ea_url = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + EA_DB +
            "?allowMultiQueries=true" +
            "&rewriteBatchedStatements=true" +
            "&autoReconnect=true" +
            "&connectTimeout=30000" +
            "&socketTimeout=600000" +
            "&tcpKeepAlive=true";


    // =====================================================
    // 3. MYSQL BINLOG CONFIGURATION
    // =====================================================

    private static final String MYSQL_BINLOG =
            "C:\\Program Files\\MySQL\\MySQL Server 9.7\\bin\\mysqlbinlog.exe";


    // =====================================================
    // 4. BASELINE CONFIGURATION
    // =====================================================

    static String prolaborateBaselineSQL = ConfigReader.get("db.prolaborate_baseline.sql");

    private static final Set<String> prolaborateIgnoredTables = Set.of(
            "oidctokens",
            "userlogons"
    );

    private static final Set<String> prolaborateBaselineTables = new HashSet<>();

    // =====================================================
    // 5. SQL / BINLOG PARSING PATTERNS
    // =====================================================

    private static final Pattern prolaborateInsertPattern = Pattern.compile(
            "INSERT\\s+INTO\\s+(?:`?\\w+`?\\.)?`?(\\w+)`?",
            Pattern.CASE_INSENSITIVE
    );

    private static final Pattern EA_ROW_CHANGE_PATTERN = Pattern.compile(
            "###\\s+(?:INSERT INTO|UPDATE|DELETE FROM)\\s+`?ea_db`?\\.`?(\\w+)`?",
            Pattern.CASE_INSENSITIVE);

    private static final Pattern CREATE_TABLE_PATTERN = Pattern.compile(
            "(?i)^CREATE\\s+TABLE\\s+(?:IF\\s+NOT\\s+EXISTS\\s+)?"
                    + "(?:`?\\w+`?\\.)?`?(\\w+)`?"
    );

    private static final Map<String, String> EA_PRIMARY_KEYS = Map.of(
            "t_objectproperties", "PropertyID",
            "t_connector", "Connector_ID",
            "t_xref", "XrefID",
            "t_connectortag", "PropertyID"
    );


    // =====================================================
    // 6. EA BINLOG TRACKING
    // =====================================================

    private final ThreadLocal<List<EaRowChange>> detectedEaRowChanges = ThreadLocal.withInitial(ArrayList::new);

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

        List<String> modifiedTables = new ArrayList<>();

        String query =
                "SELECT TABLE_NAME " +
                        "FROM information_schema.tables " +
                        "WHERE TABLE_SCHEMA = ? " +
                        "AND TABLE_TYPE = 'BASE TABLE' " +
                        "AND UPDATE_TIME >= ?";

        try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword);
             PreparedStatement ps = conn.prepareStatement(query)) {

            try (Statement stmt = conn.createStatement()) {
                stmt.execute("SET @@information_schema_stats_expiry = 0");
            }

            ps.setString(1, prolaborateDB);
            ps.setString(2, startTime);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    modifiedTables.add(rs.getString("TABLE_NAME"));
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

        try {
            Map<String, List<String>> tableInserts = loadProlaborateTableInserts();

            try (Connection conn = getConnectionWithRetry(prolaborate_url, dbUser, dbPassword);
                 Statement stmt = conn.createStatement()) {


                stmt.execute("SET FOREIGN_KEY_CHECKS = 0");
                conn.setAutoCommit(false);

                try {
                    for (String tableName : modifiedTables) {
                        currentTable = tableName;
                        String normalizedTableName = tableName.toLowerCase(Locale.ROOT);

                        if (prolaborateIgnoredTables.contains(normalizedTableName)) {
                            System.out.println("Skipping ignored table: " + tableName);
                            skippedCount++;
                            continue;
                        }

                        // Validate baseline data before deleting existing rows.
                        if (!prolaborateBaselineTables.contains(normalizedTableName)) {
                            throw new IllegalStateException(
                                    "Table not found in baseline SQL: " + tableName);
                        }

                        List<String> inserts = tableInserts.getOrDefault(
                                normalizedTableName, Collections.emptyList());

                        System.out.print("Restoring: " + tableName + " ... ");

                        stmt.execute("DELETE FROM `" + tableName + "`");

                        for (String insert : inserts) {
                            stmt.executeUpdate(insert);
                        }

                        System.out.println("SUCCESS");
                        restoredCount++;
                    }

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
                        System.err.println(
                                "WARNING: Failed to reset FOREIGN_KEY_CHECKS: "
                                        + fkException.getMessage());
                    }
                }
            }

            System.out.println("========== DATABASE RESTORE COMPLETED ==========");
            System.out.printf("Duration: %.1f seconds%n", elapsedSeconds(startTime));

        } catch (Exception e) {
            System.err.println();
            if (currentTable != null) {
                System.err.println("Restoration FAILED for table: " + currentTable);
            } else {
                System.err.println("Database restoration FAILED.");
            }
            System.err.println("Reason: " + e.getMessage());
            System.err.println("Restored before failure: " + restoredCount
                    + ", skipped: " + skippedCount);
            System.err.printf("Duration before failure: %.1f seconds%n", elapsedSeconds(startTime));
            throw e;
        }
    }

    // =====================================================
    // SHARED RESTORE HELPER
    // =====================================================

    private static double elapsedSeconds(long startTime) {
        return (System.nanoTime() - startTime) / 1_000_000_000.0;
    }

    // =====================================================
    // PROLABORATE BASELINE SQL LOADING
    // =====================================================


    private static void validateProlaborateBaseline(
            Map<String, List<String>> tableInserts) throws Exception {

        Set<String> tablesWithoutInserts = new TreeSet<>(
                prolaborateBaselineTables);

        tablesWithoutInserts.removeAll(tableInserts.keySet());

        System.out.println("\n========== PROLABORATE BASELINE VALIDATION ==========");

        System.out.println(
                "Total baseline tables: " + prolaborateBaselineTables.size());

        System.out.println(
                "Tables containing INSERT statements: " + tableInserts.size());

        System.out.println(
                "Tables without INSERT statements: " + tablesWithoutInserts.size());

        if (!tablesWithoutInserts.isEmpty()) {

            try (Connection conn = getConnectionWithRetry(
                    prolaborate_url, dbUser, dbPassword)) {

                System.out.println("\nTables without INSERT statements:");

                for (String table : tablesWithoutInserts) {

                    long recordCount = getTableRecordCount(conn, table);

                    System.out.println(
                            " - " + table + " | Current DB records: " + recordCount);
                }
            }
        }

        System.out.println("=====================================================");
    }


    private static Map<String, List<String>> loadProlaborateTableInserts() throws Exception {

        Path path = Paths.get(prolaborateBaselineSQL).toAbsolutePath();

        if (!Files.isRegularFile(path)) {
            throw new IllegalStateException("Baseline SQL file not found: " + path);
        }

        String sqlContent = Files.readString(path, StandardCharsets.UTF_8);
        sqlContent = removeComments(sqlContent);

        List<String> statements = splitSqlStatements(sqlContent);
        Map<String, List<String>> tableInserts = new HashMap<>();
        prolaborateBaselineTables.clear();

        for (String sql : statements) {
            String trimmed = sql.trim();

            Matcher createMatcher = CREATE_TABLE_PATTERN.matcher(trimmed);

            if (createMatcher.find()) {
                prolaborateBaselineTables.add(
                        createMatcher.group(1).toLowerCase(Locale.ROOT));
            }

            if (!trimmed.regionMatches(
                    true, 0, "INSERT INTO", 0, "INSERT INTO".length())) continue;

            String table = extractTableName(trimmed);

            if (table.isEmpty()) {
                throw new IllegalStateException(
                        "Unable to extract table name from baseline INSERT: " + trimmed);
            }

            table = table.toLowerCase(Locale.ROOT);

            tableInserts.computeIfAbsent(table, key -> new ArrayList<>()).add(trimmed);
        }

        if (VALIDATE_BASELINE) {
            validateProlaborateBaseline(tableInserts);
        }
        return tableInserts;
    }

    private static long getTableRecordCount(Connection conn, String tableName)
            throws SQLException {

        // Table names cannot be passed as PreparedStatement parameters.
        // Validate the identifier before constructing the query.
        if (!tableName.matches("[a-zA-Z0-9_]+")) {
            throw new IllegalArgumentException("Invalid table name: " + tableName);
        }

        String query = "SELECT COUNT(*) FROM `" + tableName + "`";

        try (Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            return rs.next() ? rs.getLong(1) : 0;
        }
    }

    // =====================================================
    // SHARED SQL DUMP PARSING HELPERS
    // =====================================================


    private static String removeComments(String sql) {

        StringBuilder result = new StringBuilder();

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

                if (current == '-' && next == '-' &&
                        (i + 2 >= sql.length() ||
                                Character.isWhitespace(sql.charAt(i + 2)) ||
                                sql.charAt(i + 2) == '\0')) {
                    lineComment = true;
                    i++;
                    continue;
                }

                if (current == '/' && next == '*') {
                    blockComment = true;
                    i++;
                    continue;
                }
            }

            result.append(current);

            if (current == '\\' && !backtick &&
                    (singleQuote || doubleQuote) && i + 1 < sql.length()) {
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


    private static String extractTableName(String sql) {
        Matcher matcher = prolaborateInsertPattern.matcher(sql);
        return matcher.find() ? matcher.group(1) : "";
    }

    private static List<String> splitSqlStatements(String sql) {
        List<String> statements = new ArrayList<>();
        StringBuilder current = new StringBuilder();

        char quote = 0;
        int i = 0;

        while (i < sql.length()) {
            char c = sql.charAt(i);

            if (quote != 0) {
                current.append(c);

                if (c == quote) {
                    // SQL can escape a quote by doubling it: ''
                    if (i + 1 < sql.length()
                            && sql.charAt(i + 1) == quote) {
                        current.append(sql.charAt(i + 1));
                        i += 2;
                        continue;
                    }

                    // A quote is escaped only if preceded by
                    // an odd number of consecutive backslashes.
                    int backslashes = 0;
                    for (int j = i - 1;
                         j >= 0 && sql.charAt(j) == '\\';
                         j--) {
                        backslashes++;
                    }

                    if (backslashes % 2 == 0) {
                        quote = 0;
                    }
                }
            } else if (c == '\'' || c == '"') {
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

            i++;
        }

        if (!current.isEmpty()) {
            String remaining = current.toString().trim();

            if (!remaining.isEmpty()) {
                statements.add(remaining);
            }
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

                System.err.println(
                        "Database connection attempt " + i
                                + " failed: " + e.getMessage());

                if (i < 3) {
                    try {
                        Thread.sleep(2000);
                    } catch (InterruptedException interruptedException) {
                        Thread.currentThread().interrupt();
                        throw interruptedException;
                    }
                }
            }
        }

        throw new RuntimeException(
                "Unable to connect after 3 attempts.", lastException);
    }


    // =====================================================
    // EA DATABASE PROPERTY UPDATE UTILITY
    // =====================================================

    @Override
    public void updateObjectProperty(String objectId, String propertyName, String value) throws Exception {

        String query =
                "UPDATE ea_db.t_objectproperties " +
                        "SET Value = ? " +
                        "WHERE Property = ? " +
                        "AND Object_ID = ? " +
                        "AND Value != ?";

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

    @Override
    public String getEaBinlogPosition() throws Exception {

        String query = "SHOW BINARY LOG STATUS";

        try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            if (rs.next()) {
                String file = rs.getString("File");
                long position = rs.getLong("Position");

                return file + ":" + position;
            }

            throw new IllegalStateException(
                    "Unable to retrieve MySQL binary log position.");
        }
    }

    private List<String> getAvailableBinlogFiles() throws Exception {

        List<String> binlogFiles = new ArrayList<>();

        try (Connection conn = getConnectionWithRetry(
                ea_url, dbUser, dbPassword);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SHOW BINARY LOGS")) {

            while (rs.next()) {
                binlogFiles.add(rs.getString("Log_name"));
            }
        }

        return binlogFiles;
    }

    @Override
    public List<String> getEaModifiedTables(
            String startPosition,
            String endPosition) throws Exception {

        detectedEaRowChanges.get().clear();

        String[] start = parseBinlogPosition(startPosition);
        String[] end = parseBinlogPosition(endPosition);

        String startFile = start[0];
        long startPos = Long.parseLong(start[1]);

        String endFile = end[0];
        long endPos = Long.parseLong(end[1]);

        if (startFile.equals(endFile) && startPos >= endPos) {
            throw new IllegalArgumentException(
                    "End position must be greater than start position.");
        }

        List<String> availableBinlogs = getAvailableBinlogFiles();

        if (!availableBinlogs.contains(startFile)) {
            throw new IllegalStateException(
                    "Starting binary log file is not available: " + startFile);
        }

        if (!availableBinlogs.contains(endFile)) {
            throw new IllegalStateException(
                    "Ending binary log file is not available: " + endFile);
        }

        int startIndex = availableBinlogs.indexOf(startFile);
        int endIndex = availableBinlogs.indexOf(endFile);

        if (startIndex > endIndex) {
            throw new IllegalArgumentException(
                    "End binary log file occurs before start binary log file.");
        }

        Set<String> modifiedTables = new LinkedHashSet<>();

        for (int i = startIndex; i <= endIndex; i++) {

            String currentFile = availableBinlogs.get(i);

            long currentStartPosition =
                    (i == startIndex) ? startPos : 4;

            Long currentStopPosition =
                    (i == endIndex) ? endPos : null;

            String output = executeMysqlBinlog(
                    currentFile,
                    currentStartPosition,
                    currentStopPosition
            );
//            System.out.println("========== T_XREF BINLOG OUTPUT ==========");
//            System.out.println(output);
//            System.out.println("==========================================");
            List<EaRowChange> rowChanges = parseEaRowChanges(output);

            detectedEaRowChanges.get().addAll(rowChanges);

            Matcher matcher = EA_ROW_CHANGE_PATTERN.matcher(output);

            while (matcher.find()) {
                modifiedTables.add(matcher.group(1));
            }
        }

        return new ArrayList<>(modifiedTables);
    }

    // =====================================================
    // EA DATABASE SMART RESTORE
    // =====================================================

    @Override
    public void eaSmartRestore(List<String> modifiedTables) throws Exception {

        if (detectedEaRowChanges.get().isEmpty()) {
            System.out.println("No EA row changes detected. Restore skipped.");
            detectedEaRowChanges.remove();
            return;
        }

        try {
            if (modifiedTables == null || modifiedTables.isEmpty()) {
                throw new IllegalStateException(
                        "EA row changes detected, but modified tables list is empty.");
            }

            System.out.println("\n========== EA SMART RESTORE STARTED ==========");

            try (Connection conn = getConnectionWithRetry(
                    ea_url, dbUser, dbPassword)) {

                conn.setAutoCommit(false);

                try {

                    Map<String, EaRowChange> uniqueRecords = new LinkedHashMap<>();

// Group changes by table and primary key.
                    for (EaRowChange change : detectedEaRowChanges.get()) {

                        String recordKey = change.getTableName().toLowerCase(Locale.ROOT)
                                + ":" + change.getPrimaryKey();

                        uniqueRecords.put(recordKey, change);
                    }

// Restore each affected record only once.
                    for (EaRowChange change : uniqueRecords.values()) {

                        String tableName = change.getTableName();
                        String primaryKey = change.getPrimaryKey();

                        String primaryKeyColumn =
                                EA_PRIMARY_KEYS.get(tableName.toLowerCase(Locale.ROOT));

                        if (primaryKeyColumn == null) {
                            throw new IllegalStateException(
                                    "Unsupported EA table: " + tableName);
                        }

                        System.out.println(
                                "Restoring " + tableName
                                        + " | PrimaryKey: " + primaryKey
                        );

                        Map<String, Object> baselineRecord =
                                getEaBaselineRecord(
                                        conn,
                                        tableName,
                                        primaryKey,
                                        primaryKeyColumn
                                );

                        boolean currentRecordExists =
                                doesEaRecordExist(
                                        conn,
                                        tableName,
                                        primaryKeyColumn,
                                        primaryKey
                                );

                        if (baselineRecord.isEmpty()) {

                            if (currentRecordExists) {

                                deleteEaInsertedRecord(
                                        conn,
                                        tableName,
                                        primaryKeyColumn,
                                        primaryKey
                                );

                                System.out.println(
                                        "SUCCESS: Removed newly inserted record from "
                                                + tableName + " | PrimaryKey: " + primaryKey
                                );

                            } else {
                                System.out.println(
                                        "SKIPPED: Record absent in both baseline and current DB. "
                                                + "Table: " + tableName
                                                + " | PrimaryKey: " + primaryKey
                                );
                            }

                        } else {

                            if (currentRecordExists) {

                                restoreEaRecord(
                                        conn,
                                        tableName,
                                        primaryKeyColumn,
                                        baselineRecord
                                );

                                System.out.println(
                                        "SUCCESS: Restored original record in "
                                                + tableName + " | PrimaryKey: " + primaryKey
                                );

                            } else {

                                restoreDeletedEaRecord(
                                        conn,
                                        tableName,
                                        primaryKeyColumn,
                                        baselineRecord
                                );

                                System.out.println(
                                        "SUCCESS: Reinserted deleted record into "
                                                + tableName + " | PrimaryKey: " + primaryKey
                                );
                            }
                        }
                    }


                    conn.commit();

                } catch (Exception e) {
                    try {
                        conn.rollback();
                    } catch (SQLException rollbackException) {
                        e.addSuppressed(rollbackException);
                    }

                    throw e;
                }
            }

            System.out.println("========== EA SMART RESTORE COMPLETED ==========");
        } finally {
            detectedEaRowChanges.remove();
        }
    }

    // =====================================================
    // EA BINLOG EXECUTION AND POSITION PARSING
    // =====================================================


    private String executeMysqlBinlog(String binlogFile, long startPosition, Long stopPosition)
            throws Exception {

        List<String> command = new ArrayList<>();

        command.add(MYSQL_BINLOG);
        command.add("--login-path=ea_restore");
        command.add("--read-from-remote-server");
        command.add("--host=" + dbHost);
        command.add("--port=" + dbPort);
        command.add("--start-position=" + startPosition);

        if (stopPosition != null) {
            command.add("--stop-position=" + stopPosition);
        }

        command.add("--base64-output=DECODE-ROWS");
        command.add("-vv");
        command.add(binlogFile);

        ProcessBuilder processBuilder = new ProcessBuilder(command);
        processBuilder.redirectErrorStream(true);

        Process process = processBuilder.start();

        ByteArrayOutputStream outputBuffer = new ByteArrayOutputStream();

        Thread outputReader = new Thread(() -> {
            try (InputStream input = process.getInputStream()) {
                input.transferTo(outputBuffer);
            } catch (IOException e) {
                System.err.println("Error reading mysqlbinlog output: " + e.getMessage());
            }
        });

        outputReader.setDaemon(true);
        outputReader.start();

        boolean completed;

        try {
            completed = process.waitFor(
                    MYSQL_BINLOG_TIMEOUT_SECONDS,
                    TimeUnit.SECONDS
            );
        } catch (InterruptedException e) {
            process.destroyForcibly();
            Thread.currentThread().interrupt();
            throw e;
        }

        if (!completed) {
            process.destroyForcibly();
            process.getInputStream().close();
            outputReader.join(2000);

            throw new RuntimeException(
                    "mysqlbinlog execution timed out after "
                            + MYSQL_BINLOG_TIMEOUT_SECONDS + " seconds. "
                            + "Binlog file: " + binlogFile
            );
        }

        outputReader.join(5000);

        if (outputReader.isAlive()) {
            process.getInputStream().close();
            outputReader.join(2000);
        }

        String output = outputBuffer.toString(StandardCharsets.UTF_8);

        int exitCode = process.exitValue();

        if (exitCode != 0) {
            throw new RuntimeException(
                    "mysqlbinlog execution failed: " + output
            );
        }

        return output;
    }


    private String[] parseBinlogPosition(String position) {

        if (position == null || !position.contains(":")) {
            throw new IllegalArgumentException(
                    "Invalid binary log position: " + position);
        }

        String[] parts = position.split(":", 2);

        if (!parts[0].matches("[a-zA-Z0-9_-]+\\.\\d+")
                || !parts[1].matches("\\d+")) {
            throw new IllegalArgumentException(
                    "Invalid binary log position: " + position);
        }

        return parts;
    }

    // =====================================================
    // EA BINLOG ROW-CHANGE MODEL
    // =====================================================

    private static class EaRowChange {

        private final String tableName;
        private final String operation;
        private final String primaryKey;

        public EaRowChange(
                String tableName,
                String operation,
                String primaryKey) {

            this.tableName = tableName;
            this.operation = operation;
            this.primaryKey = primaryKey;
        }

        public String getTableName() {
            return tableName;
        }

        public String getOperation() {
            return operation;
        }

        public String getPrimaryKey() {
            return primaryKey;
        }
    }

    // =====================================================
    // EA BINLOG ROW-CHANGE PARSING
    // =====================================================


    private List<EaRowChange> parseEaRowChanges(String output) {

        List<EaRowChange> changes = new ArrayList<>();

        String currentOperation = null;
        String currentTableName = null;
        boolean capturePrimaryKey = false;

        Pattern rowEventPattern = Pattern.compile(
                "###\\s+(UPDATE|INSERT INTO|DELETE FROM)\\s+`([^`]+)`\\.`([^`]+)`",
                Pattern.CASE_INSENSITIVE
        );

        Pattern primaryKeyPattern = Pattern.compile(
                "###\\s+@1=(?:'((?:\\\\.|''|[^'])*)'|([^\\s]+))"
        );

        for (String line : output.split("\\R")) {

            Matcher eventMatcher = rowEventPattern.matcher(line);

            if (eventMatcher.find()) {

                currentOperation = null;
                currentTableName = null;
                capturePrimaryKey = false;

                String databaseName = eventMatcher.group(2);
                String tableName = eventMatcher.group(3);

                if (!"ea_db".equalsIgnoreCase(databaseName)) {
                    continue;
                }

                String normalizedTable = tableName.toLowerCase(Locale.ROOT);

                if (!EA_PRIMARY_KEYS.containsKey(normalizedTable)) {
                    continue;
                }

                currentTableName = normalizedTable;

                currentOperation = eventMatcher.group(1)
                        .toUpperCase(Locale.ROOT);

                if (currentOperation.equals("INSERT INTO")) {
                    currentOperation = "INSERT";
                } else if (currentOperation.equals("DELETE FROM")) {
                    currentOperation = "DELETE";
                }

                continue;
            }

            if (currentOperation == null) {
                continue;
            }

            if (line.trim().equalsIgnoreCase("### WHERE")) {
                capturePrimaryKey = !currentOperation.equals("INSERT");
                continue;
            }

            if (line.trim().equalsIgnoreCase("### SET")) {
                capturePrimaryKey = currentOperation.equals("INSERT");
                continue;
            }

            if (!capturePrimaryKey) {
                continue;
            }

            Matcher keyMatcher = primaryKeyPattern.matcher(line);

            if (keyMatcher.find()) {

                String primaryKey = keyMatcher.group(1) != null
                        ? keyMatcher.group(1)
                        : keyMatcher.group(2);

                primaryKey = primaryKey
                        .replace("\\'", "'")
                        .replace("''", "'");

                changes.add(new EaRowChange(
                        currentTableName,
                        currentOperation,
                        primaryKey
                ));

                capturePrimaryKey = false;
            }
        }

        return changes;
    }


    // =====================================================
    // EA BASELINE RECORD RESTORE OPERATIONS
    // =====================================================


    private Map<String, Object> getEaBaselineRecord(
            Connection conn,
            String tableName,
            String primaryKey,
            String primaryKeyColumn) throws Exception {

        if (!EA_PRIMARY_KEYS.containsKey(tableName.toLowerCase(Locale.ROOT))
                || !EA_PRIMARY_KEYS.get(tableName.toLowerCase(Locale.ROOT))
                .equalsIgnoreCase(primaryKeyColumn)) {
            throw new IllegalArgumentException(
                    "Unsupported EA table or primary key: "
                            + tableName + " | " + primaryKeyColumn);
        }

        String query = """
                SELECT *
                FROM ea_db_baseline.`%s`
                WHERE `%s` = ?
                """.formatted(tableName, primaryKeyColumn);

        Map<String, Object> record = new LinkedHashMap<>();

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    ResultSetMetaData metadata = rs.getMetaData();

                    for (int i = 1; i <= metadata.getColumnCount(); i++) {
                        record.put(
                                metadata.getColumnName(i),
                                rs.getObject(i)
                        );
                    }
                }
            }
        }

        return record;
    }


    private void restoreEaRecord(
            Connection conn,
            String tableName,
            String primaryKeyColumn,
            Map<String, Object> record) throws Exception {

        if (record == null || record.isEmpty()) {
            throw new IllegalArgumentException(
                    "Cannot restore EA record. Baseline record is empty.");
        }

        String normalizedTable = tableName.toLowerCase(Locale.ROOT);

        if (!EA_PRIMARY_KEYS.containsKey(normalizedTable)
                || !EA_PRIMARY_KEYS.get(normalizedTable)
                .equalsIgnoreCase(primaryKeyColumn)) {
            throw new IllegalArgumentException(
                    "Invalid EA table or primary key: "
                            + tableName + " | " + primaryKeyColumn);
        }

        String actualPrimaryKeyColumn = record.keySet().stream()
                .filter(column -> column.equalsIgnoreCase(primaryKeyColumn))
                .findFirst()
                .orElseThrow(() -> new IllegalStateException(
                        "Primary key column missing from baseline record: "
                                + primaryKeyColumn));

        Object primaryKeyValue = record.get(actualPrimaryKeyColumn);

        List<String> columnsToUpdate = record.keySet().stream()
                .filter(column -> !column.equalsIgnoreCase(primaryKeyColumn))
                .toList();

        if (columnsToUpdate.isEmpty()) {
            throw new IllegalStateException(
                    "No columns available to update in table: " + tableName);
        }

        String setClause = columnsToUpdate.stream()
                .map(column -> "`" + column.replace("`", "``") + "` = ?")
                .collect(Collectors.joining(", "));

        String query = """
                UPDATE ea_db.`%s`
                SET %s
                WHERE `%s` = ?
                """.formatted(
                normalizedTable,
                setClause,
                actualPrimaryKeyColumn.replace("`", "``")
        );

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            int index = 1;

            for (String column : columnsToUpdate) {
                ps.setObject(index++, record.get(column));
            }

            ps.setObject(index, primaryKeyValue);

            int affectedRows = ps.executeUpdate();

            if (affectedRows == 0) {

                String checkQuery = """
                        SELECT COUNT(*)
                        FROM ea_db.`%s`
                        WHERE `%s` = ?
                        """.formatted(
                        normalizedTable,
                        actualPrimaryKeyColumn.replace("`", "``")
                );

                try (PreparedStatement checkPs =
                             conn.prepareStatement(checkQuery)) {

                    checkPs.setObject(1, primaryKeyValue);

                    try (ResultSet rs = checkPs.executeQuery()) {

                        if (rs.next() && rs.getInt(1) == 0) {
                            throw new IllegalStateException(
                                    "EA record not found. Table: " + tableName
                                            + " | PrimaryKey: " + primaryKeyValue);
                        }
                    }
                }
            }
        }
    }


    private void restoreDeletedEaRecord(
            Connection conn,
            String tableName,
            String primaryKeyColumn,
            Map<String, Object> record) throws Exception {

        if (record == null || record.isEmpty()) {
            throw new IllegalArgumentException(
                    "Cannot restore EA record. Baseline record is empty.");
        }

        String normalizedTable = tableName.toLowerCase(Locale.ROOT);

        if (!EA_PRIMARY_KEYS.containsKey(normalizedTable)
                || !EA_PRIMARY_KEYS.get(normalizedTable)
                .equalsIgnoreCase(primaryKeyColumn)) {
            throw new IllegalArgumentException(
                    "Invalid EA table or primary key: "
                            + tableName + " | " + primaryKeyColumn);
        }

        // Validate column identifiers before constructing SQL.
        for (String column : record.keySet()) {
            if (!column.matches("[a-zA-Z0-9_]+")) {
                throw new IllegalArgumentException(
                        "Invalid EA column name: " + column);
            }
        }

        String columns = record.keySet().stream()
                .map(column -> "`" + column + "`")
                .collect(Collectors.joining(", "));

        String placeholders = record.keySet().stream()
                .map(column -> "?")
                .collect(Collectors.joining(", "));

        String query = """
                INSERT INTO ea_db.`%s` (%s)
                VALUES (%s)
                """.formatted(
                normalizedTable,
                columns,
                placeholders
        );

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            int index = 1;

            for (Object value : record.values()) {
                ps.setObject(index++, value);
            }

            int affectedRows = ps.executeUpdate();

            if (affectedRows != 1) {
                throw new IllegalStateException(
                        "Failed to restore deleted EA record. Table: "
                                + tableName);
            }
        }
    }


    private void deleteEaInsertedRecord(
            Connection conn,
            String tableName,
            String primaryKeyColumn,
            String primaryKey) throws Exception {

        String normalizedTable = tableName.toLowerCase(Locale.ROOT);

        if (!EA_PRIMARY_KEYS.containsKey(normalizedTable)
                || !EA_PRIMARY_KEYS.get(normalizedTable)
                .equalsIgnoreCase(primaryKeyColumn)) {
            throw new IllegalArgumentException(
                    "Invalid EA table or primary key: "
                            + tableName + " | " + primaryKeyColumn);
        }

        String query = """
                DELETE FROM ea_db.`%s`
                WHERE `%s` = ?
                """.formatted(normalizedTable, primaryKeyColumn);

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            int affectedRows = ps.executeUpdate();

            if (affectedRows != 1) {
                throw new IllegalStateException(
                        "Expected to delete one inserted EA record, but deleted "
                                + affectedRows + ". Table: " + tableName
                                + ", PrimaryKey: " + primaryKey);
            }
        }
    }


    private boolean doesEaRecordExist(
            Connection conn,
            String tableName,
            String primaryKeyColumn,
            String primaryKey) throws Exception {

        String normalizedTable = tableName.toLowerCase(Locale.ROOT);

        if (!EA_PRIMARY_KEYS.containsKey(normalizedTable)
                || !EA_PRIMARY_KEYS.get(normalizedTable)
                .equalsIgnoreCase(primaryKeyColumn)) {
            throw new IllegalArgumentException(
                    "Invalid EA table or primary key: "
                            + tableName + " | " + primaryKeyColumn);
        }

        String query = """
                SELECT COUNT(*)
                FROM ea_db.`%s`
                WHERE `%s` = ?
                """.formatted(normalizedTable, primaryKeyColumn);

        try (PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setObject(1, primaryKey);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getLong(1) > 0;
            }
        }
    }


}