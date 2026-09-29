# Enterprise-Grade Test Automation Framework Redesign

## 1. RECOMMENDED FOLDER STRUCTURE

```
src/
├── main/
│   └── java/prolaborate/
│       ├── config/                    # Configuration management
│       │   ├── ConfigReader.java      # Centralized config reading
│       │   ├── EnvironmentConfig.java # Environment-specific settings
│       │   └── DriverConfig.java      # Driver configuration constants
│       │
│       ├── core/
│       │   ├── driver/
│       │   │   ├── DriverManager.java       # Driver lifecycle (keep existing)
│       │   │   ├── DriverFactory.java       # Factory pattern for driver creation
│       │   │   ├── BrowserType.java         # Enum for browser types
│       │   │   └── CapabilityBuilder.java   # Build browser capabilities
│       │   │
│       │   ├── context/
│       │   │   ├── ScenarioContext.java     # Scenario data (keep existing)
│       │   │   ├── TestDataProvider.java    # Test data management
│       │   │   └── ContextKeys.java         # Constants for context keys
│       │   │
│       │   ├── wait/                  # CENTRALIZED WAIT STRATEGIES
│       │   │   ├── WaitStrategy.java        # Interface for wait strategies
│       │   │   ├── DefaultWaitStrategy.java # Standard waits
│       │   │   ├── FluentWaitStrategy.java  # Fluent wait implementation
│       │   │   └── WaitFactory.java         # Factory for creating waits
│       │   │
│       │   └── listener/              # REPORTING & LOGGING
│       │       ├── TestListener.java         # Test lifecycle events
│       │       ├── ScreenshotListener.java  # Screenshot capture
│       │       ├── LoggingListener.java     # Centralized logging
│       │       └── ReportListener.java      # Report generation
│       │
│       ├── pages/
│       │   ├── BasePage.java          # Base page with enhancements
│       │   ├── PageComponent.java      # Reusable UI components
│       │   └── [PageObjects]/         # Organized by feature
│       │       ├── auth/
│       │       │   └── LoginPage.java
│       │       ├── dashboard/
│       │       │   ├── DashboardPage.java
│       │       │   ├── WidgetComponent.java
│       │       │   └── FilterComponent.java
│       │       └── admin/
│       │           └── UserManagementPage.java
│       │
│       ├── actions/                   # REUSABLE ACTION LAYER
│       │   ├── BaseAction.java        # Base for all actions
│       │   ├── UIActions.java         # Click, type, select operations
│       │   ├── WaitActions.java       # All wait operations
│       │   ├── NavigationActions.java # URL & navigation actions
│       │   ├── VerificationActions.java # Assertions & validations
│       │   └── JavaScriptActions.java # JS execution & interactions
│       │
│       ├── api/                       # API TESTING SUPPORT
│       │   ├── ApiClient.java         # API client wrapper
│       │   ├── ApiResponse.java       # Response wrapper
│       │   └── endpoints/
│       │       └── UserEndpoints.java
│       │
│       ├── utils/
│       │   ├── LoggerUtil.java        # Logging (SLF4J wrapper)
│       │   ├── PropertyReader.java    # Property file reading
│       │   ├── DateTimeUtil.java      # Date utilities
│       │   ├── FileUtil.java          # File operations
│       │   ├── ExcelUtil.java         # Excel operations
│       │   ├── PdfUtil.java           # PDF operations
│       │   ├── DatabaseUtil.java      # DB operations
│       │   ├── MailUtil.java          # Email operations
│       │   └── RetryUtil.java         # Retry logic
│       │
│       └── exceptions/                # CUSTOM EXCEPTIONS
│           ├── AutomationException.java
│           ├── WaitTimeoutException.java
│           ├── ElementNotFoundException.java
│           └── InvalidConfigException.java
│
├── test/
│   └── java/prolaborate/
│       ├── base/
│       │   ├── BaseTest.java          # Base test class with hooks
│       │   ├── BaseSteps.java         # Base step definitions
│       │   ├── PageObjectManager.java # Page object access
│       │   └── TestContext.java       # Test execution context
│       │
│       ├── stepDefinitions/
│       │   └── [FeatureArea]/
│       │       ├── AuthenticationSteps.java
│       │       ├── DashboardSteps.java
│       │       ├── UserManagementSteps.java
│       │       └── CommonSteps.java
│       │
│       ├── hooks/
│       │   ├── Hooks.java             # Before/After hooks
│       │   ├── ScreenshotHook.java    # Screenshot on failure
│       │   └── LoggingHook.java       # Logging setup/cleanup
│       │
│       ├── runners/
│       │   ├── TestRunner.java        # Main test runner
│       │   ├── SmokeTestRunner.java   # Smoke tests
│       │   ├── RegressionTestRunner.java
│       │   └── SanityTestRunner.java
│       │
│       └── data/
│           ├── TestDataFactory.java   # Test data creation
│           ├── fixtures/              # JSON fixtures
│           └── datasets/              # CSV datasets
│
└── test/resources/
    ├── features/                      # Gherkin feature files
    │   ├── auth/
    │   ├── dashboard/
    │   └── admin/
    ├── config/
    │   ├── config.properties          # Default config
    │   ├── config-dev.properties      # Dev environment
    │   ├── config-qa.properties       # QA environment
    │   ├── config-stage.properties    # Staging environment
    │   └── config-prod.properties     # Production environment
    └── reports/                       # Test reports output
```

