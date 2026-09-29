package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.test.prolaborate.base.BaseSteps;

import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

/**
 * Participant-facing Respond page and My Surveys steps for TC-SURV-N046, N048-N053, N070,
 * N080, N081, N097.
 *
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
            String name = row.get("Survey Name");

            assertTrue(mySurveysPage().isSurveyListed(name),
                    "Survey '" + name + "' is not listed in My Surveys");

            String expectedStatus = row.get("My Status");
            if (expectedStatus != null && !expectedStatus.trim().isEmpty()) {
                assertEquals(mySurveysPage().getMyStatus(name), expectedStatus.trim(),
                        "Participation status mismatch for survey '" + name + "'");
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

    @Then("Survey response should be read-only")
    public void surveyResponseShouldBeReadOnly() {
        waitForAppReady();
        assertTrue(surveyRespondPage().isReadOnly(),
                "The survey response is still editable but should be read-only");
    }

    @Then("Survey respond page should display message {string}")
    public void surveyRespondPageShouldDisplayMessage(String expected) {
        assertEquals(surveyRespondPage().getBannerMessage(), expected,
                "Respond page message mismatch");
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

    @Then("Survey answers should be empty for:")
    public void surveyAnswersShouldBeEmptyFor(DataTable table) {
        waitForAppReady();

        List<String> questions = table.asList();
        for (String question : questions) {
            assertEquals(surveyRespondPage().getAnswer(question), "",
                    "Question '" + question + "' holds data but should be treated as empty");
        }
    }
}
