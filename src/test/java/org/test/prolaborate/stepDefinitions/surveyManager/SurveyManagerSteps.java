package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.FileUtil;
import prolaborate.utils.WaitUtils;

import java.io.IOException;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;

public class SurveyManagerSteps extends BaseSteps {

    // --- Existing (N001, N002) ---

    @Then("the {string} menu should be displayed in the header")
    public void theMenuShouldBeDisplayedInTheHeader(String menuName) {
        assertTrue(
                topNavigationBar().isTopMenuVisible(menuName),
                "'" + menuName + "' menu is not displayed in the header");
    }

    @Then("the Survey sidebar should list the following options:")
    public void theSurveySidebarShouldListTheFollowingOptions(DataTable table) {
        for (String option : table.asList()) {
            assertTrue(
                    surveyManagerPage().isSidebarItemVisible(option),
                    "'" + option + "' option is not displayed in the Survey sidebar");
        }
    }

    // --- Survey sidebar navigation & access (N003, N004, N006, N007) ---

    @When("User open {string} from the Survey sidebar")
    public void userOpenFromTheSurveySidebar(String option) {
        switch (option) {
            case "Manage Surveys":
                surveyManagerPage().navigateToManageSurveys();
                break;
            case "My Surveys":
                surveyManagerPage().navigateToMySurveys();
                break;
            case "Templates":
                surveyManagerPage().navigateToTemplates();
                break;
            default:
                throw new IllegalArgumentException("Unknown Survey sidebar option: " + option);
        }
    }

    @Then("the Survey sidebar should list only {string}")
    public void theSurveySidebarShouldListOnly(String option) {
        List<String> items = surveyManagerPage().getSidebarItemNames();
        assertTrue(items.contains(option), "'" + option + "' not shown in sidebar; found: " + items);
        assertEquals(items.size(), 1, "Sidebar should list only '" + option + "' but found: " + items);
    }

    @Then("Permission Denied page should be displayed")
    public void permissionDeniedPageShouldBeDisplayed() {
        assertTrue(surveyManagerPage().isPermissionDeniedDisplayed(),
                "Permission Denied page is not displayed");
    }

    @When("User open survey {string}")
    public void userOpenSurvey(String name) {
        manageSurveysPage().openSurvey(name);
    }

    // --- Manage Surveys table (N007, N008, N009, N010, N011) ---

    @Then("Manage Surveys table should contain columns:")
    public void manageSurveysTableShouldContainColumns(DataTable table) {
        List<String> actual = manageSurveysPage().getTableColumnHeaders();
        for (String col : table.asList()) {
            assertTrue(actual.contains(col), "Missing column '" + col + "'; found: " + actual);
        }
    }

    @Then("Survey template cards should be displayed")
    public void surveyTemplateCardsShouldBeDisplayed() {
        assertTrue(manageSurveysPage().areTemplateCardsDisplayed(),
                "Survey template cards are not displayed");
    }

    @When("User filter surveys by status {string}")
    public void userFilterSurveysByStatus(String status) {
        manageSurveysPage().filterByStatus(status);
    }

    @Then("Survey list should show only {string} surveys")
    public void surveyListShouldShowOnly(String status) {
        for (String s : manageSurveysPage().getListedSurveyStatuses()) {
            assertEquals(s, status,
                    "Found survey with status '" + s + "' while filtering by '" + status + "'");
        }
    }

    @Then("Survey {string} should not be listed in the Manage Surveys table")
    public void surveyShouldNotBeListed(String name) {
        assertFalse(manageSurveysPage().isSurveyListed(name),
                "Survey '" + name + "' is still listed");
    }

    @Then("Delete option should not be shown for survey {string}")
    public void deleteOptionShouldNotBeShownForSurvey(String name) {
        assertFalse(manageSurveysPage().isDeleteOptionVisibleForSurvey(name),
                "Delete option is shown for survey '" + name + "'");
    }

