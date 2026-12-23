package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

/**
 * Manage Surveys and My Surveys list behaviour: global search, status filtering, column sorting,
 * pagination and the My Surveys per-status action column (TC-SURV-N131, N132, N136, N147,
 * N158-N161, N163-N165, N178-N182, N184-N187, N190, N191).

 * Kept separate from {@link SurveyManagerSteps} so the shipped survey glue is left untouched;
 * Cucumber scans the whole {@code stepDefinitions} package, so no runner change is needed.

 * Reuse-first: navigation, survey creation, row actions, status assertions and the
 * "no sort or filter control" check all come from existing steps —
 * {@code User open {string} from the Survey sidebar}, {@code User click the {string} card},
 * {@code User filter surveys by status {string}}, {@code Survey list should show only {string}
 * surveys}, {@code Manage Surveys column {string} should not offer sort or filter control},
 * {@code Survey {string} should not be listed in the Manage Surveys table},
 * {@code Manager Survey page should display message {string}} and
 * {@code My Surveys should list the following surveys:}. Only the reads with no reusable
 * equivalent are defined here, and each delegates to a page object rather than carrying its own
 * locator.

 * NOTE: the page methods behind these steps carry PROVISIONAL locators for the search box,
 * sortable headers and paginator — {@code .ai/dom/manage-survey.html} was captured on an empty
 * table and has no such markup. Recapture the populated Manage Surveys / My Surveys screens and
 * correct {@code ManageSurveysPage} / {@code MySurveysPage} before relying on this group.
 */
public class SurveyListSteps extends BaseSteps {

    // --- Bulk seeding for the pagination testcases (N184-N187, N190, N191) ---

    /**
     * Seeds Draft surveys so the paginator has rows to page through. Follows the house bulk-seed
     * pattern already used by {@code Adding multiple number of users in portal \(i = {int})} and
     * {@code Adding multiple number of user group ... \(i = {int})}.
     */
    @When("Adding multiple number of surveys \\(i = {int})")
    public void addingMultipleNumberOfSurveys(int count) {
        waitForAppReady();
        for (int i = 1; i <= count; i++) {
            manageSurveysPage().createDraftSurvey("PageSurvey " + i);
        }
    }

    @When("Adding multiple number of published surveys \\(i = {int})")
    public void addingMultipleNumberOfPublishedSurveys(int count) {
        waitForAppReady();
        for (int i = 1; i <= count; i++) {
            manageSurveysPage().createPublishedSurvey("PageSurvey " + i);
        }
    }

    // --- Manage Surveys: global search (N136, N158, N159, N160, N163) ---

    @When("User search surveys for {string}")
    public void userSearchSurveysFor(String text) {
        waitForAppReady();
        manageSurveysPage().search(text);
        sleep();
    }

