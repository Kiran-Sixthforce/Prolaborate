package prolaborate.core.db;

import java.util.List;

public interface DatabaseService {

    // 1. Get the current timestamp when the test starts
    String getCurrentDbTimestamp() throws Exception;

    // 2. Find which tables changed during the test
    List<String> getModifiedTables(String startTime) throws Exception;

    // 3. Wipe and restore those specific tables
    void smartRestore(List<String> modifiedTables) throws Exception;

    // 4 & 5. Update specific demo values required for your test setup
    void updateDemoValueFor14036() throws Exception;

    void updateDemoValueFor13775() throws Exception;

    void updateDemoValueFor12159() throws Exception;
}