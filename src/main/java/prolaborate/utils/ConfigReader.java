package prolaborate.utils;

import java.io.InputStream;
import java.util.Properties;

public final class ConfigReader {

    private static final Properties properties = new Properties();

    private ConfigReader() {
    }

    static {
        load("config.properties");
        load("testdata.properties");
    }

    // Load config.properties only once
    private static void load(String fileName) {
        try (InputStream is = ConfigReader.class
                .getClassLoader()
                .getResourceAsStream(fileName)) {

            if (is == null) {
                throw new RuntimeException("Property file not found: " + fileName);
            }
            properties.load(is);

        } catch (Exception e) {
            throw new RuntimeException("Failed to load property file: " + fileName, e);
        }
    }

    public static String get(String key) {
        String value = properties.getProperty(key);
        if (value == null) {
            throw new RuntimeException("Property key not found: " + key);
        }
        return value.trim();
    }

    public static int getInt(String key) {
        return Integer.parseInt(get(key));
    }

    public static boolean getBoolean(String key) {
        return Boolean.parseBoolean(get(key));
    }
}
