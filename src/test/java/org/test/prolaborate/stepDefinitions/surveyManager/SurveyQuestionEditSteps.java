package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.test.prolaborate.base.BaseSteps;

import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

/**
 * Step-2 question structural edit rules and option list editing (TC-SURV-N116, N282-N287,
 * N322-N324, N331).

 * Kept separate from {@link SurveyManagerSteps} and {@link SurveyWizardSteps} so each class holds
 * one concern; Cucumber scans the whole {@code stepDefinitions} package, so no runner change is
 * needed.

 * Reuse-first: creating and reopening the survey, adding questions, saving and publishing all use
 * existing steps — {@code User click the "Create Survey" card}, {@code User enter {string} into
 * {string}}, {@code Select a (From|To) Date "{value}"}, {@code User add a Q{int} {string} question
 * {string}} (and its {@code with options:} variant), {@code User update a Q{int} question
 * {string}}, {@code User click Edit on action column of "{name}" Survey} and
 * {@code User click "{button}" (button|icon)}. The already-shipped
 * {@code Add question control should be disabled} and {@code Survey wizard control {string} should
 * be disabled} steps cover the wizard-level locks; only the per-question reads and the option
 * add/remove actions with no reusable equivalent are defined here.
 */
public class SurveyQuestionEditSteps extends BaseSteps {

    // --- Structural edit rules per question source (N282-N286) ---

    @Then("Question type selector should be available for Q{int}")
    public void questionTypeSelectorShouldBeAvailableForQ(int questionNum) {
        assertTrue(createSurveyPage().isTypeSelectorVisible(questionNum),
                "Type dropdown should be shown for Q" + questionNum
                        + " (custom question in Add mode or Draft edit)");
    }

    @Then("Question type selector should not be available for Q{int}")
    public void questionTypeSelectorShouldNotBeAvailableForQ(int questionNum) {
        assertFalse(createSurveyPage().isTypeSelectorVisible(questionNum),
                "Type dropdown should be hidden for Q" + questionNum
                        + " (template-sourced, EA-sourced, or non-Draft survey)");
    }

    @Then("Question options should be editable for Q{int}")
    public void questionOptionsShouldBeEditableForQ(int questionNum) {
        assertTrue(createSurveyPage().areOptionsEditable(questionNum),
                "Options should be editable for Q" + questionNum);
    }

    @Then("Question options should not be editable for Q{int}")
    public void questionOptionsShouldNotBeEditableForQ(int questionNum) {
        waitForAppReady();
        waitForCommonLoader();
        assertFalse(createSurveyPage().areOptionsEditable(questionNum),
                "Options should be locked for Q" + questionNum);
    }

    @Then("Required toggle should be editable for Q{int}")
    public void requiredToggleShouldBeEditableForQ(int questionNum) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(createSurveyPage().isRequiredToggleEditable(questionNum),
                "Required toggle should be editable for Q" + questionNum);
    }

    @When("User marks Q{int} as not required")
    public void userMarksQuestionAsNotRequired(int questionNum) {
        waitForAppReady();
        waitForCommonLoader();
        createSurveyPage().setQuestionRequired(questionNum, false);
    }

    // --- Option list editing on an existing question (N322-N324) ---

    @When("User add option {string} to Q{int}")
    public void userAddOptionToQuestion(String value, int questionNum) {
        createSurveyPage().addOption(questionNum, value);
    }

    @When("User remove option {string} from Q{int}")
    public void userRemoveOptionFromQuestion(String value, int questionNum) {
        waitForAppReady();
        waitForCommonLoader();
        createSurveyPage().removeOption(questionNum, value);
    }

    @Then("Q{int} options should be:")
    public void questionOptionsShouldBe(int questionNum, DataTable table) {
        List<String> expected = table.asList();
        List<String> actual = createSurveyPage().getOptions(questionNum);

        assertEquals(actual, expected,
                "Q" + questionNum + " option list mismatch. Expected " + expected
                        + " but found " + actual);
    }

    // --- Design-step preview interactivity (N116) ---

    @Then("Design step preview input for question {string} should be non-interactive")
    public void designStepPreviewInputShouldBeNonInteractive(String questionText) {
        waitForAppReady();
        waitForCommonLoader();
        assertFalse(createSurveyPage().isDesignPreviewInputInteractive(questionText),
                "The author must not be able to enter an answer value in the Design step "
                        + "preview for question: " + questionText);
    }
}