---

## 2. SAMPLE BASE CLASSES (Enterprise-Grade)

### A. Enhanced BasePage with Action Methods

```java
package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.PageFactory;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.actions.UIActions;
import prolaborate.actions.WaitActions;
import prolaborate.utils.LoggerUtil;
import java.time.Duration;

public abstract class BasePage {
    protected WebDriver driver;
    protected JavascriptExecutor jsExecutor;
    protected UIActions actions;
    protected WaitActions waits;
    protected LoggerUtil logger;
    private static final Duration DEFAULT_TIMEOUT = Duration.ofSeconds(10);

    public BasePage(WebDriver driver) {
        this.driver = driver;
        this.jsExecutor = (JavascriptExecutor) driver;
        this.actions = new UIActions(driver);
        this.waits = new WaitActions(driver);
        this.logger = LoggerUtil.getInstance();
        PageFactory.initElements(driver, this);
    }

    // ==== CORE PAGE OPERATIONS ====

    /**
     * Verify page is loaded by checking URL and key elements
     */
    protected abstract void verifyPageLoad();

    /**
     * Get the page title/name for logging
     */
    protected abstract String getPageName();

    // ==== CONVENIENCE METHODS ====

    protected void click(By locator) {
        logger.info("Clicking element: " + locator);
        waits.waitForClickable(locator);
        actions.click(locator);
    }

    protected void type(By locator, String text) {
        logger.info("Typing into " + locator + ": " + text);
        waits.waitForPresence(locator);
        actions.clearAndType(locator, text);
    }

    protected String getText(By locator) {
        logger.info("Getting text from: " + locator);
        waits.waitForVisibility(locator);
        return actions.getText(locator);
    }

    protected boolean isElementVisible(By locator) {
        return actions.isElementDisplayed(locator);
    }

    protected boolean waitForCondition(Duration timeout, java.util.function.Predicate<WebDriver> condition) {
        try {
            WebDriverWait wait = new WebDriverWait(driver, timeout);
            return wait.until(d -> condition.test(d));
        } catch (Exception e) {
            logger.error("Condition wait failed: " + e.getMessage());
            return false;
        }
    }

    protected void scrollToElement(By locator) {
        WebElement element = driver.findElement(locator);
        jsExecutor.executeScript("arguments[0].scrollIntoView({block:'center'});", element);
    }

    protected void switchToFrame(By frameLocator) {
        driver.switchTo().frame(driver.findElement(frameLocator));
        logger.info("Switched to frame: " + frameLocator);
    }

    protected void switchToDefaultContent() {
        driver.switchTo().defaultContent();
        logger.info("Switched to default content");
    }
}
```

### B. Centralized Wait Strategy Interface & Implementation

