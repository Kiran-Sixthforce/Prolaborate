package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.CommonUiSteps;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.TableUtil;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.TableUtil.getTableColumnValue;
import static prolaborate.utils.WaitUtils.*;

/**
 * Participant-facing Respond page and My Surveys steps for TC-SURV-N046, N048-N053, N070,
 * N080, N081, N097.

 * Reuse-first: navigation ({@code User open "My Surveys" from the Survey sidebar},
 * {@code User open top menu {string}}, {@code User (select|unselect) from dropdown {string}}),
 * answering ({@code User answers the survey:} in {@link SurveyManagerSteps}), the Save Progress
 * and Submit buttons ({@code User click "{button}" (button|icon)}), the toast assertion
 * ({@code PB Alert message {string} should be displayed}) and the participant status assertion
 * ({@code survey {string} should have the following values} with a {@code My Status} row) are
 * all existing steps. Only reads with no reusable equivalent are defined here.
 */
public class SurveyRespondSteps extends BaseSteps {

    // --- My Surveys listing (N046, N047, N070) ---

    @Then("My Surveys should list the following surveys:")
    public void mySurveysShouldListTheFollowingSurveys(DataTable table) {

        waitForAppReady();
        waitForCommonLoader();

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {

            String surveyName = row.get("Survey Name");

            assertTrue(mySurveysPage().isSurveyListed(surveyName),
                    "Survey '" + surveyName + "' is not listed in My Surveys");

            for (Map.Entry<String, String> entry : row.entrySet()) {

                String columnName = entry.getKey();
                String expectedValue = entry.getValue();

                if ("Survey Name".equals(columnName)) continue;

                String actualValue = getTableColumnValue(surveyName, columnName);

                System.out.println(
                        "Survey: " + surveyName +
                                " | Column: " + columnName +
                                " | Expected: " + expectedValue +
                                " | Actual: " + actualValue
                );

                assertEquals(actualValue, expectedValue,
                        "Incorrect value for Survey '" + surveyName +
                                "' in column '" + columnName + "'");
            }
        }
    }

    @Then("Survey {string} should not be listed in My Surveys")
    public void surveyShouldNotBeListedInMySurveys(String name) {
        waitForAppReady();
        waitForCommonLoader();
        assertFalse(mySurveysPage().isSurveyListed(name),
                "Survey '" + name + "' is listed in My Surveys but should not be");
    }

    // --- Respond page state (N049, N050, N052, N053, N080, N081) ---

    @Then("completed survey should be in read-only mode")
    public void completedSurveyShouldBeInReadOnlyMode() {
        waitForAppReady();
        waitForCommonLoader();
        List<WebElement> questionCards = getDriver().findElements(By.cssSelector(".respond-questions .question-card"));

        assertFalse(questionCards.isEmpty(), "No survey question cards found");

        for (int i = 0; i < questionCards.size(); i++) {

            WebElement card = questionCards.get(i);

            String questionNumber = card.findElement(By.cssSelector(".q-number")).getText();

            // Short Answer / Paragraph / Date
            List<WebElement> viewAnswer = card.findElements(By.cssSelector(".view-answer-box"));

            if (!viewAnswer.isEmpty()) {
                assertTrue(viewAnswer.get(0).isDisplayed(),
                        questionNumber + " answer is not displayed in read-only mode");
                continue;
            }

            // Multiple Choice
            List<WebElement> checkboxes = card.findElements(By.cssSelector("input[type='checkbox']"));

            if (!checkboxes.isEmpty()) {

                for (WebElement checkbox : checkboxes) {
                    assertFalse(checkbox.isEnabled(), questionNumber + " checkbox is still editable");
                }

                continue;
            }

            // Single Choice
            List<WebElement> radios = card.findElements(By.cssSelector("input[type='radio']"));

            if (!radios.isEmpty()) {

                for (WebElement radio : radios) {
                    assertFalse(radio.isEnabled(),
                            questionNumber + " radio button is still editable");
                }

                continue;
            }

            // Rating
            List<WebElement> stars =
                    card.findElements(By.cssSelector("[data-test^='survey-respond-star']"));

            if (!stars.isEmpty()) {

                assertTrue(
                        card.findElement(By.cssSelector(".q-type-hint")).isDisplayed(),
                        questionNumber + " rating value is not displayed"
                );

                continue;
            }

            throw new AssertionError(
                    "Unknown question type found for " + questionNumber
            );
        }
    }

