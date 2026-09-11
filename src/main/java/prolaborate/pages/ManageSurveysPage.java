package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitForClickable;

public class ManageSurveysPage extends BasePage {

    // --- Locators ---

    private final By templateCardsRoot = By.cssSelector("app-survey-template-cards");
    private final By mgmtTable         = By.cssSelector("app-survey-management-table");


    // --- Additions for testcase automation (N006-N011) ---
    private final By tableHeaders   = By.cssSelector("app-survey-management-table table thead th");
    private final By rowStatusCells = By.cssSelector("app-survey-management-table table tbody tr td.survey-status");

    // --- Additions for testcase automation (N131, N136, N158-N161, N163, N184-N191) ---
    private final By searchInput       = By.cssSelector(
            "app-survey-management-table input[type='search'], "
                    + "app-survey-management-table input[placeholder*='Search']");
    private final By rowNameCells      = By.cssSelector(
            "tr[data-test='survey-manage-row']");
    private final By paginatorPages    = By.cssSelector(
            "app-survey-management-table .p-paginator-page");
    private final By paginatorSummary  = By.cssSelector(
            "app-survey-management-table .p-paginator-current");
    private final By pageSizeSelector  = By.cssSelector(
            "p-table .p-select");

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
        sleep(2000);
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

    // --- Additions for testcase automation (N131, N136, N158-N161, N163, N184-N191) ---
    //
    // Global search, column sorting and the PrimeNG paginator. These reads/actions are shared by
    // 17 list testcases, so they are page methods rather than inline step logic.
    //
    // Locator provenance: `app-survey-management-table`, `p-columnfilter` and `p-multiselect` are
    // confirmed against the shipped locators above. The search input, `p-sortable-column` and
    // `p-paginator` selectors below are PROVISIONAL — `.ai/dom/manage-survey.html` was captured on
    // an empty table and contains no paginator, search box or sortable-header markup. Recapture
    // the populated screen and correct these if they miss.

    /** Types into the Manage Surveys global search box (filters the table as you type). */
    public void search(String text) {
        WebElement box = WaitUtils.waitUntilVisible(searchInput);
        box.clear();
        box.sendKeys(text);
        WaitUtils.waitForCommonLoader();
        sleep();
    }