```java
package prolaborate.core.wait;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import java.time.Duration;

public interface WaitStrategy {
    WebElement waitForElement(By locator);
    boolean waitForCondition(java.util.function.Predicate<?> condition);
    void waitForInvisibility(By locator);
}

// ========================================

package prolaborate.core.wait;

import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.FluentWait;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.config.DriverConfig;
import prolaborate.exceptions.WaitTimeoutException;
import prolaborate.utils.LoggerUtil;
import java.time.Duration;

public class DefaultWaitStrategy implements WaitStrategy {
    private WebDriver driver;
    private LoggerUtil logger;
    private Duration timeout;

    public DefaultWaitStrategy(WebDriver driver) {
        this.driver = driver;
        this.logger = LoggerUtil.getInstance();
        this.timeout = Duration.ofSeconds(DriverConfig.WAIT_TIMEOUT);
    }

    @Override
    public WebElement waitForElement(By locator) {
        try {
            logger.debug("Waiting for element visibility: " + locator);
            return new WebDriverWait(driver, timeout)
                    .until(ExpectedConditions.visibilityOfElementLocated(locator));
        } catch (TimeoutException e) {
            throw new WaitTimeoutException("Element not visible after " + timeout.getSeconds() + "s: " + locator, e);
        }
    }

    public WebElement waitForClickable(By locator) {
        try {
            logger.debug("Waiting for element clickable: " + locator);
            return new WebDriverWait(driver, timeout)
                    .until(ExpectedConditions.elementToBeClickable(locator));
        } catch (TimeoutException e) {
            throw new WaitTimeoutException("Element not clickable after " + timeout.getSeconds() + "s: " + locator, e);
        }
    }

    public WebElement waitForPresence(By locator) {
        try {
            logger.debug("Waiting for element presence: " + locator);
            return new WebDriverWait(driver, timeout)
                    .until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (TimeoutException e) {
            throw new WaitTimeoutException("Element not found after " + timeout.getSeconds() + "s: " + locator, e);
        }
    }

    @Override
    public void waitForInvisibility(By locator) {
        try {
            logger.debug("Waiting for element invisibility: " + locator);
            new WebDriverWait(driver, timeout)
                    .until(ExpectedConditions.invisibilityOfElementLocated(locator));
        } catch (TimeoutException e) {
            logger.warn("Element still visible after timeout: " + locator);
        }
    }

    @Override
    public boolean waitForCondition(java.util.function.Predicate<?> condition) {
        try {
            return new FluentWait<>(driver)
                    .withTimeout(timeout)
                    .pollingEvery(Duration.ofMillis(300))
                    .ignoring(NoSuchElementException.class)
                    .ignoring(StaleElementReferenceException.class)
                    .until(d -> (boolean) condition.test(d));
        } catch (TimeoutException e) {
            logger.error("Condition wait timeout after " + timeout.getSeconds() + "s");
            return false;
        }
    }

    public void setCustomTimeout(Duration customTimeout) {
        this.timeout = customTimeout;
    }
}
```

### C. Base Steps with Dependency Injection

```java
package org.test.prolaborate.base;

import io.cucumber.java.Before;
import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import org.openqa.selenium.WebDriver;
import prolaborate.core.context.ScenarioContext;
import prolaborate.core.driver.DriverManager;
import prolaborate.utils.LoggerUtil;

import java.util.HashMap;
import java.util.Map;

public class BaseSteps {
    private static final ThreadLocal<PageObjectManager> PAGE_OBJECTS = new ThreadLocal<>();
    private static final ThreadLocal<ScenarioContext> SCENARIO_CONTEXT = new ThreadLocal<>();
    protected LoggerUtil logger;

    @Before
    public void setUp(Scenario scenario) {
        logger = LoggerUtil.getInstance();
        logger.info("========== Starting Scenario: " + scenario.getName() + " ==========");

        WebDriver driver = DriverManager.getDriver();
        PAGE_OBJECTS.set(new PageObjectManager(driver));
        SCENARIO_CONTEXT.set(new ScenarioContext());
    }

    @After
    public void tearDown(Scenario scenario) {
        if (scenario.isFailed()) {
            logger.error("Scenario FAILED: " + scenario.getName());
            // Screenshot/Report logic here
        } else {
            logger.info("Scenario PASSED: " + scenario.getName());
        }

        clearPages();
        clearContext();
        logger.info("========== Scenario Complete ==========\n");
    }

    protected PageObjectManager pages() {
        PageObjectManager pages = PAGE_OBJECTS.get();
        if (pages == null) {
            throw new IllegalStateException("Page objects not initialized");
        }
        return pages;
    }

    protected ScenarioContext context() {
        ScenarioContext context = SCENARIO_CONTEXT.get();
        if (context == null) {
            throw new IllegalStateException("Scenario context not initialized");
        }
        return context;
    }

    protected void clearPages() {
        PAGE_OBJECTS.remove();
    }

    protected void clearContext() {
        SCENARIO_CONTEXT.remove();
    }
}
```

