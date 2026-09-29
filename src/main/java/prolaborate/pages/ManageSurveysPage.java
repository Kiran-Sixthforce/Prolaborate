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
    private final By pageRoot = By.cssSelector("app-manage-surveys-page");
    private final By pageTitle = By.xpath("//app-title//span[@role='heading' and normalize-space()='Manage Surveys']");
    private final By templateCardsRoot = By.cssSelector("app-survey-template-cards");
    private final By createSurveyCard = By.cssSelector("[data-test='survey-manage-create-card']");
    private final By mgmtTable = By.cssSelector("app-survey-management-table");
    private final By noSurveysTitle = By.xpath("//app-survey-management-table//div[contains(@class,'no-data-title') and normalize-space()='No surveys found']");
    private final By noSurveysHint = By.cssSelector("app-survey-management-table .no-data-hint");

    // --- Additions for testcase automation (N006-N011) ---
    private final By tableHeaders = By.cssSelector("app-survey-management-table table thead th");
    private final By statusFilter = By.cssSelector("[data-test='survey-status-filter']");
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
    public void clickTemplateCard(String name) {
        By templateCard = By.cssSelector(
                "div.survey-card[aria-label^='" + name + "']");
        WaitUtils.waitForClickable(templateCard).click();
    }

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    public boolean isTitleDisplayed() {
        return isElementDisplayed(pageTitle);
    }

    public boolean areTemplateCardsDisplayed() {
        return isElementDisplayed(templateCardsRoot);
    }

    public boolean isCreateSurveyCardDisplayed() {
        return isElementDisplayed(createSurveyCard);
    }

    public boolean isManagementTableDisplayed() {
        return isElementDisplayed(mgmtTable);
    }

    public boolean isNoSurveysMessageDisplayed() {
        return isElementDisplayed(noSurveysTitle);
    }

    public String getNoSurveysHint() {
        return WaitUtils.waitUntilVisible(noSurveysHint).getText().trim();
    }

    // --- Additions: survey-row actions & table reads.
    //     Row selection (checkbox), Delete/Save buttons and confirm dialogs are driven from
    //     features via the existing generic steps; only the reads/actions with no reusable
    //     equivalent live here. ---

    /**
     * Column header labels of the survey management table, in order.
     */
    public List<String> getTableColumnHeaders() {
        WaitUtils.waitUntilVisible(mgmtTable);
        return driver.findElements(tableHeaders).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /**
     * Applies the Status column filter for the given status value.
     */
    public void filterByStatus(String status) {
        waitForClickable(By.xpath("//th//span[text()='Status']/following-sibling::div")).click();
        waitForClickable(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        By option = By.xpath("//p-multiselect-item[.='" + status + "']");
        WaitUtils.waitForClickable(option).click();
        sleep();
    }

    /**
     * Status text of every survey row currently listed.
     */
    public List<String> getListedSurveyStatuses() {
        return driver.findElements(rowStatusCells).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
    }

    public String getSurveyStatus(String name) {
        By statusCell = By.xpath(surveyRowXpath(name) + "//td[contains(@class,'survey-status')]");
        return WaitUtils.waitUntilVisible(statusCell).getText().trim();
    }

    /**
     * True when the per-row Delete action is available for the given survey.
     */
    public boolean isDeleteOptionVisibleForSurvey(String name) {
        By deleteOpt = By.xpath(surveyRowXpath(name)
                + "//button[@data-test='survey-row-delete' or normalize-space()='Delete']");
        try {
            return WaitUtils.waitUntilVisible(deleteOpt).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Opens a survey (edit/detail) by clicking its name link in the table.
     */
    public void openSurvey(String name) {
        WaitUtils.waitForClickable(surveyLink(name)).click();
        WaitUtils.waitForAppReady();
    }

    /**
     * Copies a survey via its row More menu -> Copy.
     */
    public void copySurvey(String name) {
        By more = By.xpath(surveyRowXpath(name)
                + "//button[@data-test='survey-row-more' or contains(@aria-label,'More')]");
        WaitUtils.waitForClickable(more).click();
        By copy = By.xpath("//*[self::button or self::a or self::span][normalize-space()='Copy']");
        WaitUtils.waitForClickable(copy).click();
        WaitUtils.waitForAppReady();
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

    private By surveyLink(String name) {
        return By.xpath(surveyRowXpath(name) + "//a[normalize-space()='" + name + "']");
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