    /** Survey Name cell of every row currently listed. */
    public List<String> getListedSurveyNames() {
        WaitUtils.waitUntilVisible(mgmtTable);
        return driver.findElements(rowNameCells).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** True when the given column header carries a PrimeNG sort control. */
    public boolean isColumnSortable(String columnName) {
        WaitUtils.waitUntilVisible(mgmtTable);
        return !driver.findElements(sortHandle(columnName)).isEmpty();
    }

    /** Visible cell text of the given column for every listed row, in display order. */
    public List<String> getColumnValues(String columnName) {
        WaitUtils.waitUntilVisible(mgmtTable);
        int index = headerIndex(columnName);
        By cells = By.cssSelector(
                "app-survey-management-table table tbody tr td:nth-child(" + index+1 + ")");
        return driver.findElements(cells).stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
    }

    /**
     * Applies the Status column filter for several statuses at once. The shipped
     * {@code filterByStatus} closes the overlay after one pick; the multi-select testcase needs
     * every value selected before the overlay is dismissed.
     */
    public void filterByStatuses(List<String> statuses) {
        waitForClickable(By.xpath("//th//span[text()='Status']/following-sibling::div")).click();
        waitForClickable(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        for (String status : statuses) {
            WaitUtils.waitForClickable(By.xpath("//p-multiselect-item[.='" + status + "']")).click();
        }
        driver.findElement(By.cssSelector("body")).click();
        sleep();
    }

    /** Navigates the paginator to the given 1-based page. */
    public void goToPage(int page) {
        WaitUtils.waitForClickable(By.xpath(
                "//app-survey-management-table//span[contains(@class,'p-paginator-page')]"
                        + "[normalize-space()='" + page + "']")).click();
        WaitUtils.waitForCommonLoader();
        sleep();
    }

    /** Number of pages the paginator currently offers. */
    public int getPageCount() {
        WaitUtils.waitUntilVisible(mgmtTable);
        return driver.findElements(paginatorPages).size();
    }

    /** Paginator summary text, e.g. "Showing 1 to 10 of 11 entries (filtered from 23 total entries)". */
    public String getPaginationSummary() {
        return WaitUtils.waitUntilVisible(paginatorSummary).getText().trim();
    }

    /** Chooses a rows-per-page value from the paginator's page-size selector. */
    public void setPageSize(int size) {
        WaitUtils.waitForClickable(pageSizeSelector).click();
        WaitUtils.waitForClickable(By.xpath(
                "//p-selectitem//li[normalize-space()='" + size + "']")).click();
        sleep();
    }

    /**
     * Creates one Draft survey end-to-end (Create Survey card → name → end date → Save Draft).
     * Used only to seed the row volume the pagination testcases need; ordinary scenarios build
     * surveys from the existing feature-level steps instead.
     */
    public void createDraftSurvey(String name) {
        WaitUtils.waitForClickable(
                By.cssSelector("[data-test='survey-manage-create-card']")).click();

        WebElement nameInput = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-step1-name-input']"));
        nameInput.clear();
        nameInput.sendKeys(name);

        WaitUtils.waitForClickable(By.cssSelector("[controlname='endDate'] input")).click();
        WaitUtils.waitForClickable(
                By.cssSelector(".ngb-dp-day[tabindex='0'], .ngb-dp-today > div")).click();

        WaitUtils.waitForClickable(
                By.xpath("//button[normalize-space()='Save Draft']")).click();
        WaitUtils.waitForCommonLoader();
        sleep();
    }

    public void createPublishedSurvey(String name) {
        waitForClickable(
                By.cssSelector("[data-test='survey-manage-create-card']")).click();

        WebElement nameInput = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-step1-name-input']"));
        nameInput.clear();
        nameInput.sendKeys(name);

        waitForClickable(By.cssSelector("[controlname='endDate'] input")).click();
        waitForClickable(
                By.cssSelector(".ngb-dp-day[tabindex='0'], .ngb-dp-today > div")).click();

        waitForClickable(By.xpath("//button[normalize-space()='Next']")).click();
        waitForClickable(By.cssSelector("a[data-test='survey-step2-add-question-link']")).click();
        waitForClickable(By.cssSelector("input[data-test='survey-step2-question-input-1']")).sendKeys("Tester name");
        waitForClickable(By.xpath("//button[normalize-space()='Next']")).click();
        driver.findElement(By.cssSelector("[data-test='survey-step3-user-search-input']")).sendKeys("Registered User");
        WebElement user = getDriver().findElement(By.xpath("//div[normalize-space(text())='Registered User']"));
        ActionUtils.mouseHover(user);
        waitForClickable(By.xpath("//div[normalize-space(text())='Registered User']/following::span[1]")).click();
        waitForClickable(By.xpath("//button[normalize-space()='Next']")).click();
        waitForClickable(By.xpath("//button[normalize-space()='Publish Survey']")).click();
        sleep();
    }

    private int headerIndex(String columnName) {
        List<String> headers = getTableColumnHeaders();
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).equalsIgnoreCase(columnName)) {
                return i + 1;
            }
        }
        throw new IllegalArgumentException(
                "Column '" + columnName + "' not found. Headers: " + headers);
    }

    private By sortHandle(String columnName) {
        return By.xpath("//app-survey-management-table//th[normalize-space()='"+columnName+"']//p-sorticon");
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

    public boolean isDeleteSurveyConfirmationDisplayed(String expectedMessage) {

        WebElement modal = WaitUtils.waitUntilVisible(By.cssSelector("app-confirmdialog"));

        String title = modal.findElement(By.cssSelector(" .modal-title")).getText().trim();

        String actualMessage = modal.findElement(By.cssSelector(" .modal-body p.set-white-space")).getText().trim();

        boolean cancelVisible = !modal.findElements(By.cssSelector(" [data-test='confirm-modal-cancel-button']")).isEmpty();

        boolean deleteVisible = !modal.findElements(By.cssSelector(" [data-test='confirm-modal-confirm-button']")).isEmpty();

        return title.equals("Delete Survey")
                && actualMessage.equals(expectedMessage)
                && cancelVisible
                && deleteVisible;
    }
}
