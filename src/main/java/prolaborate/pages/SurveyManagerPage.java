package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

import static prolaborate.core.driver.DriverManager.getDriver;

public class SurveyManagerPage extends BasePage {

    // --- Locators ---
    private final By sideBarRoot       = By.cssSelector("app-survey-manager-side-bar");
    private final By sideBarHeaderName = By.cssSelector("span.repo-browser-header-name");
    private final By manageSurveysLink = By.cssSelector("a[data-test='survey-sidebar-manage-link']");
    private final By mySurveysLink     = By.cssSelector("a[data-test='survey-sidebar-my-surveys-link']");
    private final By templatesLink     = By.cssSelector("a[data-test='survey-sidebar-templates-link']");
    private final By sideBarToggleBtn  = By.cssSelector("button[aria-label='Survey Manager']");

    private final WebDriverWait wait;

    public SurveyManagerPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    // --- Page Actions ---

    public void navigateToManageSurveys() {
        WaitUtils.waitForClickable(manageSurveysLink).click();
        WaitUtils.waitForAppReady();
    }

    public void navigateToMySurveys() {
        WaitUtils.waitForClickable(mySurveysLink).click();
        WaitUtils.waitForAppReady();
    }

    public void navigateToTemplates() {
        WaitUtils.waitForClickable(templatesLink).click();
        WaitUtils.waitForAppReady();
    }

    public void toggleSideBar() {
        WaitUtils.waitForClickable(sideBarToggleBtn).click();
    }

    public boolean isSideBarDisplayed() {
        return isElementDisplayed(sideBarRoot);
    }

    public String getSideBarHeader() {
        return WaitUtils.waitUntilVisible(sideBarHeaderName).getText().trim();
    }

    public boolean isSidebarItemVisible(String name) {
        By item = By.xpath("//app-survey-manager-side-bar//p[normalize-space()='" + name + "']");
        return isElementDisplayed(item);
    }

    // --- Private Helper ---
    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}
