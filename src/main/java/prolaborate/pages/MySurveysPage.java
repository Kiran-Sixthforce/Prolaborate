package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

public class MySurveysPage extends BasePage {

    // --- Locators ---
    private final By pageRoot      = By.cssSelector("app-my-surveys-page");
    private final By pageTitle     = By.xpath("//app-title//span[@role='heading' and normalize-space()='My Surveys']");
    private final By noDataBlock   = By.cssSelector("app-my-surveys-page app-nodata-block");
    private final By noDataMessage = By.xpath("//app-my-surveys-page//app-nodata-block//p[normalize-space()='No surveys assigned to you']");

    private final WebDriverWait wait;

    public MySurveysPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    // --- Page Actions ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    public boolean isTitleDisplayed() {
        return isElementDisplayed(pageTitle);
    }

    public boolean isNoDataDisplayed() {
        return isElementDisplayed(noDataBlock);
    }

    public String getNoDataMessage() {
        return WaitUtils.waitUntilVisible(noDataMessage).getText().trim();
    }

    // --- Additions for testcase automation (N046, N047, N050, N070) ---
    // Row-scoped reads of the assigned-survey list. The locators need the table's internal
    // row structure, so they stay on the page object rather than in a step definition.

    /** True when the given survey is listed in My Surveys. */
    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
    }

    /** The participation status shown for the given assigned survey. */
    public String getMyStatus(String name) {
        By statusCell = By.xpath(surveyRowXpath(name)
                + "//td[contains(@class,'survey-status') or contains(@class,'my-status')]");
        return WaitUtils.waitUntilVisible(statusCell).getText().trim();
    }

    /** Opens an assigned survey by clicking its name link. */
    public void openSurvey(String name) {
        By link = By.xpath(surveyRowXpath(name) + "//a[normalize-space()='" + name + "']");
        WaitUtils.waitForClickable(link).click();
        WaitUtils.waitForAppReady();
    }

    private String surveyRowXpath(String name) {
        return "//app-my-surveys-page//tr[.//*[normalize-space()='" + name + "']]";
    }

    private By surveyRow(String name) {
        return By.xpath(surveyRowXpath(name));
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