---

## 3. REUSABLE STEP DEFINITION STRATEGY

### A. Step Definition Organization Pattern

```
Feature-Driven Organization (Recommended):
├── stepDefinitions/
│   ├── auth/
│   │   └── LoginSteps.java           # Login-specific steps
│   ├── dashboard/
│   │   ├── DashboardSteps.java       # Dashboard feature steps
│   │   └── WidgetSteps.java          # Widget interaction steps
│   ├── common/
│   │   ├── NavigationSteps.java      # Common navigation
│   │   ├── VerificationSteps.java    # Common assertions
│   │   └── ApiSteps.java             # API-related steps
```

### B. Step Definition Template (Modular & Reusable)

```java
package org.test.prolaborate.stepDefinitions.auth;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.pages.auth.LoginPage;
import prolaborate.core.context.ScenarioContext;
import prolaborate.utils.LoggerUtil;

public class LoginSteps extends BaseSteps {

    /**
     * USER NAVIGATES TO LOGIN PAGE
     * Reusable for multiple scenarios
     */
    @Given("user navigates to login page")
    public void navigateToLoginPage() {
        logger.info("Navigating to login page");
        LoginPage loginPage = pages().loginPage();
        loginPage.navigateTo();
        loginPage.verifyPageLoad();
        
        context().put("currentPage", "LoginPage");
    }

    /**
     * USER LOGS IN WITH CREDENTIALS
     * Parameterized for data-driven testing
     */
    @When("user logs in with username {string} and password {string}")
    public void loginWithCredentials(String username, String password) {
        logger.info("Logging in with username: " + username);
        LoginPage loginPage = pages().loginPage();
        
        loginPage.enterUsername(username);
        loginPage.enterPassword(password);
        loginPage.clickLoginButton();
        
        // Store credentials for later verification
        context().put("loggedInUser", username);
    }

    /**
     * LOGIN FAILS WITH MESSAGE
     * Flexible assertion pattern
     */
    @Then("login should fail with error message {string}")
    public void verifyLoginError(String expectedError) {
        logger.info("Verifying login error: " + expectedError);
        LoginPage loginPage = pages().loginPage();
        
        String actualError = loginPage.getErrorMessage();
        assert actualError.contains(expectedError) : 
            "Expected error '" + expectedError + "' but got '" + actualError + "'";
        
        logger.info("Error message verified successfully");
    }

    /**
     * USER IS ON DASHBOARD
     * Chainable with other steps
     */
    @Then("user is successfully logged in to dashboard")
    public void verifyDashboardLoad() {
        logger.info("Verifying dashboard load");
        LoginPage loginPage = pages().loginPage();
        loginPage.verifyPageLoad();
        
        context().put("loginStatus", "SUCCESS");
    }
}
```

### C. Common/Shared Steps Pattern

```java
package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.core.context.ScenarioContext;

public class VerificationSteps extends BaseSteps {

    @Then("element with locator {string} should be visible")
    public void verifyElementVisible(String locatorKey) {
        logger.info("Verifying element visibility: " + locatorKey);
        assert pages().isElementVisible(locatorKey) : locatorKey + " is not visible";
    }

    @Then("text {string} should be displayed on page")
    public void verifyTextOnPage(String expectedText) {
        logger.info("Verifying text: " + expectedText);
        String pageSource = DriverManager.getDriver().getPageSource();
        assert pageSource.contains(expectedText) : "Text not found: " + expectedText;
    }

    @Then("page title should contain {string}")
    public void verifyPageTitle(String expectedTitle) {
        logger.info("Verifying page title contains: " + expectedTitle);
        String actualTitle = DriverManager.getDriver().getTitle();
        assert actualTitle.contains(expectedTitle) : 
            "Expected '" + expectedTitle + "' in title but got '" + actualTitle + "'";
    }

    @Then("wait {int} seconds")
    public void waitSeconds(int seconds) {
        logger.info("Waiting for " + seconds + " seconds");
        try {
            Thread.sleep(seconds * 1000L);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}
```

