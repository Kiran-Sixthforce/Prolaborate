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

    // --- Private Helper ---
    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}
