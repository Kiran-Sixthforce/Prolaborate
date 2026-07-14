package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.test.prolaborate.base.BaseSteps;

import static org.testng.Assert.assertTrue;

public class SurveyManagerSteps extends BaseSteps {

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
}
