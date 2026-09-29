package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MySqlDatabaseUtils implements DatabaseService {

    private static final String dbHost = ConfigReader.get("db.host");
    private static final String dbPort = ConfigReader.get("db.port");
    private static final String dbUser = ConfigReader.get("db.username");
    private static final String dbPassword = ConfigReader.get("db.password");
    private static final String dbName = ConfigReader.get("db.database");
    private static final String eaDbName = ConfigReader.get("db.ea_database");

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

    static String sqlPath = "src/test/resources/my_prolaborate.sql";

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

        if (modifiedTables == null || modifiedTables.isEmpty()) {
            System.out.println("No tables modified. Skipping restore.");
            return;
        }

        Map<String, List<String>> tableInserts = loadTableInserts();

        try (Connection conn = getConnectionWithRetry(url, dbUser, dbPassword);
             Statement stmt = conn.createStatement()) {

            try {
                stmt.execute("SET FOREIGN_KEY_CHECKS=0");

                for (String tableName : modifiedTables) {

                    System.out.println("Restoring table: " + tableName);

                    stmt.execute("TRUNCATE TABLE `" + tableName + "`");

                    List<String> inserts = tableInserts.get(tableName);

                    if (inserts == null || inserts.isEmpty()) {
                        continue;
                    }
                    for (String insert : inserts) {
                        try {
                            stmt.executeUpdate(insert);
                        } catch (SQLException e) {
                            System.err.println("Error in table " + tableName + ": " + e.getMessage());
                            e.printStackTrace();
                        }
                    }
                }

            } finally {
                stmt.execute("SET FOREIGN_KEY_CHECKS=1");
            }
        }
    }

    private static Map<String, List<String>> loadTableInserts() throws Exception {

        byte[] bytes = Files.readAllBytes(Paths.get(sqlPath));

        String sqlContent = new String(bytes, StandardCharsets.UTF_8);

        sqlContent = removeComments(sqlContent);

        List<String> statements = splitSqlStatements(sqlContent);

        Map<String, List<String>> tableInserts = new HashMap<>();

        for (String sql : statements) {

            String trimmed = sql.trim();

            if (!trimmed.toUpperCase().startsWith("INSERT INTO")) {
                continue;
            }
            String table = extractTableName(trimmed);
            if (table.isEmpty()) {
                continue;
            }
            tableInserts.computeIfAbsent(table, k -> new ArrayList<>()).add(trimmed);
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
        boolean inSingleQuote = false;
        boolean inDoubleQuote = false;

        for (int i = 0; i < sql.length(); i++) {
            char c = sql.charAt(i);
            if (c == '\'' && !inDoubleQuote && (i == 0 || sql.charAt(i - 1) != '\\')) {
                inSingleQuote = !inSingleQuote;
            } else if (c == '"' && !inSingleQuote && (i == 0 || sql.charAt(i - 1) != '\\')) {
                inDoubleQuote = !inDoubleQuote;
            }

            if (c == ';' && !inSingleQuote && !inDoubleQuote) {
                statements.add(current.toString());
                current.setLength(0);
            } else {
                current.append(c);
            }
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
                System.out.println("Retry " + i + " failed.");
                Thread.sleep(2000);
            }
        }
        throw new RuntimeException("Unable to connect", lastException);
    }

    @Override
    public void updateDemoValueFor14036() throws Exception {
        updateDemoValue("14036", "2");
    }

    @Override
    public void updateDemoValueFor13775() throws Exception {
        updateDemoValue("13775", "4");
    }

    @Override
    public void updateDemoValueFor12159() throws Exception {
        updateDemoValue("12159", "2");
    }

    private static void updateDemoValue(String objectId, String value) throws Exception {
        String query =
                "UPDATE ea_db.t_objectproperties " +
                        "SET Value = ? " +
                        "WHERE Property = 'demo' " +
                        "AND Object_ID = ? " +
                        "AND Value != ?";

        try (Connection conn = getConnectionWithRetry(ea_url, dbUser, dbPassword);
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, value);
            ps.setString(2, objectId);
            ps.setString(3, value);
            int rows = ps.executeUpdate();
            System.out.println("Rows updated for Object_ID " + objectId + " : " + rows);
        }
    }
}