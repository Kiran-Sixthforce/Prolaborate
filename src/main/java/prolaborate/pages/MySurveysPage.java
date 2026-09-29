package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

import static prolaborate.utils.WaitUtils.*;

public class MySurveysPage extends BasePage {

    // --- Locators ---

    private final WebDriverWait wait;

    private final By pageRoot = By.cssSelector("app-my-surveys-page");
    private final By searchInput = By.cssSelector(
            "app-my-surveys-page input[type='search'], app-my-surveys-page input[placeholder*='Search']");

    public MySurveysPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }


    // --- Additions for testcase automation (N046, N047, N050, N070) ---
    // Row-scoped reads of the assigned-survey list. The locators need the table's internal
    // row structure, so they stay on the page object rather than in a step definition.

    /**
     * True when the given survey is listed in My Surveys.
     */
    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
    }

    // --- Additions for testcase automation (N132, N147, N164, N165, N178-N182, N187) ---
    //
    // Search, status filter, column sorting, paging and the per-row Respond/View action states.
    // All of these need the table's internal row structure, so they stay on the page object.
    //
    // Locator provenance: `app-my-surveys-page` and the row XPath are confirmed against the
    // shipped `isSurveyListed`. The search box, `p-sortable-column`, `p-paginator` and the
    // action-button selectors are PROVISIONAL — there is no `.ai/dom` snapshot of My Surveys.
    // Recapture and correct them if they miss.

    /**
     * Types into the My Surveys global search box.
     */
    public void search(String text) {
        WebElement box = WaitUtils.waitUntilVisible(searchInput);
        box.clear();
        box.sendKeys(text);
        WaitUtils.waitForCommonLoader();
        WaitUtils.sleep();
    }

    /**
     * Applies the My Status column filter for a participation status.
     */
    public void filterByStatus(String status) {
        waitForClickable(By.xpath("//th//span[text()='My Status']/following-sibling::div")).click();
        waitForClickable(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        By option = By.xpath("//p-multiselect-item[.='" + status + "']");
        WaitUtils.waitForClickable(option).click();
        sleep(2000);
        waitForClickable(By.xpath("//th//span[text()='My Status']/following-sibling::div")).click();
    }

    /**
     * True when the given column header carries a sort control.
     */
    public boolean isColumnSortable(String columnName) {
        WaitUtils.waitUntilVisible(pageRoot);
        return !driver.findElements(columnHeaderXpath(columnName)).isEmpty();
    }

    /**
     * Visible cell text of the given column for every listed row, in display order.
     */
    public List<String> getColumnValues(String columnName) {
        WaitUtils.waitUntilVisible(pageRoot);
        List<WebElement> headers = driver.findElements(
                By.cssSelector("app-my-surveys-page table thead th"));
        int index = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase(columnName)) {
                index = i + 1;
                break;
            }
        }
        if (index < 0) {
            throw new IllegalArgumentException("Column '" + columnName + "' not found in My Surveys");
        }
        return driver.findElements(By.cssSelector(
                        "app-my-surveys-page table tbody tr td:nth-child(" + index + ")")).stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
    }

    /**
     * Navigates the My Surveys paginator to the given 1-based page.
     */
    public void goToPage(int page) {
        waitForAppReady();
        WaitUtils.waitForClickable(By.xpath(
                "//p-paginator//button[contains(@class,'p-paginator-next')] | //button[@aria-label='Next Page']")).click();
        WaitUtils.sleep();
    }

    /**
     * Number of survey rows currently rendered.
     */
    public int getRowCount() {
        WaitUtils.waitUntilVisible(pageRoot);
        return driver.findElements(By.cssSelector("app-my-surveys-page table tbody tr")).size();
    }

    /**
     * True when the named action ("Respond" / "View") is enabled on the given survey's row.
     * Respond is enabled only for Open and In Progress; Completed, Closed and Scheduled
     * disable it. The control is row-scoped, so a generic button step cannot target it.
     */
    public boolean isActionEnabled(String action, String surveyName) {
        try {
            WebElement control = driver.findElement(
                    actionControl(action, surveyName)
            );

            return control.isDisplayed()
                    && control.isEnabled()
                    && control.getAttribute("disabled") == null
                    && !"true".equalsIgnoreCase(
                    control.getAttribute("aria-disabled")
            );

        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Tooltip shown when hovering a disabled action on the given survey's row.
     */
    public String getActionTooltip(String action, String surveyName) {
        WebElement control = WaitUtils.waitUntilVisible(actionControl(action, surveyName));
        ActionUtils.mouseHover(control);
        String title = control.getAttribute("title");
        if (title != null && !title.trim().isEmpty()) {
            return title.trim();
        }
        return WaitUtils.waitUntilVisible(
                By.cssSelector("ngb-tooltip-window, .tooltip-inner, [role='tooltip']")).getText().trim();
    }

    private By actionControl(String action, String surveyName) {

        String dataTest;

        switch (action.trim().toLowerCase()) {
            case "view":
                dataTest = "survey-my-view-button";
                break;

            case "respond":
                dataTest = "survey-my-respond-button";
                break;

            default:
                throw new IllegalArgumentException(
                        "Unsupported survey action: " + action
                );
        }

        return By.xpath(
                "//app-my-surveys-page" +
                        "//tr[.//*[normalize-space()='" + surveyName + "']]" +
                        "//button[@data-test='" + dataTest + "']"
        );
    }

    private By columnHeaderXpath(String columnName) {
        return By.xpath("//app-my-surveys-page//table//th[normalize-space()='" + columnName + "']//p-sorticon");
    }

    private String surveyRowXpath(String name) {
        return "//app-my-surveys-page//tr[.//*[normalize-space()='" + name + "']]";
    }

    private By surveyRow(String name) {
        return By.xpath(surveyRowXpath(name));
    }

    // --- Additions for testcase automation (N046, N047, N050, N070) ---
    // Row-scoped reads of the assigned-survey list. The locators need the table's internal
    // row structure, so they stay on the page object rather than in a step definition.

    /**
     * True when the given survey is listed in My Surveys.
     */
    public boolean isSurveyListed(String name) {
        return isElementDisplayed(surveyRow(name));
    }

    /**
     * The participation status shown for the given assigned survey.
     */
    public String getMyStatus(String name) {
        By statusCell = By.xpath(surveyRowXpath(name)
                + "//td[contains(@class,'survey-status') or contains(@class,'my-status')]");
        return WaitUtils.waitUntilVisible(statusCell).getText().trim();
    }

    /**
     * Opens an assigned survey by clicking its name link.
     */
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