    @When("User copy survey {string}")
    public void userCopySurvey(String name) {
        manageSurveysPage().copySurvey(name);
    }

    @Then("Survey {string} status should be {string}")
    public void surveyStatusShouldBe(String name, String status) {
        assertEquals(manageSurveysPage().getSurveyStatus(name), status,
                "Survey '" + name + "' status mismatch");
    }

    // --- Create Survey validation & question authoring (N013, N016, N018-N022) ---

    @Then("Survey name error should be {string}")
    public void surveyNameErrorShouldBe(String expected) {
        String actual = WaitUtils.waitUntilVisible(By.xpath("//app-validation")).getText();
        assertEquals(actual, expected, "Survey name error mismatch");
    }

    @When("User add a {string} question {string}")
    public void userAddAQuestion(String type, String text) {
        createSurveyPage().addQuestion(type, text);
    }

    @When("User add a {string} question {string} with options:")
    public void userAddAQuestionWithOptions(String type, String text, DataTable options) {
        createSurveyPage().addChoiceQuestion(type, text, options.asList());
    }

    @Then("Survey should contain {int} questions")
    public void surveyShouldContainQuestions(int count) {
        assertEquals(createSurveyPage().getQuestionCount(), count, "Survey question count mismatch");
    }

    @Then("No-questions message should be displayed {string}")
    public void noQuestionsMessageShouldBeDisplayed(String expected) {
        assertTrue(createSurveyPage().isNoQuestionsMessageDisplayed(),
                "No-questions message is not displayed");
        assertEquals(createSurveyPage().getNoQuestionsMessage(), expected,
                "No-questions message mismatch");
    }

    @Then("Survey should be published successfully")
    public void surveyShouldBePublishedSuccessfully() {
        assertTrue(createSurveyPage().isPublishSuccessful(),
                "Survey was not published successfully");
    }

    @Then("Choice question validation message should be {string}")
    public void choiceQuestionValidationMessageShouldBe(String expected) {
        assertEquals(createSurveyPage().getChoiceValidationMessage(), expected,
                "Choice validation message mismatch");
    }

    @When("User drag survey question {string} above {string}")
    public void userDragSurveyQuestionAbove(String source, String target) {
        createSurveyPage().dragQuestionAbove(source, target);
    }

    @Then("Survey question order should be {string}")
    public void surveyQuestionOrderShouldBe(String expectedOrder) {
        String actual = String.join(", ", createSurveyPage().getQuestionOrder());
        assertEquals(actual, expectedOrder, "Survey question order mismatch");
    }

    @Then("Add question control should be disabled")
    public void addQuestionControlShouldBeDisabled() {
        assertFalse(createSurveyPage().isAddQuestionEnabled(),
                "Add question control is enabled for an Active survey");
    }

    // --- Template & participants / co-authors (N023-N027) ---

    @Then("Survey questions should be editable")
    public void surveyQuestionsShouldBeEditable() {
        assertTrue(createSurveyPage().isQuestionEditable(1), "Survey questions are not editable");
    }

    @When("User add participant {string}")
    public void userAddParticipant(String name) {
        createSurveyPage().searchInviteUser(name);
        createSurveyPage().clickAddForUser(name);
    }

    @When("User add participant group {string}")
    public void userAddParticipantGroup(String group) {
        createSurveyPage().addParticipantGroup(group);
    }

    @Then("Participant list should contain {string}")
    public void participantListShouldContain(String name) {
        assertTrue(createSurveyPage().getParticipantNames().contains(name),
                "Participant list does not contain '" + name + "'");
    }

    @Then("AD group {string} should not be directly selectable as participant")
    public void adGroupShouldNotBeDirectlySelectable(String group) {
        assertFalse(createSurveyPage().isAdGroupDirectlySelectable(group),
                "AD group '" + group + "' is directly selectable as participant");
    }

    @When("User search invite user {string}")
    public void userSearchInviteUser(String name) {
        createSurveyPage().searchInviteUser(name);
    }

