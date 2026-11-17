package prolaborate.core.db;

import java.util.List;

public interface DatabaseService {

    // 1. Get the current timestamp when the test starts
    String getCurrentDbTimestamp() throws Exception;

    // 2. Find which tables changed during the test
    List<String> getProlaborateModifiedTables(String startTime) throws Exception;

    // 3. Wipe and restore those specific tables
    void prolaborateSmartRestore(List<String> modifiedTables) throws Exception;

    // 4 & 5. Update specific demo values required for your test setup
    void updateObjectProperty(String objectId, String propertyName, String value) throws Exception;

    // EA Database Smart Restore
    String getEaBinlogPosition() throws Exception;

    List<String> getEaModifiedTables(String startPosition, String endPosition) throws Exception;

    void eaSmartRestore(List<String> modifiedTables) throws Exception;

}