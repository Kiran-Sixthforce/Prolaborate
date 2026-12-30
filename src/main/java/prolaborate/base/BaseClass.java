package prolaborate.base;

import prolaborate.core.driver.DriverFactory;
import prolaborate.core.driver.DriverManager;
import prolaborate.utils.ConfigReader;

public class BaseClass {

    // START TEST SESSION
    public static void initialize() {

        String browser = ConfigReader.get("browser");
        String url = ConfigReader.get("url");

        DriverFactory.initDriver(browser);
        DriverManager.getDriver().get(url);
    }

    // END TEST SESSION
    public static void quit() {
        DriverFactory.quitAll();
    }

    public static String getTitle() {
        return DriverManager.getDriver().getTitle();
    }

    public static String getUrl() {
        String currentUrl = DriverManager.getDriver().getCurrentUrl();
        System.out.println("Current URl : " + currentUrl);
        return currentUrl;
    }

}