---

## 4. BEST PRACTICES FOR WAITS, DRIVER, REPORTING

### A. Centralized Driver Management

```java
package prolaborate.core.driver;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.firefox.FirefoxDriver;
import org.openqa.selenium.firefox.FirefoxOptions;
import io.github.bonigarcia.wdm.WebDriverManager;
import prolaborate.config.DriverConfig;
import prolaborate.utils.LoggerUtil;
import java.time.Duration;

public class DriverFactory {
    private static final LoggerUtil logger = LoggerUtil.getInstance();

    public static WebDriver createDriver(BrowserType browser) {
        WebDriver driver;
        
        switch (browser) {
            case CHROME:
                driver = createChromeDriver();
                break;
            case FIREFOX:
                driver = createFirefoxDriver();
                break;
            default:
                throw new IllegalArgumentException("Unsupported browser: " + browser);
        }

        configureDriver(driver);
        return driver;
    }

    private static WebDriver createChromeDriver() {
        logger.info("Initializing Chrome Driver");
        WebDriverManager.chromedriver().setup();
        
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--disable-popup-blocking");
        options.addArguments("--disable-notifications");
        options.addArguments("--disable-blink-features=AutomationControlled");
        
        if (DriverConfig.HEADLESS) {
            options.addArguments("--headless");
        }
        
        return new ChromeDriver(options);
    }

    private static WebDriver createFirefoxDriver() {
        logger.info("Initializing Firefox Driver");
        WebDriverManager.firefoxdriver().setup();
        
        FirefoxOptions options = new FirefoxOptions();
        if (DriverConfig.HEADLESS) {
            options.addArguments("--headless");
        }
        
        return new FirefoxDriver(options);
    }

    private static void configureDriver(WebDriver driver) {
        driver.manage().window().maximize();
        
        Duration implicitWait = Duration.ofSeconds(DriverConfig.IMPLICIT_WAIT);
        driver.manage().timeouts().implicitlyWait(implicitWait);
        driver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(DriverConfig.PAGE_LOAD_TIMEOUT));
    }
}
```

### B. Configuration Management

```java
package prolaborate.config;

import prolaborate.utils.PropertyReader;

public class DriverConfig {
    private static final PropertyReader props = PropertyReader.getInstance();
    
    public static final String BASE_URL = props.get("app.baseUrl");
    public static final String BROWSER = props.get("browser.type", "chrome");
    public static final int IMPLICIT_WAIT = Integer.parseInt(props.get("wait.implicit", "10"));
    public static final int WAIT_TIMEOUT = Integer.parseInt(props.get("wait.timeout", "15"));
    public static final int PAGE_LOAD_TIMEOUT = Integer.parseInt(props.get("wait.pageLoad", "30"));
    public static final boolean HEADLESS = Boolean.parseBoolean(props.get("browser.headless", "false"));
    public static final String REPORT_PATH = props.get("report.path", "target/reports");
    public static final String SCREENSHOT_ON_FAILURE = props.get("screenshot.onFailure", "true");
}
```

### C. Advanced Reporting with Listeners

```java
package prolaborate.core.listener;

import io.cucumber.plugin.event.TestRunFinished;
import io.cucumber.plugin.event.TestRunStarted;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import prolaborate.core.driver.DriverManager;
import prolaborate.utils.LoggerUtil;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

public class ScreenshotListener {
    private LoggerUtil logger = LoggerUtil.getInstance();
    
    public static String captureScreenshot(String screenshotName) {
        try {
            WebDriver driver = DriverManager.getDriver();
            TakesScreenshot ts = (TakesScreenshot) driver;
            File source = ts.getScreenshotAs(OutputType.FILE);
            
            String timestamp = new SimpleDateFormat("ddMMyyyyHHmmss").format(new Date());
            String filePath = "target/screenshots/" + screenshotName + "_" + timestamp + ".png";
            
            new File("target/screenshots").mkdirs();
            Files.copy(source.toPath(), Paths.get(filePath));
            
            return filePath;
        } catch (IOException e) {
            LoggerUtil.getInstance().error("Failed to capture screenshot: " + e.getMessage());
            return null;
        }
    }
}
```

