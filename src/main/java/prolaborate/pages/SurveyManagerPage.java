package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

public class SurveyManagerPage extends BasePage {

    private final By permissionDenied    = By.xpath("//*[normalize-space()='Permission Denied!' or contains(@class,'permission-denied')]");

    private final WebDriverWait wait;

    public SurveyManagerPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    // --- Page Actions ---

    public boolean isSidebarItemVisible(String name) {
        By item = By.xpath("//app-survey-manager-side-bar//p[normalize-space()='" + name + "']");
        return isElementDisplayed(item);
    }

    public boolean isPermissionDeniedDisplayed() {
        return isElementDisplayed(permissionDenied);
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