    @Then("User {string} should not be available as a participant")
    public void userShouldNotBeAvailableAsParticipant(String name) {
        assertFalse(createSurveyPage().isUserAvailableToInvite(name),
                "User '" + name + "' is available as a participant");
    }

    @Then("Co-author and participant conflict error should be displayed {string}")
    public void coAuthorAndParticipantConflictError(String expected) {
        assertEquals(createSurveyPage().getCoAuthorParticipantConflictError(), expected,
                "Co-author/participant conflict error mismatch");
    }

    // --- Publish / status / close / revert lifecycle (N029, N030, N034, N035) ---

    @When("User set survey start date {string}")
    public void userSetSurveyStartDate(String date) {
        createSurveyPage().selectStartDate(date);
    }

    @Then("Revert to Draft option should not be available")
    public void revertToDraftOptionShouldNotBeAvailable() {
        assertFalse(surveyDetailPage().isRevertToDraftAvailable(),
                "Revert to Draft option is available");
    }

    @Then("Non-completed participants should be set to Closed")
    public void nonCompletedParticipantsShouldBeSetToClosed() {
        for (String status : surveyDetailPage().getParticipantStatuses()) {
            assertTrue(status.equals("Closed") || status.equals("Completed"),
                    "Participant status '" + status + "' is neither Closed nor Completed");
        }
    }

    @Then("Close option should not be available")
    public void closeOptionShouldNotBeAvailable() {
        assertFalse(surveyDetailPage().isCloseOptionAvailable(), "Close option is available");
    }

    // --- Survey Detail page: tabs, overview, responses, export (N038-N043) ---

    @Then("Survey Detail should show {string} and {string} tabs")
    public void surveyDetailShouldShowTabs(String tab1, String tab2) {
        assertTrue(surveyDetailPage().isTabDisplayed(tab1), "'" + tab1 + "' tab is not shown");
        assertTrue(surveyDetailPage().isTabDisplayed(tab2), "'" + tab2 + "' tab is not shown");
    }

    @Then("Overview should show info cards:")
    public void overviewShouldShowInfoCards(DataTable table) {
        List<String> actual = surveyDetailPage().getOverviewCardTitles();
        for (String card : table.asList()) {
            assertTrue(actual.contains(card), "Missing overview card '" + card + "'; found: " + actual);
        }
    }

    @Then("Due Date card should show a days-left sub-label")
    public void dueDateCardShouldShowDaysLeftSubLabel() {
        assertTrue(surveyDetailPage().hasDueDateDaysLeftSubLabel(),
                "Due Date card has no days-left sub-label");
    }

    @Then("Response recommendation for {string} should be {string}")
    public void responseRecommendationForShouldBe(String question, String expected) {
        assertEquals(surveyDetailPage().getRecommendation(question), expected,
                "Recommendation mismatch for '" + question + "'");
    }

    @Then("Responses tab should not be available")
    public void responsesTabShouldNotBeAvailable() {
        assertFalse(surveyDetailPage().isResponsesTabAvailable(), "Responses tab is available");
    }

    @Then("Export option should not be available")
    public void exportOptionShouldNotBeAvailable() {
        assertFalse(surveyDetailPage().isExportAvailable(), "Export option is available");
    }

    @Then("Downloaded survey file {string} should have sheet {string} with columns:")
    public void downloadedSurveyFileShouldHaveSheetWithColumns(String fileName, String sheet, DataTable columns)
            throws IOException {
        assertTrue(FileUtil.isFileDownloaded(fileName, 30), "File '" + fileName + "' was not downloaded");
        assertTrue(FileUtil.xlsxHasSheet(fileName, sheet),
                "Sheet '" + sheet + "' not found in " + fileName);
        assertTrue(FileUtil.xlsxContainsColumns(fileName, columns.asList()),
                "Not all expected columns are present in " + fileName);
    }
}