---

## 5. EXAMPLE: OPTIMIZED TEST FLOW

### Feature File: User Login Flow

```gherkin
Feature: User Authentication
  Background:
    Given user is on login page

  @smoke @critical
  Scenario: Successful login with valid credentials
    When user logs in with username "admin@test.com" and password "SecurePass123"
    Then user is successfully logged in to dashboard
    And dashboard header should display "Welcome, Admin"

  @smoke @negative
  Scenario: Failed login with invalid password
    When user logs in with username "admin@test.com" and password "WrongPassword"
    Then login should fail with error message "Invalid credentials"
    And error notification should be visible

  @regression
  Scenario: Session timeout after inactivity
    When user logs in with username "admin@test.com" and password "SecurePass123"
    And user waits for 30 minutes of inactivity
    And user tries to navigate to dashboard
    Then user should be redirected to login page
    And session expired message should be displayed
```

### Optimized Step Implementation

```java
package org.test.prolaborate.stepDefinitions.auth;

import io.cucumber.java.Before;
import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.And;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.pages.auth.LoginPage;
import prolaborate.core.driver.DriverManager;
import prolaborate.config.DriverConfig;

import java.time.Duration;

public class UserAuthenticationSteps extends BaseSteps {
    private LoginPage loginPage;
    private DashboardPage dashboardPage;

    @Before
    public void initPages() {
        loginPage = pages().loginPage();
        dashboardPage = pages().dashboardPage();
    }

    @Given("user is on login page")
    public void navigateToLoginPage() {
        logger.info("Navigating to: " + DriverConfig.BASE_URL);
        DriverManager.getDriver().get(DriverConfig.BASE_URL);

        loginPage.verifyPageLoad();
        logger.info("Login page loaded successfully");
    }

    @When("user logs in with username {string} and password {string}")
    public void loginWithCredentials(String username, String password) {
        logger.info("STEP: Logging in as " + username);

        loginPage.enterUsername(username);
        logger.debug("Username entered: " + username);

        loginPage.enterPassword(password);
        logger.debug("Password entered");

        loginPage.clickLoginButton();
        logger.info("Login button clicked");

        // Store context for later assertions
        context().put("username", username);
        context().put("loginAttemptTime", System.currentTimeMillis());
    }

    @Then("user is successfully logged in to dashboard")
    public void verifySuccessfulLogin() {
        logger.info("ASSERTION: Verifying successful login");

        // Wait for dashboard to load
        dashboardPage.verifyPageLoad();

        // Verify user is on dashboard URL
        String currentUrl = DriverManager.getDriver().getCurrentUrl();
        assert currentUrl.contains("/dashboard") :
                "Expected dashboard URL but got: " + currentUrl;

        logger.info("Login verification PASSED");
    }

    @And("dashboard header should display {string}")
    public void verifyDashboardHeader(String expectedText) {
        logger.info("ASSERTION: Verifying dashboard header contains: " + expectedText);

        String headerText = dashboardPage.getHeaderText();
        assert headerText.contains(expectedText) :
                "Expected '" + expectedText + "' but header shows: " + headerText;

        logger.info("Header verification PASSED");
    }

    @Then("login should fail with error message {string}")
    public void verifyLoginError(String expectedError) {
        logger.info("ASSERTION: Verifying login error: " + expectedError);

        // Wait for error message to appear
        String actualError = loginPage.waitForErrorMessage();
        assert actualError.contains(expectedError) :
                "Expected error '" + expectedError + "' but got '" + actualError + "'";

        logger.info("Error message verification PASSED");
    }

    @And("error notification should be visible")
    public void verifyErrorNotification() {
        logger.info("ASSERTION: Verifying error notification visibility");

        assert loginPage.isErrorNotificationVisible() :
                "Error notification not visible";

        logger.info("Error notification verification PASSED");
    }

    @And("user waits for {int} minutes of inactivity")
    public void simulateInactivity(int minutes) {
        logger.warn("Simulating " + minutes + " minutes of inactivity");

        // Store last activity time in context
        long lastActivity = System.currentTimeMillis();
        long inactivityDuration = Duration.ofMinutes(minutes).toMillis();

        context().put("lastActivityTime", lastActivity);
        context().put("inactivityDuration", inactivityDuration);

        // Note: In real scenarios, this would be handled by the backend
        logger.info("Inactivity simulation stored in context");
    }

    @And("user tries to navigate to dashboard")
    public void navigateToDashboard() {
        logger.info("Navigating to dashboard after inactivity");
        DriverManager.getDriver().navigate().to(DriverConfig.BASE_URL + "/dashboard");
    }

    @Then("user should be redirected to login page")
    public void verifyRedirectionToLogin() {
        logger.info("ASSERTION: Verifying redirect to login page");

        String currentUrl = DriverManager.getDriver().getCurrentUrl();
        assert currentUrl.contains("/login") :
                "Expected redirect to login but URL is: " + currentUrl;

        logger.info("Redirect verification PASSED");
    }

    @And("session expired message should be displayed")
    public void verifySessionExpiredMessage() {
        logger.info("ASSERTION: Verifying session expired message");

        assert loginPage.isSessionExpiredMessageVisible() :
                "Session expired message not visible";

        logger.info("Session expired message verification PASSED");
    }

    @After(order = 1)
    public void tearDownTest(Scenario scenario) {
        if (scenario.isFailed()) {
            logger.error("SCENARIO FAILED: " + scenario.getName());
            captureScreenshot(scenario.getName());
        } else {
            logger.info("SCENARIO PASSED: " + scenario.getName());
        }
    }

    private void captureScreenshot(String name) {
        try {
            String filePath = prolaborate.core.listener.ScreenshotListener
                    .captureScreenshot(name);
            logger.info("Screenshot saved: " + filePath);
        } catch (Exception e) {
            logger.error("Failed to capture screenshot: " + e.getMessage());
        }
    }
}
```

