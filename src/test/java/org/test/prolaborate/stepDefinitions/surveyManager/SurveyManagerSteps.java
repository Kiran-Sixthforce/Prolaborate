package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.FileUtil;
import prolaborate.utils.WaitUtils;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.time.temporal.ChronoUnit;
import java.util.*;

import static org.test.prolaborate.stepDefinitions.common.CommonUiSteps.resolveDate;
import static org.test.prolaborate.stepDefinitions.common.CommonUiSteps.selectedToDate;
import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.TableUtil.getTableColumnValue;
import static prolaborate.utils.WaitUtils.*;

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
        sleep();
        switch (option) {
            case "Manage Surveys":
                WaitUtils.waitForClickable(By.cssSelector("a[data-test='survey-sidebar-manage-link']")).click();
                break;
            case "My Surveys":
                WaitUtils.waitForClickable(By.cssSelector("a[data-test='survey-sidebar-my-surveys-link']")).click();
                break;
            case "Templates":
                WaitUtils.waitForClickable(By.cssSelector("a[data-test='survey-sidebar-templates-link']")).click();
                break;
            default:
                throw new IllegalArgumentException("Unknown Survey sidebar option: " + option);
        }
    }

    @Then("Permission Denied page should be displayed")
    public void permissionDeniedPageShouldBeDisplayed() {
        assertTrue(surveyManagerPage().isPermissionDeniedDisplayed(),
                "Permission Denied page is not displayed");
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

    // --- Create Survey validation & question authoring (N013, N016, N018-N022) ---

    @Then("Survey name error should be {string}")
    public void surveyNameErrorShouldBe(String expected) {
        sleep();
        String actual = WaitUtils.waitUntilVisible(By.xpath("//*[@controlname='surveyName']//following-sibling::div[contains(@class,'form-error-msg')]")).getText();
        assertEquals(actual, expected, "Survey name error mismatch");
    }

    @When("User add a Q{int} {string} question {string}")
    public void userAddAQuestion(int questionNum, String type, String text) {
        createSurveyPage().addQuestion(questionNum, type, text);
    }

    @When("User update a Q{int} question {string}")
    public void userUpdateAQuestion(int questionNum, String text) {
        createSurveyPage().updateQuestion(questionNum, text);
    }

    @When("User add a Q{int} {string} question {string} with options:")
    public void userAddAQuestionWithOptions(int questionNum, String type, String text, DataTable options) {
        createSurveyPage().addChoiceQuestion(questionNum, type, text, options.asList());
    }

    @Then("Survey should contain {int} questions")
    public void surveyShouldContainQuestions(int count) {
        assertEquals(createSurveyPage().getQuestionCount(), count, "Survey question count mismatch");
    }

    @When("User drag survey question {string} above {string}")
    public void userDragSurveyQuestionAbove(String source, String target) {
        createSurveyPage().dragQuestionAbove(source, target);
    }

    @Then("survey questions should be displayed in the following order")
    public void surveyQuestionsShouldBeDisplayedInTheFollowingOrder(DataTable dataTable) {

        List<String> expectedOrder = dataTable.asList();
        List<String> actualOrder = createSurveyPage().getQuestionOrder();
        System.out.println(actualOrder);
        System.out.println(expectedOrder);

        assertEquals(actualOrder, expectedOrder,
                "Survey question order mismatch");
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

    // --- Survey Detail page: tabs, overview, responses, export (N038-N043) ---

    @Then("Survey Detail should show {string} and {string} tabs")
    public void surveyDetailShouldShowTabs(String tab1, String tab2) {
        assertTrue(surveyDetailPage().isTabDisplayed(tab1), "'" + tab1 + "' tab is not shown");
        assertTrue(surveyDetailPage().isTabDisplayed(tab2), "'" + tab2 + "' tab is not shown");
    }

    @Then("Overview should show info cards:")
    public void overviewShouldShowInfoCards(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> actual = surveyDetailPage().getOverviewCardTitles();
        for (String card : table.asList()) {
            assertTrue(actual.contains(card), "Missing overview card '" + card + "'; found: " + actual);
        }
    }

    @Then("Due Date card should show a days-left sub-label {string}")
    public void dueDateCardShouldShowDaysLeftSubLabel(String date) {
        waitForAppReady();
        waitForCommonLoader();

        String text = getDriver().findElement(By.cssSelector("app-survey-detail-overview .stat-card .stat-value > span")).getText(); // e.g. "(5 Days left)"

        int actualDays = Integer.parseInt(text.replaceAll("\\D+", ""));

        LocalDate expectedDate = resolveDate(date);

        long expectedDays = ChronoUnit.DAYS.between(LocalDate.now(), expectedDate);

        assertEquals(actualDays, expectedDays, "Incorrect days left displayed.");
    }

    @Then("Downloaded survey file {string} should have sheet {string} with columns:")
    public void downloadedSurveyFileShouldHaveSheetWithColumns(String fileName, String sheet, DataTable columns) throws IOException {
        assertTrue(FileUtil.isFileDownloaded(fileName, 30), "File '" + fileName + "' was not downloaded");
        assertTrue(FileUtil.xlsxHasSheet(fileName, sheet),
                "Sheet '" + sheet + "' not found in " + fileName);
        assertTrue(FileUtil.xlsxContainsColumns(fileName, columns.asList()),
                "Not all expected columns are present in " + fileName);
    }

    @Then("Header panel Surveys dropdown should show actions {string}")
    public void headerPanelSurveysDropdownShouldShowActions(String expectedValues) {
        waitForAppReady();
        sleep();
        List<String> expected = Arrays.stream(expectedValues.split(","))
                .map(String::trim)
                .sorted()
                .toList();

        By locator = By.xpath("//a[@data-module='surveyMenuAction']");

        List<String> actual = getDriver().findElements(locator)
                .stream()
                .map(e -> e.getText().trim())
                .filter(s -> !s.isEmpty())
                .distinct()
                .toList();
        assertEquals(actual, expected, "Dropdown actions mismatch");

    }

    @Then("In Name field should have copied survey name along with Copy in suffix {string}")
    public void inNameFieldShouldHaveCopiedSurveyNameAlongWithCopyInSuffix(String userGroupName) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement name = getDriver().findElement(By.xpath("//label[normalize-space(text())='Survey Name']/following::input[1]"));
        String groupName = name.getAttribute("value");
        System.out.println("Survey Name in input Field - " + groupName);
        assertEquals(groupName, userGroupName + " - Copy", "Survey Name not properly as Expected\n--->TestCase Fail<---");
    }

    public void answerSurvey(List<Map<String, String>> surveyData) {

        List<WebElement> questionCards = getDriver().findElements(By.cssSelector(".respond-questions .question-card"));

        for (Map<String, String> row : surveyData) {

            String answer = row.get("Answer");

            WebElement card;

            if (row.containsKey("Question")) {

                String question = row.get("Question");

                card = questionCards.stream()
                        .filter(c -> c.findElement(By.cssSelector(".q-body"))
                                .getText()
                                .trim()
                                .equals(question))
                        .findFirst()
                        .orElseThrow(() -> new RuntimeException("Question not found : " + question));

            }
            else {

                String source = row.get("Source");
                String attribute = row.get("Attribute");

                card = findGeneratedQuestion(questionCards, source, attribute);
            }

            answerQuestion(card, answer);
        }
    }

    private void answerQuestion(WebElement card, String answer) {

        // Short Answer

        if (!card.findElements(
                By.cssSelector("[data-test^='survey-respond-answer-input']")).isEmpty()) {

            WebElement input = card.findElement(By.tagName("input"));
            input.clear();
            input.sendKeys(answer);

            return;
        }

        // Paragraph

        if (!card.findElements(
                        By.cssSelector("[data-test^='survey-respond-answer-textarea']"))
                .isEmpty()) {

            WebElement textarea = card.findElement(By.tagName("textarea"));
            textarea.clear();
            textarea.sendKeys(answer);

            return;
        }

        // Multiple Choice

        if (!card.findElements(
                        By.cssSelector("[data-test^='survey-respond-answer-checkbox']"))
                .isEmpty()) {

            for (String option : answer.split(",")) {
                card.findElement(
                        By.xpath(".//label[normalize-space()='" + option.trim() + "']")).click();
            }

            return;
        }

        // Single Choice

        if (!card.findElements(
                By.cssSelector("[data-test^='survey-respond-answer-radio']")).isEmpty()) {

            WebElement option = card.findElement(
                    By.xpath(".//label[normalize-space()='" + answer + "']"));

            ActionUtils.scroll(option);
            option.click();

            return;
        }

        // Dropdown

        if (!card.findElements(
                        By.cssSelector("[data-test^='survey-respond-answer-dropdown']"))
                .isEmpty()) {

            card.findElement(By.cssSelector(".ng-select")).click();

            getDriver().findElement(
                    By.xpath("//ng-dropdown-panel//span[normalize-space()='" + answer + "']")).click();

            return;
        }

        // Rating

        if (!card.findElements(
                By.cssSelector("[data-test^='survey-respond-star']")).isEmpty()) {

            int rating = Integer.parseInt(answer);

            card.findElements(
                    By.cssSelector("[data-test^='survey-respond-star']")).get(rating - 1).click();

            return;
        }

        // Date

        if (!card.findElements(
                        By.cssSelector("[data-test^='survey-respond-answer-datepicker']"))
                .isEmpty()) {

            WebElement dateInput = card.findElement(
                    By.cssSelector(
                            "[data-test^='survey-respond-answer-datepicker']")
            );

            dateInput.click();

            LocalDate selectedDate = LocalDate.parse(
                    answer,
                    DateTimeFormatter.ofPattern("dd/MMM/yyyy")
            );

            String day = String.valueOf(selectedDate.getDayOfMonth());
            String month = selectedDate.getMonth()
                    .getDisplayName(TextStyle.SHORT, Locale.ENGLISH);
            String year = String.valueOf(selectedDate.getYear());

            new Select(
                    getDriver().findElement(
                            By.xpath("//select[@title='Select year']"))).selectByVisibleText(year);

            new Select(
                    getDriver().findElement(
                            By.xpath("//select[@title='Select month']"))).selectByVisibleText(month);

            By dateSelect = By.xpath(
                    "//div[contains(@aria-label,'" + month + "')]/div[text()='" + day + "']");

            waitUntilVisible(dateSelect);
            waitForClickable(dateSelect).click();

            return;
        }

        throw new IllegalArgumentException(
                "Unsupported question type for answer: " + answer
        );
    }

    private WebElement findGeneratedQuestion(List<WebElement> questionCards, String source, String attribute) {

        return questionCards.stream()
                .filter(card -> {
                    List<WebElement> sourceElements =
                            card.findElements(By.cssSelector(".badge-source-element"));

                    if (sourceElements.isEmpty()) return false;

                    String sourceText = sourceElements.get(0).getText().trim();

                    String questionText = card.findElement(By.cssSelector(".q-body")).getText().trim();

                    return sourceText.equals("Source: " + source)
                            && questionText.toLowerCase()
                            .contains(attribute.toLowerCase());
                })
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException(
                                "Generated question not found. "
                                        + "Source: " + source
                                        + ", Attribute: " + attribute
                        )
                );
    }

    private WebElement findGeneratedResponseCard(String source, String attribute) {

        List<WebElement> cards = getDriver().findElements(By.cssSelector(".response-card"));

        return cards.stream()
                .filter(card -> {

                    String header = card.findElement(
                            By.cssSelector(".response-card-header")
                    ).getText().trim();

                    return header.contains("Source: " + source)
                            && header.toLowerCase()
                            .contains(attribute.toLowerCase());
                })
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException(
                                "Recommendation card not found. "
                                        + "Source: " + source
                                        + ", Attribute: " + attribute
                        )
                );
    }

    @And("User answers the survey:")
    public void userAnswersSurvey(DataTable table) {

        waitForAppReady();
        waitForCommonLoader();
        answerSurvey(table.asMaps(String.class, String.class));
    }

    @Then("Recommendation percentage should be calculated correctly for {string}")
    public void recommendationPercentageShouldBeCalculatedCorrectlyFor(String question) {
        waitForCommonLoader();

        WebElement card = getDriver().findElements(By.cssSelector(".response-card"))
                .stream()
                .filter(c -> c.findElement(By.cssSelector(" .response-card-header"))
                        .getText().trim().contains(question))
                .findFirst()
                .orElseThrow(() -> new RuntimeException("Question not found : " + question));

        // Get all responses
        List<WebElement> responses = card.findElements(By.cssSelector(" .resp-answer-val"));

        Map<String, Integer> answerCount = new HashMap<>();

        for (WebElement response : responses) {
            String answer = response.getText().trim();
            answerCount.merge(answer, 1, Integer::sum);
        }

        int totalResponses = responses.size();

        // Tied recommendations (50%, 33%, etc.)
        List<WebElement> tiedRecommendations =
                card.findElements(By.cssSelector("[data-test='survey-responses-tied-value']"));

        if (!tiedRecommendations.isEmpty()) {

            for (WebElement recommendation : tiedRecommendations) {

                String answer = recommendation.findElement(By.cssSelector(" .tied-value-name"))
                        .getText()
                        .trim();

                int actualPercentage = Integer.parseInt(recommendation.findElement(By.cssSelector(" .tied-value-pct"))
                                .getText()
                                .replace("%", ""));

                int expectedPercentage = (int) Math.round(answerCount.get(answer) * 100.0 / totalResponses);

                System.out.println("\n---------------------------------------");
                System.out.println("Question            : " + question);
                System.out.println("Answer              : " + answer);
                System.out.println("Total Responses     : " + totalResponses);
                System.out.println("Answer Count        : " + answerCount.get(answer));
                System.out.println("Expected Percentage : " + expectedPercentage + "%");
                System.out.println("Actual Percentage   : " + actualPercentage + "%");
                System.out.println("---------------------------------------");

                assertEquals(actualPercentage, expectedPercentage,
                        "Incorrect recommendation percentage for answer : " + answer);
            }
        }
        // Single recommendation (100%)
        else {

            String recommendedAnswer = card.findElement(
                            By.cssSelector(" .resp-rec-value"))
                    .getText()
                    .trim();

            // Skip rating questions (e.g. 4.0 / 5 avg)
            if (recommendedAnswer.contains("/")) {
                return;
            }

            int actualPercentage = Integer.parseInt(
                    card.findElement(By.cssSelector(" .resp-rec-pct"))
                            .getText()
                            .replace("%", ""));

            int expectedPercentage =
                    (int) Math.round(answerCount.get(recommendedAnswer) * 100.0 / totalResponses);

            System.out.println("\n---------------------------------------");
            System.out.println("Question            : " + question);
            System.out.println("Answer              : " + recommendedAnswer);
            System.out.println("Total Responses     : " + totalResponses);
            System.out.println("Answer Count        : " + answerCount.get(recommendedAnswer));
            System.out.println("Expected Percentage : " + expectedPercentage + "%");
            System.out.println("Actual Percentage   : " + actualPercentage + "%");
            System.out.println("---------------------------------------");

            assertEquals(
                    actualPercentage,
                    expectedPercentage,
                    "Incorrect recommendation percentage for answer : " + recommendedAnswer);
        }
    }

    @Then("Manager Survey page should display message {string}")
    public void managerSurveyPageShouldDisplayMessage(String expectedMessage) {
        waitForAppReady();
        waitForCommonLoader();

        String msg = getDriver().findElement(By.xpath("//tbody/tr")).getText();

        assertEquals(msg, expectedMessage, "Unexpected message");
    }

    @Then("survey {string} should have the following values")
    public void surveyShouldHaveTheFollowingValues(String surveyName, DataTable dataTable) {

        waitForAppReady();
        waitForCommonLoader();

        Map<String, String> expectedValues = dataTable.asMap(String.class, String.class);

        for (Map.Entry<String, String> entry : expectedValues.entrySet()) {

            String columnName = entry.getKey();
            String expectedValue = entry.getValue();

            String actualValue = getTableColumnValue(surveyName, columnName);

            System.out.println(
                    "Survey: " + surveyName +
                            " | Column: " + columnName +
                            " | Expected: " + expectedValue +
                            " | Actual: " + actualValue
            );

            assertEquals(actualValue, expectedValue,
                    "Incorrect value for Survey: " + surveyName + " in column: " + columnName);
        }
    }

    @Then("User group {string} should not be listed in the User Groups panel")
    public void userGroupShouldNotBeListedInUserGroupsPanel(String groupName) {

        waitForAppReady();
        waitForCommonLoader();
        By groupsTab = By.xpath("//app-create-survey-step-three//a[normalize-space()='User Groups']");
        WaitUtils.waitForClickable(groupsTab).click();
        List<WebElement> userGroups = getDriver().findElements(
                By.xpath("//div[@role='list' and @aria-label='User Groups']" +
                        "//div[normalize-space()='" + groupName + "']"));

        assertTrue(
                userGroups.isEmpty(),
                "User group '" + groupName + "' is listed in the User Groups panel"
        );
    }

    @Then("User {string} should not be listed in the Individual Users panel")
    public void userShouldNotBeListedInIndividualUsersPanel(String userName) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> users = getDriver().findElements(
                By.xpath("//div[@role='list' and @aria-label='User Groups']" +
                        "//div[normalize-space()='" + userName + "']"));

        assertTrue(
                users.isEmpty(),
                "User '" + userName + "' is listed in the Individual Users panel"
        );
    }

    @Then("Recommendation percentage should be calculated correctly for source {string} attribute {string}")
    public void recommendationPercentageShouldBeCalculatedCorrectlyFor(
            String source,
            String attribute) {

        validateRecommendationPercentage(source, attribute);
    }

    public void validateRecommendationPercentage(String source, String attribute) {

        waitForCommonLoader();

        WebElement card = findGeneratedResponseCard(source, attribute);

        List<WebElement> responses = card.findElements(By.cssSelector(".resp-answer-val"));

        Map<String, Integer> answerCount = new HashMap<>();

        for (WebElement response : responses) {

            String answer = response.getText().trim();

            answerCount.merge(answer,
                    1,
                    Integer::sum
            );
        }

        int totalResponses = responses.size();

        // Tied recommendations
        List<WebElement> tiedRecommendations = card.findElements(
                By.cssSelector("[data-test='survey-responses-tied-value']"));

        if (!tiedRecommendations.isEmpty()) {

            for (WebElement recommendation : tiedRecommendations) {

                String answer = recommendation.findElement(By.cssSelector(".tied-value-name"))
                                .getText()
                                .trim();

                int actualPercentage = Integer.parseInt(recommendation.findElement(By.cssSelector(".tied-value-pct"))
                                        .getText()
                                        .replace("%", ""));

                int expectedPercentage = (int) Math.round(answerCount.get(answer) * 100.0 / totalResponses);

                System.out.println(
                        "\n---------------------------------------"
                );
                System.out.println("Source              : " + source);
                System.out.println("Attribute           : " + attribute);
                System.out.println("Answer              : " + answer);
                System.out.println("Total Responses     : " + totalResponses);
                System.out.println("Answer Count        : " + answerCount.get(answer));
                System.out.println("Expected Percentage : " + expectedPercentage + "%");
                System.out.println("Actual Percentage   : " + actualPercentage + "%");
                System.out.println("---------------------------------------");

                assertEquals(actualPercentage, expectedPercentage,
                        "Incorrect recommendation percentage for "
                                + "source: " + source
                                + ", attribute: " + attribute
                                + ", answer: " + answer);
            }

        } else {

            // Single recommendation

            String recommendedAnswer = card.findElement(By.cssSelector(".resp-rec-value"))
                            .getText()
                            .trim();

            // Rating questions
            if (recommendedAnswer.contains("/")) {
                return;
            }

            int actualPercentage = Integer.parseInt(card.findElement(By.cssSelector(".resp-rec-pct"))
                                    .getText()
                                    .replace("%", ""));

            int answerCountForRecommendation = answerCount.getOrDefault(recommendedAnswer, 0);

            int expectedPercentage = (int) Math.round(answerCountForRecommendation * 100.0 / totalResponses);

            System.out.println(
                    "\n---------------------------------------"
            );
            System.out.println("Source              : " + source);
            System.out.println("Attribute           : " + attribute);
            System.out.println("Answer              : " + recommendedAnswer);
            System.out.println("Total Responses     : " + totalResponses);
            System.out.println("Answer Count        : " + answerCountForRecommendation);
            System.out.println("Expected Percentage : " + expectedPercentage + "%");
            System.out.println("Actual Percentage   : " + actualPercentage + "%");
            System.out.println("---------------------------------------");

            assertEquals(actualPercentage, expectedPercentage, "Incorrect recommendation percentage for "
                            + "source: " + source
                            + ", attribute: " + attribute);
        }
    }

    @Then("Delete Survey confirmation window should be displayed with message {string}")
    public void deleteSurveyConfirmationWindowShouldBeDisplayedWithMessage(String expectedMessage) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(manageSurveysPage().isDeleteSurveyConfirmationDisplayed(expectedMessage),
                "Delete Survey confirmation window message mismatch");
    }

    @Then("{string} responses should be:")
    public void responsesShouldBe(String user, DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        Map<String, String> actual = surveyResponsesPage().getUserAnswers();
        Map<String, String> expected = table.asMap(String.class, String.class);

        for (Map.Entry<String, String> entry : expected.entrySet()) {

            assertEquals(
                    actual.get(entry.getKey()),
                    entry.getValue(),
                    "Incorrect answer for question: " + entry.getKey()
                            + " | Expected: " + entry.getValue()
                            + " | Actual: " + actual.get(entry.getKey())
            );
        }
    }
}
