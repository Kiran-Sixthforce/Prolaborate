package prolaborate.core.db;

import prolaborate.utils.ConfigReader;

public class DatabaseFactory {

    // This holds the single connection instance so we don't reconnect every time
    private static DatabaseService instance;

    public static synchronized DatabaseService getDatabaseService() {
        if (instance == null) {

            // Reads "mysql" or "mssql" from your config properties file
            String dbType = ConfigReader.get("db.type");

            if (dbType != null && dbType.trim().equalsIgnoreCase("mssql")) {
                instance = new MsSqlDatabaseUtils(); // NOTE: This will show a red error for a minute!
            } else {
                instance = new MySqlDatabaseUtils(); // Defaults to MySQL
            }
        }
        return instance;
    }
}