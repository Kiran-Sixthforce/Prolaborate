package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.WaitUtils;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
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

    private final By overviewCards          = By.cssSelector("app-survey-detail-overview .stat-card > div:first-child");

    private final By responsesTab           = By.xpath("//app-survey-detail-page//a[normalize-space()='Responses']");

    private final By participantHeaders     = By.cssSelector("app-survey-detail-overview table thead th");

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

    // --- Additions for testcase automation (N133, N170, N176, N198) ---
    //
    // Overview participant-table reads. The Responses tab lives in its own page object
    // (SurveyResponsesPage) so neither class carries two screens' worth of locators.
    //
    // Locator provenance: `app-survey-detail-overview` and `app-survey-detail-page` are confirmed
    // against the shipped locators above. The participant-table selectors are PROVISIONAL —
    // there is no `.ai/dom` snapshot of Survey Detail. Recapture and correct if they miss.

    /** Numeric/summary value rendered on each Overview info card, keyed by card title. */
    public Map<String, String> getOverviewCardValues() {
        WaitUtils.waitForAppReady();
        Map<String, String> values = new LinkedHashMap<>();
        for (WebElement card : driver.findElements(
                By.cssSelector("app-survey-detail-overview .stat-card"))) {
            String title = card.findElement(By.cssSelector(".text-uppercase")).getText().trim();
            String value = card.getText().replace(title, "").trim();
            values.put(title, value.isEmpty() ? "" : value.split("\\R")[0].trim());
        }
        return values;
    }

    /** Column header labels of the Overview participant table, in order. */
    public List<String> getParticipantColumnHeaders() {
        WaitUtils.waitForAppReady();
        return driver.findElements(participantHeaders).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** True when the given participant-table column header carries a sort control. */
    public boolean isParticipantColumnSortable(String columnName) {
        WaitUtils.waitForAppReady();
        return !driver.findElements(By.xpath("//app-survey-detail-overview//th[normalize-space()='" + columnName + "']//p-sorticon")).isEmpty();
    }

    /** Clicks the given participant-table header once to toggle its sort direction. */
    public void sortParticipantsBy(String columnName) {
        WaitUtils.waitForClickable((participantHeaderXpath(columnName))).click();
        WaitUtils.sleep();
    }

    /** Visible cell text of the given participant-table column, in display order. */
    public List<String> getParticipantColumnValues(String columnName) {
        WaitUtils.waitForAppReady();
        List<String> headers = getParticipantColumnHeaders();
        int index = headers.indexOf(columnName) + 1;
        if (index == 0) {
            throw new IllegalArgumentException(
                    "Participant column '" + columnName + "' not found. Headers: " + headers);
        }
        return driver.findElements(By.cssSelector(
                        "app-survey-detail-overview table tbody tr td:nth-child(" + index + ")")).stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
    }

    /**
     * Name as rendered in the participant table. A participant deleted from the portal after
     * responding is shown as "Archived User" rather than their original name.
     */
    public String getParticipantDisplayName(String rowIdentifier) {
        WebElement row = WaitUtils.waitUntilVisible(By.xpath(
                "//app-survey-detail-overview//tr[.//*[contains(normalize-space(),'"
                        + rowIdentifier + "')]]"));
        return row.findElement(By.cssSelector("td:nth-child(1)")).getText().trim();
    }

    private By participantHeaderXpath(String columnName) {
        return By.xpath("//app-survey-detail-overview//th[normalize-space()='" + columnName + "']");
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
