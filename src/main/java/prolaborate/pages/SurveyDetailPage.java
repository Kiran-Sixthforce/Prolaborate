package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * Survey Detail page — Overview / Responses tabs, response export, and the
 * close / reopen / revert controls surfaced after opening a survey from the
 * Manage Surveys table.

 * Reuse-first: tab switching uses the generic {@code User select {string} tab}
 * step and the Close / Reopen / Export buttons use the generic
 * {@code User click "{button}" (button|icon)} step. Only the reads/state checks
 * with no reusable equivalent live here.
 */
public class SurveyDetailPage extends BasePage {

    private final By overviewCards          = By.cssSelector("app-survey-detail-overview .stat-card .text-uppercase");

    private final By responsesTab           = By.xpath("//app-survey-detail-page//a[normalize-space()='Responses']");

    public SurveyDetailPage(WebDriver driver) {
        super(driver);
    }

    // --- Page Actions / Reads ---

    public boolean isTabDisplayed(String tab) {
        By t = By.xpath("//app-survey-detail-page//a[normalize-space()='" + tab + "']");
        return isElementDisplayed(t);
    }

    /** Titles of the Overview info cards, in order. */
    public List<String> getOverviewCardTitles() {
        WaitUtils.waitForAppReady();
        return driver.findElements(overviewCards).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isResponsesTabAvailable() {
        return isElementDisplayed(responsesTab);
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
