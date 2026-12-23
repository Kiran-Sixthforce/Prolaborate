package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

/**
 * Survey Detail Overview participant table and the Responses tab — EA "Current Value" reads,
 * Apply-to-Model availability, individual participant responses and the Export tooltip
 * (TC-SURV-N123, N133, N144, N169-N172, N176, N198, N265-N268, N274, N276, N277, N309, N342).

 * Kept separate from {@link SurveyManagerSteps} so the shipped survey glue is left untouched;
 * Cucumber scans the whole {@code stepDefinitions} package, so no runner change is needed.

 * Reuse-first: opening the survey uses {@code User open {string} from the "Manage Surveys" table},
 * switching tabs uses {@code User select {string} tab}, Export uses
 * {@code User click "{button}" (button|icon)}, the download assertions stay on
 * {@code Downloaded survey file {string} should have sheet {string} with columns:}, applying a
 * recommended value stays on {@code User applies recommended value to model for source {string}
 * attribute {string}}, the resulting toast uses {@code PB Alert message {string} should be
 * displayed}, and the info-card and days-left assertions stay on the shipped
 * {@code Overview should show info cards:} / {@code Due Date card should show a days-left
 * sub-label}. Only the reads with no reusable equivalent are defined here, each delegating to
 * {@code SurveyDetailPage} or {@code SurveyResponsesPage}.
 */
public class SurveyResponsesSteps extends BaseSteps {

    // --- Overview participant table (N133, N170, N176, N198) ---

    @Then("Overview participant table should contain columns:")
    public void overviewParticipantTableShouldContainColumns(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> expected = table.asList();
        List<String> actual = surveyDetailPage().getParticipantColumnHeaders();

        for (String column : expected) {
            assertTrue(actual.contains(column),
                    "Overview participant column '" + column + "' is missing. Found: " + actual);
        }
    }

    @Then("Overview participant column {string} should be sortable both directions")
    public void overviewParticipantColumnShouldBeSortableBothDirections(String column) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(surveyDetailPage().isParticipantColumnSortable(column),
                "Participant column '" + column + "' offers no sort control");

        surveyDetailPage().sortParticipantsBy(column);
        List<String> ascending = surveyDetailPage().getParticipantColumnValues(column);
        assertTrue(isSorted(ascending, true),
                "Participant column '" + column + "' is not ascending. Values: " + ascending);

        surveyDetailPage().sortParticipantsBy(column);
        List<String> descending = surveyDetailPage().getParticipantColumnValues(column);
        assertTrue(isSorted(descending, false),
                "Participant column '" + column + "' is not descending. Values: " + descending);
    }

    @Then("Overview participant column {string} should not offer sort control")
    public void overviewParticipantColumnShouldNotOfferSortControl(String column) {
        assertFalse(surveyDetailPage().isParticipantColumnSortable(column),
                "Participant column '" + column + "' should not be sortable");
    }

    @Then("Overview participant {string} should have status {string}")
    public void overviewParticipantShouldHaveStatus(String participant, String status) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> names = surveyDetailPage().getParticipantColumnValues("Participant Name");
        List<String> statuses = surveyDetailPage().getParticipantColumnValues("Status");

        int index = names.indexOf(participant);
        assertTrue(index >= 0,
                "Participant '" + participant + "' is not listed. Listed: " + names);
        assertEquals(statuses.get(index).trim(), status,
                "Participant '" + participant + "' status mismatch");
    }

    @Then("Overview cards should show zero counts")
    public void overviewCardsShouldShowZeroCounts() {
        Map<String, String> cards = surveyDetailPage().getOverviewCardValues();
        for (Map.Entry<String, String> card : cards.entrySet()) {
            if ("DUE DATE".equalsIgnoreCase(card.getKey())) {
                continue;
            }
            String value = card.getValue();
            assertTrue("0".equals(value) || "--".equals(value) || value.isEmpty(),
                    "Card '" + card.getKey() + "' should read zero or '--' but read '" + value + "'");
        }
    }

    // --- Responses tab: EA Current Value and Apply to Model (N144, N265-N268, N274-N277, N309) ---

    @Then("Current Value for source {string} attribute {string} should be {string}")
    public void currentValueForSourceAttributeShouldBe(String source, String attribute, String expected) {
        waitForAppReady();
        waitForCommonLoader();

        String actual = surveyResponsesPage().getCurrentValue(source, attribute);
        assertEquals(actual, expected);
    }

    @Then("Responses tab should not show a Current Value {string} for question {string}")
    public void responsesTabShouldNotShowCurrentValueFor(String expected, String question) {
        waitForAppReady();
        waitForCommonLoader();
        String actual = surveyResponsesPage().getCurrentValue(question);
        assertEquals(actual,expected);
    }

    @Then("Attribute modal should render without error")
    public void attributeModalShouldRenderWithoutError() {
        assertTrue(createSurveyPage().isAttributeModalHealthy(),
                "One failing FQName fetch must not abort the attribute modal");
    }

    // --- Responses tab: export affordance (N342) ---

    @Then("Export button tooltip should contain {string}")
    public void exportButtonTooltipShouldContain(String expected) {
        String actual = surveyResponsesPage().getExportTooltip();
        assertTrue(actual.contains(expected),
                "Export tooltip was '" + actual + "' and does not contain '" + expected + "'");
    }

    @Then("Export button should be keyboard focusable")
    public void exportButtonShouldBeKeyboardFocusable() {
        assertTrue(surveyResponsesPage().isExportKeyboardFocusable(),
                "The Export button should be reachable by keyboard focus");
    }

    // --- Private helper ---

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

    @Then("All survey questions should show no responses yet")
    public void allSurveyQuestionsShouldShowNoResponsesYet() {
        waitForAppReady();
        waitForCommonLoader();
        String actualResponse = surveyResponsesPage().verifyNoResponsesYetForAllQuestions();
        assertTrue(actualResponse.contains("No responses yet"), "Expected 'No responses yet' but found: " + actualResponse);
    }

    @Then("deleted user response should be shown as archived user with answer {string}")
    public void deletedUserResponseShouldBeShownAsArchivedUser(String expectedAnswer) {
        waitForAppReady();
        waitForCommonLoader();
        surveyResponsesPage().verifyDeletedUserIsShownAsArchivedUser(expectedAnswer);
    }
}
