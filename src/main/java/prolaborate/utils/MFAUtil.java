package prolaborate.utils;

import org.json.JSONObject;
import prolaborate.utils.ConfigReader;

import java.io.FileWriter;
import java.nio.file.Files;
import java.nio.file.Paths;

public class MFAUtil {

    static String path = ConfigReader.get("mfaSecretsPath");

    public static void saveSecretToJson(String user, String secret) {

        try {
            String content = new String(Files.readAllBytes(Paths.get(path)));
            JSONObject obj = new JSONObject(content);
            obj.put(user, secret);

            FileWriter file = new FileWriter(path);
            file.write(obj.toString(4));
            file.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public static String readSecretFromJson(String user) {
        try {
            String content = new String(Files.readAllBytes(Paths.get(path)));
            JSONObject obj = new JSONObject(content);
            return obj.getString(user);

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }


}