    @Then("My Survey page should display message {string} when hover in survey name {string}")
    public void mySurveyPageShouldDisplayMessageWhenHoverInSurveyName(String expectedMessage, String surveyName) {

        By locator = By.xpath("//td[1]//a//span[normalize-space(text())='"+surveyName+"']");
        WebElement survey = waitUntilVisible(locator);
        ActionUtils.mouseHover(survey);

        String tomorrowDate = LocalDate.now()
                .plusDays(1)
                .format(DateTimeFormatter.ofPattern("MMM d", Locale.ENGLISH));

        String expected = expectedMessage + " " + tomorrowDate;

        String toolTipText = waitUntilVisible(By.xpath("//ngb-tooltip-window")).getText().trim();
        assertEquals(toolTipText,expected);

    }

    @Then("Respond header badge should be {string}")
    public void respondHeaderBadgeShouldBe(String expected) {
        assertEquals(surveyRespondPage().getHeaderBadgeText(), expected,
                "Respond header badge mismatch");
    }

    @Then("Respond progress should be {string}")
    public void respondProgressShouldBe(String expected) {
        assertEquals(surveyRespondPage().getProgressText(), expected,
                "Respond progress label mismatch");
    }

    // --- Whitespace-only input (N097) ---

    /**
     * Cucumber trims DataTable cells, so the shipped {@code User answers the survey:} step
     * cannot express a whitespace-only answer. This atomic step drives the field directly.
     */
    @When("User enters only spaces in question {string}")
    public void userEntersOnlySpacesInQuestion(String question) {
        surveyRespondPage().enterAnswer(question, "   ");
    }

    // --- Answer persistence (N048, N053, N097) ---

    @Then("Survey answers should be retained:")
    public void surveyAnswersShouldBeRetained(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {
            String question = row.get("Question");
            String expected = row.get("Answer");

            assertEquals(surveyRespondPage().getAnswer(question), expected,
                    "Answer was not retained for question '" + question + "'");
        }
    }

    @Then("Completed survey answers should be:")
    public void completedSurveyAnswersShouldBe(DataTable table) {

        waitForAppReady();
        waitForCommonLoader();

        for (Map<String, String> row : table.asMaps(String.class, String.class)) {

            String question = row.get("Question");
            String expected = row.get("Answer");

            String actual = surveyRespondPage().getReadOnlyAnswer(question);

            assertEquals(
                    actual,
                    expected,
                    "Answer mismatch for question '" + question +
                            "'. Expected: '" + expected +
                            "', Actual: '" + actual + "'"
            );
        }
    }

    @And("View the answers of user {string}")
    public void viewTheAnswersOfUser(String userName) {
        waitForAppReady();
        waitForCommonLoader();

        int actions = TableUtil.getColumnIndex("Actions");
        int headerIndexForName = TableUtil.getColumnIndex("Participant Name");
        List<WebElement> rows = getDriver().findElements(By.xpath("//tbody//tr"));
        for (int row = 1; row <= rows.size(); row++) {
            List<WebElement> nameCells = getDriver().findElements(By.xpath("//tbody//tr[" + row + "]//td[" + headerIndexForName + "]"));
            if (nameCells.isEmpty()) continue;

            String actualName = nameCells.get(0).getText().trim();
            if (!actualName.equalsIgnoreCase(userName)) continue;

            By actionLocator = By.xpath(
                    "//tbody//tr[" + row + "]//td[" + actions + "]" +
                            "//*[self::span or self::a or self::button][normalize-space()='View']");
            waitForClickable(actionLocator).click();
        }
    }
}
