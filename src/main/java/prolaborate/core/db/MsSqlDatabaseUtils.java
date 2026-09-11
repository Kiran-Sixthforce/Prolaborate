package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

import java.io.BufferedReader;
import java.io.StringReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.*;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class MsSqlDatabaseUtils implements DatabaseService {

    private static final String dbHost = ConfigReader.get("db.host");
    private static final String dbPort = ConfigReader.get("db.port");
    private static final String dbUser = ConfigReader.get("db.username");
    private static final String dbPassword = ConfigReader.get("db.password");
    private static final String dbName = ConfigReader.get("db.database");
    private static final String eaDbName = ConfigReader.get("db.ea_database");

    // 1. MSSQL specific JDBC URL
    static String url = "jdbc:sqlserver://" + dbHost + ":" + dbPort + ";" +
            "databaseName=" + dbName + ";user=" + dbUser + ";password=" + dbPassword + ";" +
            "encrypt=true;trustServerCertificate=true;loginTimeout=30;socketTimeout=600000;" +
            "sendStringParametersAsUnicode=false;";

    static String ea_url = "jdbc:sqlserver://" + dbHost + ":" + dbPort + ";" +
            "databaseName=" + eaDbName + ";user=" + dbUser + ";password=" + dbPassword + ";" +
            "encrypt=true;trustServerCertificate=true;loginTimeout=30;socketTimeout=600000;" +
            "sendStringParametersAsUnicode=false;";

    static String sqlPath = "src/test/resources/ms_prolaborate.sql";

    private static Map<String, List<String>> cachedTableInserts = null;

    private static final Set<String> IGNORED_TABLES = Set.of(
            "UserLogons",
            "DistributedCache",
            "OIDCTokens"
    );

    @Override
    public String getCurrentDbTimestamp() throws Exception {
        try (Connection conn = getConnectionWithRetry(url);
             Statement stmt = conn.createStatement();
             // 3. MSSQL Timestamp formatting
             ResultSet rs = stmt.executeQuery("SELECT CONVERT(VARCHAR(19), GETDATE(), 120)")) {
            return rs.next() ? rs.getString(1) : null;
        }
    }

    @Override
    public List<String> getModifiedTables(String startTime) throws Exception {
        // LinkedHashSet permanently prevents duplicate table names in MSSQL
        Set<String> uniqueTables = new LinkedHashSet<>();

        // 4. Querying MSSQL's internal index usage stats to find modified tables
        String query = "SELECT t.name AS TABLE_NAME FROM sys.dm_db_index_usage_stats i " +
                "JOIN sys.tables t ON i.object_id = t.object_id " +
                "WHERE database_id = DB_ID(?) AND i.last_user_update >= ?";

        try (Connection conn = getConnectionWithRetry(url);
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, dbName);
            ps.setString(2, startTime);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    uniqueTables.add(rs.getString("TABLE_NAME"));
                }
            }
        }
        return new ArrayList<>(uniqueTables);
    }

    @Override
    public void smartRestore(List<String> modifiedTables) throws Exception {

        if (modifiedTables == null || modifiedTables.isEmpty()) {
            System.out.println("No tables modified. Skipping restore.");
            return;
        }

        Map<String, List<String>> tableInserts = getOrLoadTableInserts();

        System.out.println("\n========== MODIFIED TABLES ==========");
        modifiedTables.forEach(System.out::println);
        System.out.println("=====================================\n");

        try (Connection conn = getConnectionWithRetry(url);
             Statement stmt = conn.createStatement()) {

            for (String tableName : modifiedTables) {

                // Inside your loop:
                if (IGNORED_TABLES.stream().anyMatch(tableName::equalsIgnoreCase)) {
                    System.out.println("Ignoring table (explicitly skipped): " + tableName);
                    continue;
                }

                // Convert to lowercase to guarantee a match with the .sql map
                String key = tableName.toLowerCase();

                System.out.println("\n--------------------------------");
                System.out.println("Processing Table : " + tableName);
                System.out.println("Key Used         : " + key);

                boolean exists = tableInserts.containsKey(key);

                System.out.println("Exists In SQL Map: " + exists);

                List<String> inserts = tableInserts.get(key);

                if (inserts != null) {
                    System.out.println("Insert Count     : " + inserts.size());
                }
                System.out.println("--------------------------------");

                // SAFETY NET: If we have no backup data for a table, skip it so we don't wipe it!
                if (inserts == null || inserts.isEmpty()) {
                    System.out.println("❌ Skipping table (no backup data found): "
                            + tableName);

                    System.out.println("Available tables containing similar names:");

                    tableInserts.keySet()
                            .stream()
                            .filter(k -> k.contains(key)
                                    || key.contains(k))
                            .forEach(System.out::println);

                    continue;
                }

                System.out.println("Restoring table: " + tableName);
                try {
                    // 5. MSSQL specific constraint bypassing and deleting
                    stmt.execute("ALTER TABLE [" + tableName + "] NOCHECK CONSTRAINT ALL");
                    stmt.execute("DELETE FROM [" + tableName + "]");

                    for (String insert : inserts) {
                        try {
                            stmt.executeUpdate(insert);
                        } catch (SQLException e) {
                            System.err.println("Error in table " + tableName + ": " + e.getMessage());
                        }
                    }
                } catch (SQLException e) {
                    System.err.println("Error processing table " + tableName + ": " + e.getMessage());
                } finally {
                    try {
                        stmt.execute("ALTER TABLE [" + tableName + "] CHECK CONSTRAINT ALL");
                    } catch (SQLException e) {
                    }
                }
            }
        }
    }

    private String loadAndCleanSqlFile(String sqlPath) throws Exception {
        byte[] bytes = Files.readAllBytes(Paths.get(sqlPath));
        String sqlContent;

        // Detect encoding based on Byte Order Mark (BOM)
        if (bytes.length >= 2 && bytes[0] == (byte) 0xFF && bytes[1] == (byte) 0xFE) {
            System.out.println("DEBUG: SQL File Encoding detected: UTF-16LE");
            sqlContent = new String(bytes, StandardCharsets.UTF_16LE);
        } else if (bytes.length >= 2 && bytes[0] == (byte) 0xFE && bytes[1] == (byte) 0xFF) {
            System.out.println("DEBUG: SQL File Encoding detected: UTF-16BE");
            sqlContent = new String(bytes, StandardCharsets.UTF_16BE);
        } else {
            System.out.println("DEBUG: SQL File Encoding detected: UTF-8");
            sqlContent = new String(bytes, StandardCharsets.UTF_8);
        }

        // Return the raw content WITHOUT stripping comments.
        // Comment stripping was hiding valid INSERT statements in your file.
        return sqlContent;
    }

