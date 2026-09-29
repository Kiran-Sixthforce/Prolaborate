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
 *
 * Reuse-first: tab switching uses the generic {@code User select {string} tab}
 * step and the Close / Reopen / Export buttons use the generic
 * {@code User click "{button}" (button|icon)} step. Only the reads/state checks
 * with no reusable equivalent live here.
 */
public class SurveyDetailPage extends BasePage {

    // --- Locators ---
    private final By pageRoot               = By.cssSelector("app-survey-detail-page");
    private final By overviewCards          = By.cssSelector("app-survey-detail-overview .stat-card .text-uppercase");
    private final By dueDateSubLabel        = By.cssSelector("app-survey-overview .info-card.due-date .days-left");
    private final By responsesTab           = By.xpath("//app-survey-detail-page//a[normalize-space()='Responses']");
    private final By exportButton           = By.xpath("//app-survey-detail-page//button[normalize-space()='Export' or contains(@aria-label,'Export')]");
    private final By closeButton            = By.xpath("//app-survey-detail-page//button[normalize-space()='Close' or contains(@aria-label,'Close survey')]");
    private final By revertButton           = By.xpath("//app-survey-detail-page//button[contains(normalize-space(),'Revert') or contains(normalize-space(),'Move to Draft')]");
    private final By participantStatusCells = By.cssSelector("app-survey-detail-page .participant-row .participant-status");

    public SurveyDetailPage(WebDriver driver) {
        super(driver);
    }

    // --- Page Actions / Reads ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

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

    public boolean hasDueDateDaysLeftSubLabel() {
        return isElementDisplayed(dueDateSubLabel);
    }

    /** Recommendation text rendered for the response block whose question title matches. */
    public String getRecommendation(String questionTitle) {
        By rec = By.xpath("//app-survey-detail-page//div[contains(@class,'response-block')]"
                + "[.//*[normalize-space()='" + questionTitle + "']]"
                + "//*[contains(@class,'recommendation')]");
        return WaitUtils.waitUntilVisible(rec).getText().trim();
    }

    public boolean isResponsesTabAvailable() {
        return isElementDisplayed(responsesTab);
    }

    public boolean isExportAvailable() {
        return isElementDisplayed(exportButton);
    }

    public boolean isCloseOptionAvailable() {
        return isElementDisplayed(closeButton);
    }

    public boolean isRevertToDraftAvailable() {
        return isElementDisplayed(revertButton);
    }

    // --- Additions for testcase automation (N090, N091) ---

    /**
     * The "Current EA Value" shown on the Responses tab for an element-sourced question. The
     * value sits in a column of the response block, so it needs the block's internal structure.
     */
    public String getCurrentEaValue(String questionTitle) {
        By value = By.xpath("//app-survey-detail-page//div[contains(@class,'response-card')"
                + " or contains(@class,'response-block')]"
                + "[.//*[contains(normalize-space(),\"" + questionTitle + "\")]]"
                + "//*[contains(@class,'current-ea-value') or contains(@class,'ea-value')]");
        return WaitUtils.waitUntilVisible(value).getText().trim();
    }

    /** Status text of every participant row on the detail page. */
    public List<String> getParticipantStatuses() {
        return driver.findElements(participantStatusCells).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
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