---

## MIGRATION STRATEGY FROM CURRENT TO ENTERPRISE FRAMEWORK

### Phase 1: Infrastructure (Week 1-2)

- Create new folder structure
- Implement WaitStrategy interface & DefaultWaitStrategy
- Create LoggerUtil with SLF4J
- Implement enhanced ConfigReader

### Phase 2: Base Classes (Week 2-3)

- Update BasePage with new methods
- Create BaseAction classes
- Refactor BaseSteps with dependency injection
- Implement PageObjectManager 2.0

### Phase 3: Step Definitions (Week 3-4)

- Refactor existing steps to use new patterns
- Create shared/common steps
- Remove duplicate step implementations
- Add logging to all steps

### Phase 4: Reporting & Listeners (Week 4-5)

- Implement Cucumber listeners
- Add screenshot capture on failure
- Integrate ExtentReports properly
- Create HTML report templates

### Phase 5: Testing & Validation (Week 5-6)

- Run regression tests
- Validate all existing tests work
- Performance testing
- Load testing framework

---

## KEY IMPROVEMENTS SUMMARY

| Aspect               | Current             | Enterprise-Grade                   |
|----------------------|---------------------|------------------------------------|
| **Wait Strategy**    | Mixed in utils      | Centralized interface with factory |
| **Driver Handling**  | Basic ThreadLocal   | Enhanced with capability builder   |
| **Logging**          | System.out.println  | SLF4J with structured logging      |
| **Exceptions**       | Generic exceptions  | Custom exception hierarchy         |
| **Configuration**    | Single config file  | Environment-specific configs       |
| **Step Definitions** | Large mixed files   | Feature-based organization         |
| **Code Reusability** | Limited             | Action layer + Components          |
| **Reporting**        | Basic ExtentReports | Full listener + screenshot capture |
| **API Testing**      | Not supported       | ApiClient wrapper                  |
| **Retry Logic**      | Not implemented     | Built-in retry mechanism           |
| **Database**         | Basic utilities     | Transaction support + pooling      |

