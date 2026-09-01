package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

public class MySurveysPage extends BasePage {

    // --- Locators ---

    private final WebDriverWait wait;

    public MySurveysPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }



    // --- Additions for testcase automation (N046, N047, N050, N070) ---
    // Row-scoped reads of the assigned-survey list. The locators need the table's internal
    // row structure, so they stay on the page object rather than in a step definition.

    /** True when the given survey is listed in My Surveys. */
    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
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
