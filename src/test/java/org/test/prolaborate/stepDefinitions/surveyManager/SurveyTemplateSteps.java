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
 * Survey Templates page steps for TC-SURV-N055, N056, N057, N058.
 *
 * Reuse-first: the page is opened with the existing
 * {@code User open "Templates" from the Survey sidebar} step, the breadcrumb uses
 * {@code Breadcrumbs should shown {string}}, the Cancel / Use This Template buttons use
 * {@code {string} button should be visible}, and saving a survey as a template is composed
 * entirely from existing generic steps in the feature file (row More menu -> dropdown ->
 * name input -> Save). Only the Templates-page reads are defined here.
 */
public class SurveyTemplateSteps extends BaseSteps {

    // --- Templates page sections (N055) ---

    @Then("Templates page should list system templates:")
    public void templatesPageShouldListSystemTemplates(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> listed = surveyTemplatesPage().getSystemTemplateNames();
        for (String expected : table.asList()) {
            assertTrue(listed.contains(expected),
                    "System template '" + expected + "' is not listed. Listed: " + listed);
        }
    }

    @Then("Custom Templates section should be displayed")
    public void customTemplatesSectionShouldBeDisplayed() {
        assertTrue(surveyTemplatesPage().isCustomSectionDisplayed(),
                "Custom Templates section is not displayed on the Templates page");
    }

    @Then("System Templates section should be displayed")
    public void systemTemplatesSectionShouldBeDisplayed() {
        assertTrue(surveyTemplatesPage().isSystemSectionDisplayed(),
                "System Templates section is not displayed on the Templates page");
    }

    // --- Template preview modal (N056) ---

    @When("User open template {string} preview")
    public void userOpenTemplatePreview(String name) {
        surveyTemplatesPage().openTemplatePreview(name);
    }

    @Then("Template preview should be displayed for {string}")
    public void templatePreviewShouldBeDisplayedFor(String name) {
        assertTrue(surveyTemplatesPage().isPreviewDisplayed(),
                "Template preview modal is not displayed");
        assertTrue(surveyTemplatesPage().getPreviewHeaderText().contains(name),
                "Template preview header does not name '" + name + "'. Actual: "
                        + surveyTemplatesPage().getPreviewHeaderText());
    }

    @Then("Template preview should contain {int} questions")
    public void templatePreviewShouldContainQuestions(int expected) {
        assertEquals(surveyTemplatesPage().getPreviewQuestionCount(), expected,
                "Template preview question count mismatch");
    }

    @Then("Template preview should list questions:")
    public void templatePreviewShouldListQuestions(DataTable table) {
        List<String> rows = surveyTemplatesPage().getPreviewQuestionRows();
        List<Map<String, String>> expectedRows = table.asMaps(String.class, String.class);

        assertEquals(rows.size(), expectedRows.size(),
                "Template preview question count mismatch. Rendered: " + rows);

        for (int i = 0; i < expectedRows.size(); i++) {
            Map<String, String> expected = expectedRows.get(i);
            String actual = rows.get(i);

            assertTrue(actual.contains(expected.get("Question")),
                    "Question text missing in preview row " + (i + 1) + ". Actual: " + actual);
            assertTrue(actual.contains(expected.get("Type")),
                    "Type badge missing in preview row " + (i + 1) + ". Actual: " + actual);

            if (Boolean.parseBoolean(expected.get("Required"))) {
                assertTrue(actual.contains("*") || actual.toLowerCase().contains("required"),
                        "Required indicator missing in preview row " + (i + 1) + ". Actual: " + actual);
            }
        }
    }

    // --- Custom vs system template deletion (N057, N058) ---

    @Then("Template {string} should not be listed")
    public void templateShouldNotBeListed(String name) {
        waitForAppReady();
        waitForCommonLoader();
        assertFalse(surveyTemplatesPage().isTemplateListed(name),
                "Template '" + name + "' is still listed but should have been removed");
    }

    @Then("Template {string} should be listed")
    public void templateShouldBeListed(String name) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(surveyTemplatesPage().isTemplateListed(name),
                "Template '" + name + "' is not listed");
    }

    @When("User delete template {string}")
    public void userDeleteTemplate(String name) {
        surveyTemplatesPage().deleteTemplate(name);
    }

    @Then("Custom Templates section should list {string} exactly {int} time")
    public void customTemplatesSectionShouldListExactlyTime(String name, int expected) {
        waitForAppReady();
        waitForCommonLoader();
        assertEquals(surveyTemplatesPage().countCustomTemplate(name), expected,
                "Custom template '" + name + "' occurrence count mismatch");
    }

    @Then("Delete option should not be available for template {string}")
    public void deleteOptionShouldNotBeAvailableForTemplate(String name) {
        assertFalse(surveyTemplatesPage().isDeleteAvailableForTemplate(name),
                "A delete action is offered for system template '" + name + "'");
    }

    @Then("Delete option should be available for template {string}")
    public void deleteOptionShouldBeAvailableForTemplate(String name) {
        assertTrue(surveyTemplatesPage().isDeleteAvailableForTemplate(name),
                "No delete action is offered for custom template '" + name + "'");
    }
}
