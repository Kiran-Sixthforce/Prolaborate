package prolaborate.utils;

import org.json.JSONObject;
import prolaborate.utils.ConfigReader;

import java.nio.file.Files;
import java.nio.file.Paths;

public class QueryReader {

    private static final String QUERY_FILE_PATH = ConfigReader.get("queryFilePath");;
    private static JSONObject queryObject;

    // Load JSON only once (Performance improvement)
    static {
        try {
            String content = new String(Files.readAllBytes(Paths.get(QUERY_FILE_PATH)));
            queryObject = new JSONObject(content);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Get query by key name
    public static String getQuery(String keyName) {
        try {
            return queryObject.getString(keyName);
        } catch (Exception e) {
            System.out.println("Query not found for key: " + keyName);
            return null;
        }
    }
}
