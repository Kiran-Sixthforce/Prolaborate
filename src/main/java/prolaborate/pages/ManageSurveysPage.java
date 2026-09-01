package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitForClickable;

public class ManageSurveysPage extends BasePage {

    // --- Locators ---

    private final By templateCardsRoot = By.cssSelector("app-survey-template-cards");
    private final By mgmtTable         = By.cssSelector("app-survey-management-table");


    // --- Additions for testcase automation (N006-N011) ---
    private final By tableHeaders   = By.cssSelector("app-survey-management-table table thead th");
    private final By rowStatusCells = By.cssSelector("app-survey-management-table table tbody tr td.survey-status");

    public ManageSurveysPage(WebDriver driver) {
        super(driver);
    }

    // --- Page Actions ---

    /**
     * Clicks a survey template card by its visible name (e.g. "Cloud Readiness Assessment").
     * Each template card carries its own data-test (survey-manage-cloud-card, -lifecycle-card,
     * -rationalization-card, -stakeholder-card), so they are disambiguated by the aria-label
     * prefix instead — the aria-label is "<Name> - <N> questions". The "Create Survey" card is
     * NOT a template card — drive it via the existing "User click the {string} card" step with
     * Card.Create_Survey.
     */


    public boolean areTemplateCardsDisplayed() {
        return isElementDisplayed(templateCardsRoot);
    }



    // --- Additions: survey-row actions & table reads.
    //     Row selection (checkbox), Delete/Save buttons and confirm dialogs are driven from
    //     features via the existing generic steps; only the reads/actions with no reusable
    //     equivalent live here. ---

    /** Column header labels of the survey management table, in order. */
    public List<String> getTableColumnHeaders() {
        WaitUtils.waitUntilVisible(mgmtTable);
        return driver.findElements(tableHeaders).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** Applies the Status column filter for the given status value. */
    public void filterByStatus(String status) {
        waitForClickable(By.xpath("//th//span[text()='Status']/following-sibling::div")).click();
        waitForClickable(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        By option = By.xpath("//p-multiselect-item[.='"+status+"']");
        WaitUtils.waitForClickable(option).click();
        sleep();
    }

    /** Status text of every survey row currently listed. */
    public List<String> getListedSurveyStatuses() {
        return driver.findElements(rowStatusCells).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
    }


    // --- Additions for testcase automation (N079, N100) ---

    /**
     * True when the given column header offers a PrimeNG sort or filter control. Used to assert
     * that Participant Count and Response are neither sortable nor filterable.
     */
    public boolean hasSortOrFilterControl(String columnName) {
        By control = By.xpath("//app-survey-management-table//th[.//*[normalize-space()='"
                + columnName + "'] or normalize-space()='" + columnName + "']"
                + "//*[self::p-sorticon or self::p-columnfilter"
                + " or contains(@class,'p-sortable-column-icon')"
                + " or contains(@class,'p-column-filter')]");
        WaitUtils.waitUntilVisible(mgmtTable);
        return !driver.findElements(control).isEmpty();
    }

    private String surveyRowXpath(String name) {
        return "//app-survey-management-table//tr[.//*[normalize-space()='" + name + "']]";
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
