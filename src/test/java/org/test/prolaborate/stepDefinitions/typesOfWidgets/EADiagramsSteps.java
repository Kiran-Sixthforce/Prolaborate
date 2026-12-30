package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;
import java.util.Map;
import static prolaborate.utils.WaitUtils.*;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;

public class EADiagramsSteps {

    @Then("Validate the {string} artifacts only shown in the table")
    public void validateOnlySpecificArtifactsShownInTable(String expectedType) {

        waitForCommonLoader();

        while (true) {

            waitForCommonLoader();

            List<WebElement> nameList = getDriver()
                    .findElements(By.xpath("//app-datatables-name//i"));

            assertFalse(nameList.isEmpty(), "No artifacts found in the table");

            boolean allMatch = nameList.stream()
                    .map(element -> element.getAttribute("class"))
                    .allMatch(iconClass -> {

                        if (iconClass == null) {
                            return false;
                        }

                        return switch (expectedType.toLowerCase()) {
                            case "diagram" -> iconClass.contains("Diagram");
                            case "package" -> iconClass.contains("Package");
                            case "element" -> !iconClass.contains("Diagram")
                                    && !iconClass.contains("Package");
                            default -> throw new IllegalArgumentException(
                                    "Invalid artifact type: " + expectedType);
                        };
                    });

            assertTrue(allMatch,
                    "Other than " + expectedType + " artifacts are shown in the table");

            String currentPage = getDriver()
                    .findElement(By.xpath("//button[contains(@class,'selected')]"))
                    .getAttribute("aria-label");

            WebElement nextButton = getDriver().findElement(
                    By.xpath("//button[@aria-label='Next Page']")
            );

            if (!nextButton.isEnabled()) {
                break;
            }

            nextButton.click();

            waitUntilVisible(By.xpath(
                    "//button[contains(@class,'selected') and @aria-label='"
                            + (Integer.parseInt(currentPage) + 1) + "']"
            ));
        }
    }


    @Then("Only the following artifacts should be shown in the selected item section")
    public void verifyOnlyTheArtifactIsSelected(DataTable table) {

        List<String> expected = table.asList();

        By selectedItems = By.xpath(
                "//label[normalize-space()='Selected Source' or normalize-space()='Selected Item']" +
                        "/following::*[contains(@class,'badge-tag')]");

        List<String> actual = getDriver().findElements(selectedItems)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();

        assertEquals(actual, expected);

    }


    @Then("Verify the diagram is displayed on dashboard")
    public void verifyTheDiagramIsDisplayedOnDashboard() {
        waitForAppReady();
        waitForCommonLoader();
        sleep(3000);
        List<WebElement> diagramImages = getDriver().findElements(By.xpath("//app-dashboard-view-ea-widgets//div[contains(@class,'diagram-image-container')]//img"));

        assertFalse(diagramImages.isEmpty(), "No diagram image found on dashboard");
        assertTrue(diagramImages.size()==1 && diagramImages.stream().anyMatch(WebElement::isDisplayed), "Diagram image is not displayed on dashboard");

    }

    @And("User click the {string} Diagram in the Diagram Widget table")
    public void userClickTheDiagramInTheDiagramWidgetTable(String diagramName) {
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//p-table//tr[.//span[normalize-space()='"+diagramName+"']]//input")).click();
    }

    @And("User click find option of selected item in selected item field")
    public void userClickFindOptionOfSelectedItemInSelectedItemField() {
        sleep();
        getDriver().findElement(By.xpath("(//label[contains(@class,'badge')]//child::button)[1]")).click();//select item find button

    }

    @And("User click remove button of selected item")
    public void userClickRemoveButtonOfSelectedItem() {
        getDriver().findElement(By.xpath("(//label[contains(@class,'badge')]//child::button)[2]")).click();//select item remove button
    }

    @Then("Selected item should removed from selected item field")
    public void selectedItemShouldRemovedFromSelectedItemField()  {
        List<WebElement> selectedItems = getDriver().findElements(By.xpath("//div[normalize-space()='Selected Item']/following-sibling::div/label"));
        assertTrue(selectedItems.isEmpty(), "Selected Item field is not Empty");
    }

    @Then("Proper message should show for the access restricted")
    public void properMessageShouldShowForTheAccessRestricted() {
        waitForCommonLoader();
        WebElement message = getDriver().findElement(By.xpath("//h3[@class='text-warning']"));

        assertTrue(message.isDisplayed(), "Access restricted message is not displayed");

        assertEquals(message.getText().trim(),
                "No Access to the Diagram!",
                "Access restricted message does not match the expected text");
    }

    @Then("Diagram should shown in table {string}")
    public void diagramShouldShownInTableRow(String diagram) {
        waitForCommonLoader();
        List<WebElement> diagrams = getDriver().findElements(
                By.xpath("//app-datatables-name")
        );

        assertEquals(diagrams.size(), 1,
                "Diagram is not shown in table or more than one diagram is shown");

        WebElement diagramName = getDriver().findElement(
                By.xpath("//app-datatables-name//a//span[normalize-space(.)='"+diagram+"']")
        );

        assertTrue(diagramName.isDisplayed(),
                "Expected diagram '" + diagram + "' is not displayed in the table");
    }

    @Then("Table should shown proper message for no match result")
    public void tableShouldShownProperMessageForNoMatchResultRow(){
        waitForCommonLoader();
        boolean stereoType = getDriver().findElement(By.xpath("//div[text()='No search results found! Alter your search term and try again']")).isDisplayed();
        assertTrue(stereoType,"Message not showed");
    }

    @Then("Following filter fields should be cleared")
    public void followingFilterFieldsShouldBeCleared(DataTable dataTable) {

        List<Map<String, String>> fields = dataTable.asMaps();

        for (Map<String, String> fieldData : fields) {

            String fieldType = fieldData.get("FieldType");
            String[] fieldNames = fieldData.get("FieldName").split(",");

            for (String filterName : fieldNames) {

                filterName = filterName.trim();

                String inputFieldLocator = "//label[normalize-space()='" + filterName + "']//following::input[1]";

                String dropdownFieldLocator = "//label[normalize-space()='" + filterName + "']/following-sibling::app-select//span[contains(@class,'ng-value-label')]";

                String fieldLocator = "input".equalsIgnoreCase(fieldType) ? inputFieldLocator : dropdownFieldLocator;

                By field = By.xpath(fieldLocator);

                boolean fieldValue;

                if (fieldType.equalsIgnoreCase("input")) {
                    fieldValue = getDriver().findElement(field).getAttribute("value").isEmpty();
                } else {
                    List<WebElement> fieldValues = getDriver().findElements(field);
                    if ("Category".equalsIgnoreCase(filterName)) {
                        fieldValue = fieldValues.size() == 1 && fieldValues.get(0).getText().trim().equals("All");
                    } else {
                        fieldValue = fieldValues.isEmpty();
                    }
                }
                assertTrue(fieldValue, filterName + " filter is not cleared");
            }
        }
    }
}
