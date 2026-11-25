package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.*;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MySqlDatabaseUtils implements DatabaseService {

    private static final String dbHost = ConfigReader.get("db.host");
    private static final String dbPort = ConfigReader.get("db.port");
    private static final String dbUser = ConfigReader.get("db.username");
    private static final String dbPassword = ConfigReader.get("db.password");
    private static final String dbName = ConfigReader.get("db.database");
    private static final String eaDbName = ConfigReader.get("db.ea_database");
    private static final Set<String> IGNORED_TABLES = Set.of(
            "oidctokens",
            "userlogons"
    );

    private static final Set<String> baselineTables = new HashSet<>();

    // Added rewriteBatchedStatements for 10x faster performance on RDS
    static String url = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName +
            "?allowMultiQueries=true" +
            "&rewriteBatchedStatements=true" +
            "&autoReconnect=true" +
            "&connectTimeout=30000" +
            "&socketTimeout=600000" +
            "&tcpKeepAlive=true";

    static String ea_url = "jdbc:mysql://" + dbHost + ":" + dbPort + "/" + eaDbName +
            "?allowMultiQueries=true" +
            "&rewriteBatchedStatements=true" +
            "&autoReconnect=true" +
            "&connectTimeout=30000" +
            "&socketTimeout=600000" +
            "&tcpKeepAlive=true";

    private static final Pattern INSERT_PATTERN = Pattern.compile(
            "INSERT\\s+INTO\\s+`?(\\w+)`?",
            Pattern.CASE_INSENSITIVE
    );

    static String sqlPath = "src/test/resources/my_prolaborate_userinrepo.sql";

    @Override
    public String getCurrentDbTimestamp() throws Exception {
        try (Connection conn = getConnectionWithRetry(url, dbUser, dbPassword);
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery("SELECT NOW()")) {

            return rs.next() ? rs.getString(1) : null;
        }
    }

    @Override
    public List<String> getModifiedTables(String startTime) throws Exception {

        List<String> modifiedTables = new ArrayList<>();

        String query =
                "SELECT TABLE_NAME " +
                        "FROM information_schema.tables " +
                        "WHERE TABLE_SCHEMA = ? " +
                        "AND TABLE_TYPE = 'BASE TABLE' " +
                        "AND UPDATE_TIME >= ?";

        try (Connection conn = getConnectionWithRetry(url, dbUser, dbPassword);
             PreparedStatement ps = conn.prepareStatement(query)) {

            try (Statement stmt = conn.createStatement()) {
                stmt.execute("SET @@information_schema_stats_expiry = 0");
            }

            ps.setString(1, dbName);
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
    public void smartRestore(List<String> modifiedTables) throws Exception {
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
            Map<String, List<String>> tableInserts = loadTableInserts();

            try (Connection conn = getConnectionWithRetry(url, dbUser, dbPassword);
                 Statement stmt = conn.createStatement()) {

                stmt.execute("SET FOREIGN_KEY_CHECKS = 0");

                try {
                    for (String tableName : modifiedTables) {
                        currentTable = tableName;
                        String normalizedTableName = tableName.toLowerCase(Locale.ROOT);

                        if (IGNORED_TABLES.contains(normalizedTableName)) {
                            System.out.println("Skipping ignored table: " + tableName);
                            skippedCount++;
                            continue;
                        }

                        // Validate baseline data before deleting existing rows.
                        if (!baselineTables.contains(normalizedTableName)) {
                            throw new IllegalStateException(
                                    "Table not found in baseline SQL: " + tableName);
                        }

                        List<String> inserts = tableInserts.getOrDefault(normalizedTableName, Collections.emptyList());

                        System.out.print("Restoring: " + tableName + " ... ");

                        stmt.execute("DELETE FROM `" + tableName + "`");

                        for (String insert : inserts) {
                            stmt.executeUpdate(insert);
                        }

                        System.out.println("SUCCESS");
                        restoredCount++;
                    }
                } finally {
                    stmt.execute("SET FOREIGN_KEY_CHECKS = 1");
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

    private static double elapsedSeconds(long startTime) {
        return (System.nanoTime() - startTime) / 1_000_000_000.0;
    }

    private static Map<String, List<String>> loadTableInserts() throws Exception {

        Path path = Paths.get(sqlPath).toAbsolutePath();

        if (!Files.isRegularFile(path)) {
            throw new IllegalStateException("Baseline SQL file not found: " + path);
        }

        String sqlContent = Files.readString(path, StandardCharsets.UTF_8);
        sqlContent = removeComments(sqlContent);

        List<String> statements = splitSqlStatements(sqlContent);
        Map<String, List<String>> tableInserts = new HashMap<>();
        baselineTables.clear();

        for (String sql : statements) {
            String trimmed = sql.trim();

            Matcher createMatcher = Pattern.compile(
                    "(?i)^CREATE\\s+TABLE\\s+(?:IF\\s+NOT\\s+EXISTS\\s+)?`?(\\w+)`?").matcher(trimmed);

            if (createMatcher.find()) {
                baselineTables.add(createMatcher.group(1).toLowerCase(Locale.ROOT));
            }

            if (!trimmed.regionMatches(
                    true, 0, "INSERT INTO", 0, "INSERT INTO".length())) continue;

            String table = extractTableName(trimmed).toLowerCase(Locale.ROOT);

            if (!table.isEmpty()) {
                tableInserts.computeIfAbsent(table, key -> new ArrayList<>()).add(trimmed);
            }
        }

        return tableInserts;
    }

    private static String removeComments(String sql) {
        sql = sql.replaceAll("(?m)^\\s*--.*$", "");
        sql = sql.replaceAll("(?s)/\\*.*?\\*/", "");
        return sql;
    }

    private static String extractTableName(String sql) {
        Matcher matcher = INSERT_PATTERN.matcher(sql);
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
                statements.add(current.toString());
                current.setLength(0);
            } else {
                current.append(c);
            }

            i++;
        }

        if (!current.isEmpty()) {
            statements.add(current.toString());
        }

        return statements;
    }

    private static Connection getConnectionWithRetry(String url, String user, String password) throws InterruptedException {
        SQLException lastException = null;
        for (int i = 1; i <= 3; i++) {
            try {
                return DriverManager.getConnection(url, user, password);
            } catch (SQLException e) {
                lastException = e;
                System.err.println("Database connection attempt " + i + " failed: " + e.getMessage());
                Thread.sleep(2000);
            }
        }
        throw new RuntimeException("Unable to connect", lastException);
    }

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
}