//    public synchronized Map<String, List<String>> getOrLoadTableInserts() throws Exception {
//        if (cachedTableInserts != null) return cachedTableInserts;
//
//        String sqlContent = loadAndCleanSqlFile(sqlPath);
//        Map<String, List<String>> tableInserts = new HashMap<>();
//
//        long startTime = System.currentTimeMillis();
//
//        // The ONE AND ONLY pass through the data
//        try (BufferedReader reader = new BufferedReader(new StringReader(sqlContent))) {
//            String line;
//
//            while ((line = reader.readLine()) != null) {
//                String trimmedLine = line.trim();
//
//                // FAST PATH: Skip any line that doesn't start with INSERT
//                if (!trimmedLine.toUpperCase().startsWith("INSERT")) {
//                    continue;
//                }
//
//                // EXTRACT TABLE NAME MANUALLY (Fastest way, no regex)
//                // Example line: INSERT [dbo].[Users] ...
//                int bracketStart = trimmedLine.indexOf('[');
//                if (bracketStart == -1) continue;
//
//                int bracketEnd = trimmedLine.indexOf(']', bracketStart);
//                if (bracketEnd == -1) continue;
//
//                String possibleTable = trimmedLine.substring(bracketStart + 1, bracketEnd);
//
//                // Handle the [dbo].[TableName] scenario
//                if (possibleTable.equalsIgnoreCase("dbo")) {
//                    int secondBracketStart = trimmedLine.indexOf('[', bracketEnd + 1);
//                    if (secondBracketStart != -1) {
//                        int secondBracketEnd = trimmedLine.indexOf(']', secondBracketStart);
//                        if (secondBracketEnd != -1) {
//                            possibleTable = trimmedLine.substring(secondBracketStart + 1, secondBracketEnd);
//                        }
//                    }
//                }
//
//                String tableName = possibleTable.trim().toLowerCase();
//
//                // Add the line to our map
//                tableInserts.computeIfAbsent(tableName, k -> new ArrayList<>()).add(trimmedLine);
//            }
//        }
//
//        long endTime = System.currentTimeMillis();
//        System.out.println("DEBUG: High-Speed Parsing took " + (endTime - startTime) + "ms");
//        System.out.println("DEBUG: Found tables: " + tableInserts.size());
//
//        if (tableInserts.containsKey("users")) {
//            System.out.println("DEBUG: SUCCESS! 'users' key exists with " + tableInserts.get("users").size() + " entries.");
//        } else {
//            System.out.println("DEBUG: FAILURE! 'users' key is still missing.");
//        }
//
//        cachedTableInserts = tableInserts;
//        return cachedTableInserts;
//    }

    public synchronized Map<String, List<String>> getOrLoadTableInserts() throws Exception {
        if (cachedTableInserts != null) return cachedTableInserts;

        String sqlContent = loadAndCleanSqlFile(sqlPath);
        Map<String, List<String>> tableInserts = new HashMap<>();

        long startTime = System.currentTimeMillis();

        try (BufferedReader reader = new BufferedReader(new StringReader(sqlContent))) {
            String line;
            StringBuilder statementBuilder = new StringBuilder();
            String currentTable = null;

            while ((line = reader.readLine()) != null) {
                String trimmedLine = line.trim();

                // 1. Is this the start of a NEW insert statement?
                if (trimmedLine.toUpperCase().startsWith("INSERT ")) {

                    // If we were already building an insert, SAVE IT before starting the new one!
                    if (currentTable != null && statementBuilder.length() > 0) {
                        tableInserts.computeIfAbsent(currentTable, k -> new ArrayList<>())
                                .add(statementBuilder.toString());
                    }

                    // Start building the new statement
                    statementBuilder.setLength(0); // Clear the builder
                    statementBuilder.append(line);
                    currentTable = extractTableNameFast(trimmedLine);
                }

                // 2. We are currently inside a multi-line statement (like your HTML)
                else if (currentTable != null) {
                    if (trimmedLine.equalsIgnoreCase("GO")) {
                        // "GO" means the block is explicitly finished. Save it!
                        tableInserts.computeIfAbsent(currentTable, k -> new ArrayList<>())
                                .add(statementBuilder.toString());
                        currentTable = null;
                        statementBuilder.setLength(0);
                    } else if (!trimmedLine.isEmpty()) {
                        // This is an HTML continuation line! Append it with a newline.
                        statementBuilder.append("\n").append(line);
                    }
                }
            }

            // 3. Catch the very last statement in the file if it didn't end with GO
            if (currentTable != null && statementBuilder.length() > 0) {
                tableInserts.computeIfAbsent(currentTable, k -> new ArrayList<>())
                        .add(statementBuilder.toString());
            }
        }

        long endTime = System.currentTimeMillis();
        System.out.println("DEBUG: Multi-line High-Speed Parsing took " + (endTime - startTime) + "ms");

        cachedTableInserts = tableInserts;
        return cachedTableInserts;
    }

    // Helper method to keep your loop clean and fast
    private String extractTableNameFast(String trimmedLine) {
        int bracketStart = trimmedLine.indexOf('[');
        if (bracketStart == -1) return "unknown";

        int bracketEnd = trimmedLine.indexOf(']', bracketStart);
        if (bracketEnd == -1) return "unknown";

        String possibleTable = trimmedLine.substring(bracketStart + 1, bracketEnd);

        if (possibleTable.equalsIgnoreCase("dbo")) {
            int secondBracketStart = trimmedLine.indexOf('[', bracketEnd + 1);
            if (secondBracketStart != -1) {
                int secondBracketEnd = trimmedLine.indexOf(']', secondBracketStart);
                if (secondBracketEnd != -1) {
                    return trimmedLine.substring(secondBracketStart + 1, secondBracketEnd).trim().toLowerCase();
                }
            }
        }
        return possibleTable.trim().toLowerCase();
    }

    private static Connection getConnectionWithRetry(String connectionUrl) throws InterruptedException {
        SQLException lastException = null;
        for (int i = 1; i <= 3; i++) {
            try {
                return DriverManager.getConnection(connectionUrl);
            } catch (SQLException e) {
                lastException = e;
                System.out.println("Retry " + i + " failed to connect to MSSQL.");
                Thread.sleep(2000);
            }
        }
        throw new RuntimeException("Unable to connect to MSSQL database.", lastException);
    }

    private static void updateDemoValue(String objectId, String value) throws Exception {
        // NOTE: MSSQL sometimes requires the schema prefix, like 'dbo.'
        String query = "UPDATE ea_db.dbo.t_objectproperties SET Value = ? WHERE Property = 'demo' AND Object_ID = ? AND Value != ?";
        try (Connection conn = getConnectionWithRetry(ea_url);
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, value);
            ps.setString(2, objectId);
            ps.setString(3, value);
            ps.executeUpdate();
        }
    }

    @Override
    public void updateObjectProperty(String objectId, String propertyName, String value) throws Exception {

        String query =
                "UPDATE ea_db.dbo.t_objectproperties " +
                        "SET Value = ? " +
                        "WHERE Property = ? " +
                        "AND Object_ID = ? " +
                        "AND Value <> ?";

        try (Connection conn = getConnectionWithRetry(ea_url);
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, value);
            ps.setString(2, propertyName);
            ps.setString(3, objectId);
            ps.setString(4, value);

            int rows = ps.executeUpdate();

            System.out.println(
                    "Rows updated for Object_ID=" + objectId +
                            ", Property=" + propertyName +
                            ", Value=" + value +
                            " : " + rows
            );
        }
    }
}