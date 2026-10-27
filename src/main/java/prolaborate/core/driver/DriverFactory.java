package prolaborate.core.driver;

import org.apache.commons.io.FileUtils;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
import org.openqa.selenium.firefox.FirefoxDriver;
import org.openqa.selenium.firefox.FirefoxOptions;
import prolaborate.utils.ConfigReader;

import java.io.File;
import java.util.Collections;
import java.util.HashMap;

public class DriverFactory {

    public static void initDriver(@NonNull String browser) {

        System.out.println("Launching Browser: " + browser);

        WebDriver driver;

        switch (browser.toLowerCase()) {
            case "chrome" -> driver = new ChromeDriver(getChromeOptions());
            case "firefox" -> driver = new FirefoxDriver(getFirefoxOptions());
            case "edge" -> driver = new EdgeDriver(getEdgeOptions());
            default -> throw new IllegalArgumentException("Browser not supported: " + browser);
        }

        configureDriver(driver);
        DriverManager.setPrimaryDriver(driver);
    }

    public static void launchIncognito(@NonNull String browser, String url) {

        if (!browser.equalsIgnoreCase("chrome")) {
            throw new IllegalArgumentException("Incognito supported only for chrome now");
        }

        WebDriver driver = new ChromeDriver(getIncognitoChromeOptions());
        configureDriver(driver);
        driver.get(url);
        DriverManager.setIncognitoDriver(driver);

        System.out.println("Incognito launched with Chrome");
    }

    public static void switchTo(String type) {
        DriverManager.switchTo(type);

        // Ensure the browser window is focused and ready
        DriverManager.getDriver().manage().window().maximize();
        System.out.println("Driver pointer moved to: " + type);
    }

    public static void quitAll() {
        DriverManager.quitAllDrivers();
        cleanupProfiles();
    }

    private static void configureDriver(WebDriver driver) {
        boolean maximizeWindow = ConfigReader.getBoolean("maximizeWindow");

        if (maximizeWindow) {
            driver.manage().window().maximize();
        }

        driver.manage().deleteAllCookies();
    }

    private static ChromeOptions getChromeOptions() {

        String downloadPath = ConfigReader.get("downloadPath");
        String language = ConfigReader.get("language");

        ChromeOptions options = new ChromeOptions();

        options.setExperimentalOption("excludeSwitches", Collections.singletonList("enable-automation"));

        // -------- Fresh Chrome Profile (NO INCOGNITO) --------
//        String profilePath = ConfigReader.get("chrome.profile.dir") + "/Automation_Run_" + System.currentTimeMillis();
        String profilePath = ConfigReader.get("chrome.profile.dir") + "/Automation_Run_" + java.util.UUID.randomUUID();
        options.addArguments("user-data-dir=" + profilePath);

        // -------- Download & Browser Preferences --------
        HashMap<String, Object> prefs = new HashMap<>();
        prefs.put("profile.default_content_settings.popups", 0);
        prefs.put("download.default_directory", new File(downloadPath).getAbsolutePath());
        prefs.put("download.prompt_for_download", false);
        prefs.put("download.directory_upgrade", true);
        prefs.put("plugins.always_open_pdf_externally", true);

        // -------- Disable password manager & autofill --------
        prefs.put("credentials_enable_service", false);
        prefs.put("profile.password_manager_enabled", false);
        prefs.put("profile.password_manager_leak_detection", false);
        prefs.put("autofill.profile_enabled", false);
        prefs.put("autofill.password_enabled", false);
        prefs.put("autofill.credit_card_enabled", false);

        // Disable breach detection backend
        prefs.put("safebrowsing.enabled", false);
        prefs.put("safebrowsing.disable_download_protection", true);

        options.setExperimentalOption("prefs", prefs);

        // -------- Disable Chrome password UI --------
        options.addArguments("--disable-save-password-bubble");
        options.addArguments("--disable-password-generation");
        options.addArguments("--disable-features=PasswordLeakDetection");
        options.addArguments("--disable-features=PasswordManagerEnabled");
        options.addArguments("--disable-features=PasswordManagerOnboarding");
        options.addArguments("--disable-features=SafeBrowsing");
        options.addArguments("--disable-features=SafeBrowsingEnhancedProtection");

        // -------- Enterprise / Server hardening (CRITICAL) --------
        options.addArguments("--disable-sync");
        options.addArguments("--disable-cloud-policy");
        options.addArguments("--disable-component-update");
        options.addArguments("--disable-background-networking");
        options.addArguments("--disable-infobars");

        // -------- General --------
        options.addArguments("--lang=" + language);
        options.addArguments("--force-device-scale-factor=1.0");

        // -------- Headless --------
        boolean headless = Boolean.parseBoolean(ConfigReader.get("headless"));

        if (headless) {
            options.addArguments("--headless=new");
            options.addArguments("--window-size=1920,1080");
            options.addArguments("--start-maximized");
            options.addArguments("--disable-gpu");
            options.addArguments("--disable-dev-shm-usage");
            options.addArguments("--no-sandbox");
            options.addArguments("user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36");
        }

        return options;
    }

    private static FirefoxOptions getFirefoxOptions() {
        return new FirefoxOptions();
    }

    private static EdgeOptions getEdgeOptions() {
        return new EdgeOptions();
    }

    private static void cleanupProfiles() {
        try {
            File profilesDir = new File(ConfigReader.get("chrome.profile.dir"));
            File[] profiles = profilesDir.listFiles(f -> f.getName().startsWith("Automation_Run_"));
            if (profiles != null) {
                for (File f : profiles) {
                    FileUtils.deleteDirectory(f);
                }
            }
        } catch (Exception e) {
            System.out.println("Profile cleanup skipped: " + e.getMessage());
        }
    }

    private static ChromeOptions getIncognitoChromeOptions() {
        ChromeOptions options = new ChromeOptions();

        // Incognito mode
        options.addArguments("--incognito");

        // OPTIONAL but recommended
//        options.addArguments("--disable-extensions"); //For Security reason its removed
        options.addArguments("--disable-notifications");
        options.addArguments("--disable-infobars");
        options.addArguments("--start-maximized");

        options.addArguments("--force-device-scale-factor=1.0");

        return options;
    }

}