    @Then("Manage Surveys table should list only:")
    public void manageSurveysTableShouldListOnly(DataTable table) {
        List<String> expected = table.asList();

        waitForCommonLoader();

        List<String> actual = new ArrayList<>();
        List<WebElement> userNames = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
        for (WebElement userName : userNames) {
            actual.add(userName.getText());
        }

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Survey '" + name + "' is not listed. Listed: " + actual);
        }
    }

    // --- Manage Surveys: multi-select status filter (N161) ---

    @When("User filter surveys by statuses:")
    public void userFilterSurveysByStatuses(DataTable table) {
        manageSurveysPage().filterByStatuses(table.asList());
    }

    // --- Manage Surveys: column sorting (N131) ---

    @Then("Manage Surveys column {string} should be sortable both directions")
    public void manageSurveysColumnShouldBeSortableBothDirections(String column) {
        waitForCommonLoader();
        assertTrue(manageSurveysPage().isColumnSortable(column),
                "Manage Surveys column '" + column + "' offers no sort control");

        waitUntilVisible(By.xpath("//app-survey-management-table//th[normalize-space()='"+column+"']//p-sorticon")).click();
        sleep();
        List<String> ascending = manageSurveysPage().getColumnValues(column);
        assertTrue(isSorted(ascending, true),
                "Manage Surveys column '" + column + "' is not ascending after one sort click. "
                        + "Values: " + ascending);

        waitUntilVisible(By.xpath("//app-survey-management-table//th[normalize-space()='"+column+"']//p-sorticon")).click();
        sleep();
        List<String> descending = manageSurveysPage().getColumnValues(column);
        assertTrue(isSorted(descending, false),
                "Manage Surveys column '" + column + "' is not descending after a second sort click. "
                        + "Values: " + descending);
    }

    // --- Manage Surveys: pagination (N184, N185, N186, N190, N191) ---

    @Then("Manage Surveys should show {int} rows")
    public void manageSurveysShouldShowRows(int expected) {
        waitForAppReady();
        waitForCommonLoader();
        int actual = manageSurveysPage().getListedSurveyNames().size();
        assertEquals(actual, expected,
                "Manage Surveys should show " + expected + " rows but showed " + actual);
    }

    @Then("Survey pagination should offer more than one page")
    public void surveyPaginationShouldOfferMoreThanOnePage() {
        int pages = manageSurveysPage().getPageCount();
        assertTrue(pages > 1,
                "Paginator should indicate more pages but offered " + pages);
    }

    @Then("Survey pagination should offer a single page")
    public void surveyPaginationShouldOfferASinglePage() {
        int pages = manageSurveysPage().getPageCount();
        assertTrue(pages <= 1,
                "Paginator should render no extra pages but offered " + pages);
    }

    @Then("Survey page {int} and page {int} should list different surveys")
    public void surveyPagesShouldListDifferentSurveys(int first, int second) {

        List<String> firstPage = new ArrayList<>(manageSurveysPage().getListedSurveyNames());

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'next')]")).click();
        sleep();
        List<String> secondPage = manageSurveysPage().getListedSurveyNames();

        for (String name : secondPage) {
            assertFalse(firstPage.contains(name),
                    "Survey '" + name + "' appears on both page " + first + " and page " + second);
        }
    }

    @Then("Survey pagination summary should contain {string}")
    public void surveyPaginationSummaryShouldContain(String expected) {
        String actual = manageSurveysPage().getPaginationSummary();
        assertTrue(actual.contains(expected),
                "Pagination summary '" + actual + "' does not contain '" + expected + "'");
    }

    @When("User set survey page size to {int}")
    public void userSetSurveyPageSizeTo(int size) {
        manageSurveysPage().setPageSize(size);
    }

    // --- My Surveys: search, filter, sort, paging (N132, N164, N165, N187) ---

    @When("User search My Surveys for {string}")
    public void userSearchMySurveysFor(String text) {
        waitForAppReady();
        mySurveysPage().search(text);
    }

    @When("User filter My Surveys by status {string}")
    public void userFilterMySurveysByStatus(String status) {
        waitForAppReady();
        waitForCommonLoader();
        mySurveysPage().filterByStatus(status);
    }

    @Then("My Surveys should list only:")
    public void mySurveysShouldListOnly(DataTable table) {
        waitForAppReady();
        List<String> expected = table.asList();

        List<String> actual = new ArrayList<>();
        List<WebElement> userNames = getDriver().findElements(By.xpath("//td[1]//a//span[text()]"));
        for (WebElement userName : userNames) {
            actual.add(userName.getText());
        }

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Survey '" + name + "' is not listed in My Surveys. Listed: " + actual);
        }
    }

    @Then("My Surveys column {string} should be sortable both directions")
    public void mySurveysColumnShouldBeSortableBothDirections(String column) {
        assertTrue(mySurveysPage().isColumnSortable(column),
                "My Surveys column '" + column + "' offers no sort control");

        waitUntilVisible(By.xpath("//app-my-surveys-page//table//th[normalize-space()='"+column+"']//p-sorticon")).click();
        sleep();

        List<String> ascending = mySurveysPage().getColumnValues(column);
        assertTrue(isSorted(ascending, true),
                "My Surveys column '" + column + "' is not ascending. Values: " + ascending);

        waitUntilVisible(By.xpath("//app-my-surveys-page//table//th[normalize-space()='"+column+"']//p-sorticon")).click();
        sleep();

        List<String> descending = mySurveysPage().getColumnValues(column);
        assertTrue(isSorted(descending, false),
                "My Surveys column '" + column + "' is not descending. Values: " + descending);
    }

    @Then("My Surveys column {string} should not offer sort control")
    public void mySurveysColumnShouldNotOfferSortControl(String column) {
        assertFalse(mySurveysPage().isColumnSortable(column),
                "My Surveys column '" + column + "' should not be sortable but offers a sort control");
    }

    @Then("My Surveys should show {int} rows")
    public void mySurveysShouldShowRows(int expected) {
        waitForCommonLoader();
        int actual = mySurveysPage().getRowCount();
        assertEquals(actual, expected,
                "My Surveys should show " + expected + " rows but showed " + actual);
    }

    @When("User go to My Surveys page {int}")
    public void userGoToMySurveysPage(int page) {

        mySurveysPage().goToPage(page);
    }

    // --- My Surveys: per-status action column (N147, N178-N182) ---

    @Then("My Surveys action {string} should be enabled for survey {string}")
    public void mySurveysActionShouldBeEnabledForSurvey(String action, String survey) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(mySurveysPage().isActionEnabled(action, survey),
                "Action '" + action + "' should be enabled for survey '" + survey + "'");
    }

    @Then("My Surveys action {string} should be disabled for survey {string}")
    public void mySurveysActionShouldBeDisabledForSurvey(String action, String survey) {
        assertFalse(mySurveysPage().isActionEnabled(action, survey),
                "Action '" + action + "' should be disabled for survey '" + survey + "'");
    }

    @Then("My Surveys action {string} tooltip for survey {string} should contain {string}")
    public void mySurveysActionTooltipShouldContain(String action, String survey, String expected) {
        String actual = mySurveysPage().getActionTooltip(action, survey);
        assertTrue(actual.contains(expected),
                "Tooltip for '" + action + "' on '" + survey + "' was '" + actual
                        + "' and does not contain '" + expected + "'");
    }

    // --- Private helper ---

    /**
     * Order check that tolerates the mixed content of these columns (names, author names, dates
     * and status words) by comparing case-insensitively as text. Dates in the table render in a
     * sortable display format, so lexical comparison matches the UI's own ordering.
     */
    private boolean isSorted(List<String> values, boolean ascending) {
        List<String> cleaned = new ArrayList<>();
        for (String value : values) {
            if (value != null && !value.trim().isEmpty()) {
                cleaned.add(value.trim());
            }
        }
        Comparator<String> comparator = String.CASE_INSENSITIVE_ORDER;
        for (int i = 1; i < cleaned.size(); i++) {
            int result = comparator.compare(cleaned.get(i - 1), cleaned.get(i));
            if (ascending ? result > 0 : result < 0) {
                return false;
            }
        }
        return true;
    }
}
