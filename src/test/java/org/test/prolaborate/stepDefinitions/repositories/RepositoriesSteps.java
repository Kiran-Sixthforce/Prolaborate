//Author :Saravanan
package org.test.prolaborate.stepDefinitions.repositories;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import prolaborate.utils.TableUtil;

import java.time.Duration;
import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class RepositoriesSteps {


    @Then("Proper Error Message {string} Appears for {string}")
    public void properErrorMessageAppearsFor(String expectedMessage, String fieldName) {

        waitForAppReady();
        waitForCommonLoader();

        String labelText = fieldName.trim() + " *";
        By errorMessageLocator = By.xpath(
                "//label[normalize-space(.)='" + labelText + "']/following-sibling::div[@class='form-error-msg']");

        WebElement errorMessage = waitUntilVisible(errorMessageLocator);
        String actualMessage = errorMessage.getText().trim();

        assertEquals(actualMessage, expectedMessage, "Incorrect error message displayed for '" + fieldName + "'");
    }

    @Then("^Status should be displayed (Active|Inactive) in table for repository \"([^\"]*)\"$")
    public void Status_should_be_displayed_in_table_for_user(String expectedStatus, String repositoryName) {
        waitForAppReady();
        waitForCommonLoader();

        int statusColumnIndex = TableUtil.getColumnIndex("Status");
        int repositoryNameColumnIndex = TableUtil.getColumnIndex("Repository Name");

        String statusOfRepository = getDriver().findElement(By.xpath("//span[text()='" + repositoryName + "']//following::td[" + (statusColumnIndex - repositoryNameColumnIndex) + "]")).getText();

        assertEquals(statusOfRepository,expectedStatus, "Status is not shown properly\n--->TestCase Fail<---");
    }

    @Then("Validate the entered data should be retained in the Add repository page:")
    public void validateEnteredDataShouldBeRetainedInAddRepositoryPage(DataTable table) {
        waitForCommonLoader();
        Map<String, String> expectedData = table.asMap(String.class, String.class);
        for (Map.Entry<String, String> entry : expectedData.entrySet()) {

            String fieldName = entry.getKey();
            String expectedValue = entry.getValue() == null ? "" : entry.getValue();

            // 1. Validate Protocol dropdown separately
            if ("Protocol".equals(fieldName)) {

                String actualValue = getDriver().findElement(
                        By.xpath(
                                "//label[normalize-space(.)='Protocol']" +
                                        "/following-sibling::app-select//span[contains(@class,'ng-value-label')]"
                        )
                ).getText().trim();

                assertEquals(
                        actualValue,
                        expectedValue,
                        "Protocol was not retained after copying the repository"
                );
                continue;
            }

            // 2. Locate the current field
            WebElement field = getDriver().findElement(
                    By.xpath(
                            "//label[normalize-space(.)='" + fieldName + "']" +
                                    "/following::*[self::input or self::textarea][1]"
                    )
            );

            String inputType = field.getAttribute("type");

            // 3. Validate checkbox / toggle controls
            if ("checkbox".equalsIgnoreCase(inputType)) {
                boolean expectedState =
                        expectedValue.equalsIgnoreCase("Active") ||
                                expectedValue.equalsIgnoreCase("Enabled");

                assertEquals(
                        field.isSelected(),
                        expectedState,
                        fieldName + " toggle state was not retained after copying the repository"
                );

                continue;
            }

            // 4. Validate normal text fields
            String actualValue = field.getAttribute("value");

            assertEquals(
                    actualValue == null ? "" : actualValue,
                    expectedValue,
                    fieldName + " was not retained after copying the repository"
            );
        }
    }

    @Then("Configuration should be configured successfully")
    public void configurationShouldBeConfiguredSuccessfully() {

        waitForAppReady();
        waitForCommonLoader();

        String[] sections = {
                "Configuring Sections",
                "Configuring Access Permissions",
                "Configuring Modelling Language"
        };
//Following changed by saravanan from 30 to 40
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(40));
        for (String section : sections) {

            By greenTick = By.xpath(
                    "//div[contains(@class,'d-table-row')" +
                            " and contains(.,'" + section + "')]" +
                            "//fa-icon[contains(@class,'text-success')]"
            );

            wait.until(ExpectedConditions.visibilityOfElementLocated(greenTick));

            System.out.println("Verified configuration: " + section);
        }

        System.out.println("All configuration sections completed successfully.");
    }
    @Then("^User should (visible|hidden) the default label for the \"([^\"]+)\" Repository$")
    public void userShouldSeeDefaultLabelForRepository(String action, String repositoryName) {

        waitForAppReady();
        waitForCommonLoader();

        By rowLocator = By.xpath(
                "//tr[.//app-datatables-name//span[normalize-space(.)='" + repositoryName + "']]");

        WebElement row = waitUntilVisible(rowLocator);
        By badgeLocator = By.xpath(
                ".//span[contains(concat(' ', normalize-space(@class), ' '), ' badge ')]"
                        + "[normalize-space(.)='Default']");
        if ("visible".equals(action)) {
            WebElement defaultBadge = row.findElement(badgeLocator);
            assertTrue(defaultBadge.isDisplayed());
        }
        if ("hidden".equals(action)){
            boolean isVisible = row.findElements(badgeLocator).isEmpty();
            assertTrue(isVisible,"Default label is visible");
        }
    }

    @Then("User Should be navigate to the default repository {string}")
    public void userShouldBeNavigateToTheDefaultRepository(String repositoryName) {
        String actualRepositoryName = waitUntilVisible(
                By.cssSelector(".repo-browser-header-name")
        ).getText().trim();

        assertEquals(
                actualRepositoryName,
                repositoryName,
                "Expected default repository was not opened."
        );
    }

    @Then("Repository created success message {string} should displayed")
    public void repositoryCreatedSuccessMessageShouldDisplayed(String message) {
        String mess = waitUntilVisible(By.xpath("//h4//span[1]")).getText().trim();
        assertEquals(
                mess,
                message,
                "Message not displayed."
        );
    }


    @Then("All users should be listed in the Users table:")
    public void allUsersShouldBeListedInTheUsersTable(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> expectedUsers = table.asList(String.class);
        List<WebElement> actualUserElements =
                getDriver().findElements(By.xpath("//tbody//td[2]//a//span[normalize-space(text())]"));
        System.out.println(actualUserElements.size());
        List<String> actualUsers = actualUserElements.stream()
                .map(WebElement::getText)
                .toList();
        assertEquals(actualUsers, expectedUsers,"User names in the Users table do not match the expected users.");

    }
}