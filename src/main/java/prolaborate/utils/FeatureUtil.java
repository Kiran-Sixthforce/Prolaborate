package prolaborate.utils;

import io.cucumber.java.Scenario;

public class FeatureUtil {

    public static String moduleName;
    public static String featureName;
    public static String featureFile;

    public static void extractFeatureData(Scenario scenario) {

        String uri = scenario.getUri().toString();
        String[] uriParts = uri.replace("\\", "/").split("/");

        featureFile = uriParts[uriParts.length - 1];
        moduleName = uriParts[uriParts.length - 2];
        featureName = featureFile.split("\\.")[0];
    }
}
