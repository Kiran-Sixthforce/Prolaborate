package org.test.prolaborate.stepDefinitions.modelingLanuage;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import prolaborate.utils.*;

import javax.swing.*;
import java.io.IOException;
import java.nio.file.*;
import java.util.*;
import java.util.stream.Collectors;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ModelingLanguageSteps {

    @And("User uploads the modeling language file {string}")
    public void userUploadsModelingLanguageFile(String fileName) {

        String filePath = ConfigReader.get("testResourcesPath") + fileName;

        FileUtil.chooseFile(By.cssSelector("[data-test='modlang-file-input']"), filePath);
    }

    @Then("MDG added success modal should be displayed for {string}")
    public void verifyModelingLanguageSuccessModal(String modelingLanguageName) {

        WebElement modal = WaitUtils.waitUntilVisible(By.cssSelector("ngb-modal-window[role='dialog']"));

        assertTrue(modal.isDisplayed(), "Success modal is not displayed");

        assertEquals(modal.findElement(By.cssSelector("span.text-success")).getText().trim(),
                "Modeling Language added successfully!",
                "Success message does not match");

        assertEquals(modal.findElement(By.cssSelector("span.font-collaborate")).getText().trim(),
                modelingLanguageName, "Modeling language name does not match");

        assertTrue(modal.findElement(By.cssSelector("[data-test='modlang-configure-stereotype-button']")).isDisplayed(),
                "Configure Stereotypes button is not displayed");
    }

    @Then("MDG {string} should be listed in the MDG table")
    public void verifyMDGIsListedInTable(String modelingLanguageName) {

        WebElement mdgRow = WaitUtils.waitUntilVisible(
                By.xpath("//table//tr[.//a[normalize-space()='" + modelingLanguageName + "']]"));

        assertTrue(mdgRow.isDisplayed(),
                "MDG '" + modelingLanguageName + "' is not listed in the MDG table");
    }

    @Then("MDG {string} should not be listed in the MDG table")
    public void verifyMDGIsNotListedInTable(String modelingLanguageName) {

        By mdgLocator = By.xpath(
                "//table//tr[.//a[normalize-space()='" + modelingLanguageName + "']]"
        );

        List<WebElement> mdgRows = getDriver().findElements(mdgLocator);

        assertTrue(
                mdgRows.isEmpty(),
                "MDG '" + modelingLanguageName + "' is still listed in the MDG table"
        );
    }

    @Then("Form Designer group {string} should be hidden")
    public void verifyFormDesignerGroupIsHidden(String groupName) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> groupNameInputs = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-group-name-input-']")
        );

        WebElement matchingGroup = groupNameInputs.stream()
                .filter(element -> groupName.equals(
                        Objects.requireNonNull(element.getDomProperty("value")).trim()))
                .findFirst()
                .orElseThrow(() -> new AssertionError(
                        "Form Designer group not found: " + groupName
                ));

        String groupTestId = matchingGroup.getAttribute("data-test-id");

        WebElement visibilityToggle = getDriver().findElement(
                By.cssSelector(
                        "input[data-test^='mdgprofile-group-visibility-toggle-']" +
                                "[data-test-id='" + groupTestId + "']"
                )
        );

        assertFalse(
                visibilityToggle.isSelected(),
                "Expected group '" + groupName + "' to be hidden, but its Show switch is enabled"
        );
    }

    @Then("all Default Profile Settings toggles should be enabled by default")
    public void verifyDefaultProfileSettingsTogglesAreEnabled() {
        waitForAppReady();

        Map<String, String> toggles = Map.of(
                "Technology Properties Group", "modlang-techprops-toggle",
                "Properties of Base Stereotype", "modlang-basestereotype-toggle",
                "Inherited Properties Group", "modlang-inherited-toggle"
        );

        for (Map.Entry<String, String> toggle : toggles.entrySet()) {
            WebElement checkbox = WaitUtils.waitUntilVisible(
                    By.cssSelector("input[data-test='" + toggle.getValue() + "']")
            );

            assertTrue(
                    checkbox.isSelected(),
                    toggle.getKey() + " toggle should be enabled by default"
            );
        }
    }

    @Then("Existing MDG radio button should be selected and status should be active by default")
    public void verifyDefaultMDGSettings() {
        waitForAppReady();

        WebElement existingMDGRadio = WaitUtils.waitUntilVisible(
                By.cssSelector("input[data-test='modlang-existing-radio']")
        );

        WebElement statusToggle = WaitUtils.waitUntilVisible(
                By.cssSelector("input[data-test='modlang-status-toggle']")
        );

        assertTrue(
                existingMDGRadio.isSelected(),
                "Choose Existing MDGs radio button should be selected by default"
        );

        assertTrue(
                statusToggle.isSelected(),
                "MDG Status should be Active by default"
        );
    }

    @Then("User should be redirected to the Stereotypes page {string}")
    public void verifyStereotypesPage(String ProfileName) {
        WebElement pageHeading = WaitUtils.waitUntilVisible(
                By.xpath("//span[@role='heading' and normalize-space()='"+ProfileName+" - Profiles']")
        );

        assertTrue(
                pageHeading.isDisplayed(),
                "Navigation to the Default Profile - Profiles page failed"
        );

        WebElement stereotypeTableHeader = WaitUtils.waitUntilVisible(
                By.xpath("//table//th[.//span[normalize-space()='Stereotype Name']]")
        );

        assertTrue(
                stereotypeTableHeader.isDisplayed(),
                "Stereotypes table should be displayed after navigation"
        );
    }

    @Then("MDG import error message should be displayed")
    public void verifyMDGImportErrorMessage() {

        WebElement errorMessage = WaitUtils.waitUntilVisible(By.xpath(
                "//h4[contains(normalize-space(.), 'The import of') and " +
                        "contains(normalize-space(.), 'has failed due to missing base stereotypes in Prolaborate.')]"));

        assertTrue(errorMessage.isDisplayed(), "MDG import error message is not displayed");

        assertTrue(errorMessage.getText().contains(
                        "The import of Inherit MDG has failed due to missing base stereotypes in Prolaborate."),
                "MDG import error message text does not match");

        WebElement missingBaseLanguage = WaitUtils.waitUntilVisible(
                By.xpath("//h4[contains(normalize-space(.), 'The import of')]" +
                        "/ancestor::div[contains(@class,'flex-grow-1')]//ol/li"));

        assertEquals(missingBaseLanguage.getText().trim(), "ArchiMate3",
                "Missing base modeling language does not match");
    }

    @Then("^Status should be displayed (Active|Inactive) in table for MDG \"([^\"]*)\"$")
    public void StatusShouldBeDisplayedInTableForMDG(String expectedStatus, String mdgName) {
        waitForAppReady();
        waitForCommonLoader();

        int statusColumnIndex = TableUtil.getColumnIndex("Status");

        WebElement mdgRow = getDriver().findElement(
                By.xpath("//tr[.//span[normalize-space()='" + mdgName + "']]"));

        WebElement statusCell = mdgRow.findElement(By.xpath("./td[" + statusColumnIndex + "]"));

        WebElement statusLabel = statusCell.findElement(By.cssSelector("app-datatables-status-label label"));

        String actualStatus = statusLabel.getText().trim();

        assertEquals(actualStatus, expectedStatus, "Status is not shown properly\n--->TestCase Fail<---");

    }

    @Then("The {string} group should not be displayed in the form")
    public void verifyGroupIsNotDisplayed(String groupName) {
        List<WebElement> groups = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-group-name-input-']")
        );

        WebElement group = groups.stream()
                .filter(element -> groupName.equals(
                        element.getDomProperty("value")))
                .findFirst()
                .orElse(null);

        if (group != null) {
            WebElement groupContainer = group.findElement(
                    By.xpath("./ancestor::div[contains(@class,'border') " +
                            "and contains(@class,'mb-2')][1]")
            );

            assertFalse(groupContainer.isDisplayed(), "The group should not be displayed: " + groupName);
        }
    }

    @Then("Attributes page should contain only")
    public void verifyAttributesPageContainsOnly(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expectedGroups = dataTable.asList(String.class);

        List<String> actualGroups = getDriver()
                .findElements(By.xpath("//app-element-view-page//h4"))
                .stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .toList();

        assertEquals(actualGroups.size(), expectedGroups.size(),
                "Unexpected number of attribute groups. Actual: " + actualGroups);

        assertEqualsNoOrder(expectedGroups, actualGroups, "Attribute groups do not match the expected groups");
    }

    @Then("Attribute {string} should be listed under {string} in Element Overview Page")
    public void verifyAttributeIsListedInElementOverviewPage(String attributeName, String attributeGroupName) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> attributes = getDriver()
                .findElements(By.xpath(
                        "//h4[normalize-space()='" + attributeGroupName + "']/following-sibling::table//label"))
                .stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .toList();

        assertTrue(attributes.contains(attributeName),
                "Attribute '" + attributeName + "' is not listed in the Attribute window");
    }

    @Then("Attribute {string} should not be listed in Element Overview Page")
    public void verifyAttributeIsNotListedInElementOverviewPage(String attributeName) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> attributes = getDriver()
                .findElements(By.xpath(
                        "//table//label"))
                .stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .toList();

        assertFalse(attributes.contains(attributeName),
                "Attribute '" + attributeName + "' is still listed in the Attribute window");
    }

    @Then("Only Basic Attributes group should have its delete button disabled")
    public void verifyAttributeGroupDeleteButtons() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> groupNameInputs = getDriver().findElements(
                By.xpath("//tr[.//input[contains(@data-test,'mdgprofile-group-name-input')]]"));

        assertFalse(groupNameInputs.isEmpty(), "No attribute groups found");

        boolean basicAttributesFound = false;

        for (WebElement groupNameInput : groupNameInputs) {
            String groupName = Objects.requireNonNull(groupNameInput.findElement(
                            By.cssSelector("input[data-test^='mdgprofile-group-name-input-']"))
                    .getDomProperty("value")).trim();

            WebElement deleteButton = groupNameInput.findElement(By.xpath(
                    "./td[.//button[contains(@data-test,'mdgprofile-group-delete-button')]]"));

            WebElement container = getDriver().findElement(By.cssSelector("div.group-container"));

            WebElement appButton = deleteButton.findElement(By.cssSelector("app-button"));

            String buttonClass = appButton.getAttribute("class");

            boolean isDisabled = buttonClass != null && buttonClass.contains("disable-wrap");

            if (isDisabled) {
                System.out.println("Disabled group: " + groupName);

                assertEquals(groupName, "Basic Attributes",
                        "Delete button is disabled for unexpected group: " + groupName);

                basicAttributesFound = true;
            } else {
                assertNotEquals(groupName, "Basic Attributes",
                        "Basic Attributes delete button should be disabled");

                System.out.println("Enabled group found: " + groupName);

                ActionUtils.scrollWithinContainer(container, deleteButton);
                deleteButton.click();
                waitForCommonLoader();
            }
        }

        assertTrue(basicAttributesFound, "Basic Attributes group delete button was not disabled");
    }

    @Then("only Basic Attributes group should remain")
    public void verifyOnlyBasicAttributesGroupRemains() {
        waitForAppReady();

        List<WebElement> groupNameInputs = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-group-name-input-']")
        );

        List<String> actualGroups = groupNameInputs.stream()
                .map(element -> Objects.requireNonNull(element.getDomProperty("value")).trim())
                .toList();

        assertEquals(
                List.of("Basic Attributes"),
                actualGroups,
                "Only Basic Attributes group should remain after deleting all removable groups. Actual groups: "
                        + actualGroups
        );
    }

    @And("User update the Attributes group name label text of {string} to {string}")
    public void userUpdateTheAttributesGroupNameLabelTextOfTo(String currentText, String needToChange) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> groupNameLabels = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-group-name-input-']")
        );
        WebElement groupName = groupNameLabels.stream()
                .filter(row -> currentText.equals(
                        row.getAttribute("value")))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Form Designer group not found: " + currentText
                ));
        groupName.clear();
        groupName.sendKeys(needToChange);
    }

    @And("User update the Attributes group name help text of {string} to {string}")
    public void userUpdateTheAttributesGroupNameHelpTextOfTo(String currentText, String needToChange) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> groupHelpText = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-group-help-input-']")
        );
        WebElement helpText = groupHelpText.stream()
                .filter(row -> currentText.equals(
                        row.getAttribute("value")))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Form Designer group not found: " + currentText
                ));
        helpText.clear();
        helpText.sendKeys(needToChange);
    }

    @And("User update the Attribute name label text of {string} to {string}")
    public void userUpdateTheAttributeNameLabelTextOfTo(String currentText, String needToChange) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> nameLabels = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-prop-label-input-']")
        );
        WebElement name = nameLabels.stream()
                .filter(row -> currentText.equals(
                        row.getAttribute("value")))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Form Designer Attribute Name not found: " + currentText
                ));
        name.clear();
        name.sendKeys(needToChange);
    }

    @And("User update the Attribute name help text of {string} to {string}")
    public void userUpdateTheAttributeNameHelpTextOfTo(String currentText, String needToChange) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> nameHelpText = getDriver().findElements(
                By.cssSelector("input[data-test^='mdgprofile-prop-help-input-']")
        );
        WebElement helpText = nameHelpText.stream()
                .filter(row -> currentText.equals(
                        row.getAttribute("value")))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Form Designer group not found: " + currentText
                ));
        helpText.clear();
        helpText.sendKeys(needToChange);
    }

    @Then("Modeling Languages table should list only:")
    public void modelingLanguagesTableShouldListOnly(DataTable table) {
        List<String> expected = table.asList();

        waitForCommonLoader();

        List<String> actual = new ArrayList<>();
        List<WebElement> mdgNames = getDriver().findElements(By.xpath("//td[1]//a//span[text()]"));
        for (WebElement mdgName : mdgNames) {
            actual.add(mdgName.getText());
        }

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "MDG '" + name + "' is not listed. Listed: " + actual);
        }
    }

    @And("User enter MDG description {string}")
    public void userEnterMDGDescription(String description) {
        WaitUtils.waitUntilVisible(By.cssSelector("textarea[data-test='modlang-description-textarea']")).clear();
        getDriver().findElement(
                By.cssSelector("textarea[data-test='modlang-description-textarea']")).sendKeys(description);
    }

    @When("User clicks {string} column value for Modeling Language {string}")
    public void userClicksColumnValueForModelingLanguage(String columnName, String modelingLanguageName) {
        // Find the row matching the Modeling Language Name
        By rowLocator = By.xpath(
                "//table[.//th[normalize-space()='Modeling Language Name']]" +
                        "//tr[td[1]//a[normalize-space()='" + modelingLanguageName + "']]");

        WebElement row = waitUntilVisible(rowLocator);

        if (columnName.equalsIgnoreCase("Modeling Language Name")) {

            WebElement target = row.findElement(
                    By.xpath("./td[1]//a"));

            ActionUtils.scroll(rowLocator);
            waitForClickable(target).click();
            return;
        }

        // Find the column position using its header text
        By headerLocator = By.xpath(
                "//table[.//th[normalize-space()='Modeling Language Name']]" +
                        "//thead//th[.//*[normalize-space()='" + columnName + "']" +
                        " or normalize-space()='" + columnName + "']");

        WebElement header = getDriver().findElement(headerLocator);

        int columnIndex = getDriver().findElements(
                        By.xpath("//table[.//th[normalize-space()='Modeling Language Name']]//thead//th"))
                .indexOf(header) + 1;

        // Click the link in the matching row and column
        By valueLocator = By.xpath(
                "./td[" + columnIndex + "]//a");

        WebElement value = row.findElement(valueLocator);

        ActionUtils.scroll(rowLocator);
        waitForClickable(value).click();
    }

    @Then("User should be redirected to the MDG Profiles page {string}")
    public void verifyProfilesPage(String mdgName) {
        WebElement pageHeading = WaitUtils.waitUntilVisible(
                By.xpath("//span[@role='heading' and normalize-space()='" + mdgName + " - Profiles']")
        );

        assertTrue(pageHeading.isDisplayed(), "Navigation to the - Profiles page failed");

        WebElement profileTableHeader = WaitUtils.waitUntilVisible(
                By.xpath("//table//th[.//span[normalize-space()='Profile Name']]")
        );

        assertTrue(profileTableHeader.isDisplayed(),
                "Profiles table should be displayed after navigation");
    }

    @Then("The {string} should be listed under the {string} section in the Available Properties Panel")
    public void verifyCustomPropertyDisplayed(String propertyName, String sectionName) {

        waitForAppReady();
        waitForCommonLoader();

        By customPropertiesLocator = By.xpath(
                "//app-collapse[.//span[normalize-space(text())='" + sectionName + "']]");

        WebElement customProperties =
                getDriver().findElement(customPropertiesLocator);

        By propertyLocator = By.xpath(
                ".//span[normalize-space(text())='" + propertyName + "']");
        boolean property = customProperties.findElements(propertyLocator)
                .stream()
                .anyMatch(WebElement::isDisplayed);
        assertTrue(property,
                "Custom Property '" + propertyName + "' is not displayed under Custom Properties");
    }

    @Then("The {string} should not be listed under the {string} section in the Available Properties Panel")
    public void verifyCustomPropertyShouldNotDisplayed(String propertyName, String sectionName) {

        waitForAppReady();
        waitForCommonLoader();

        By customPropertiesLocator = By.xpath(
                "//app-collapse[.//span[normalize-space(text())='" + sectionName + "']]");

        WebElement customProperties =
                getDriver().findElement(customPropertiesLocator);

        By propertyLocator = By.xpath(
                ".//span[normalize-space(text())='" + propertyName + "']");
        boolean property = customProperties.findElements(propertyLocator)
                .stream()
                .anyMatch(WebElement::isDisplayed);
        assertFalse(property,
                "Custom Property '" + propertyName + "' is displayed under Custom Properties");
    }

    @And("User drag and drop the custom property {string} into {string}")
    public void dragAndDropCustomProperty(String propertyName, String groupName) {
        waitForAppReady();
        waitForCommonLoader();
        sleep();

        By sourceLocator = By.xpath(
                "//app-collapse[.//span[normalize-space(.)='Custom Properties']]" +
                        "//div[@draggable='true'][.//span[normalize-space(.)='"
                        + propertyName + "']]");

        List<WebElement> groupInputs = getDriver().findElements(By.xpath("//input[@placeholder='Group Name']"));

        WebElement groupInput = groupInputs.stream()
                .filter(input -> groupName.equals(
                        Objects.requireNonNull(input.getDomProperty("value")).trim()))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Group not found: " + groupName));

        // Get the unique identifier of the matching group
        String groupTestId = groupInput.getAttribute("data-test-id");

        // Build the target as a By locator
        By targetLocator = By.xpath(
                "//div[@draggable='true' and " +
                        ".//input[@data-test-id='" + groupTestId + "']]" +
                        "//div[contains(@class,'group-body')]"
        );

        // Pass the By locator to your common drag-and-drop method

        System.out.println("========== DRAG AND DROP DEBUG ==========");

        System.out.println("Property Name: " + propertyName);
        System.out.println("Group Name: " + groupName);
        System.out.println("Group Test ID: " + groupTestId);

        System.out.println("Source Count: "
                + getDriver().findElements(sourceLocator).size());

        System.out.println("Target Count: "
                + getDriver().findElements(targetLocator).size());

        System.out.println("=========================================");
        ActionUtils.dragAndDrop(sourceLocator, targetLocator, true);
    }

    @Then("The property {string} should be displayed under the {string} group in Form Designer Configuration Panel")
    public void verifyPropertyIsDisplayedUnderGroup(String propertyName, String groupName) {
        verifyPropertyVisibilityUnderGroup(propertyName, groupName, true);
    }

    @Then("The property {string} should not be displayed under the {string} group in Form Designer Configuration Panel")
    public void verifyPropertyIsNotDisplayedUnderGroup(String propertyName, String groupName) {
        verifyPropertyVisibilityUnderGroup(propertyName, groupName, false);
    }

    private void verifyPropertyVisibilityUnderGroup(String propertyName, String groupName, boolean shouldBeDisplayed) {

        waitForAppReady();
        waitForCommonLoader();

        // Find all group name inputs
        By groupInputLocator = By.xpath("//input[@placeholder='Group Name']");

        List<WebElement> groupInputs = getDriver().findElements(groupInputLocator);

        // Find the requested group using its live input value
        WebElement groupInput = groupInputs.stream()
                .filter(input -> {
                    String value = input.getDomProperty("value");
                    return value != null && groupName.equals(value.trim());
                })
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Group not found: " + groupName
                ));

        // Get the unique ID of the matching group input
        String groupTestId = groupInput.getAttribute("data-test-id");

        // Locate the property only inside the selected group
        By propertyLocator = By.xpath(
                "//div[./table//input[@data-test-id='" + groupTestId + "']]" +
                        "/following-sibling::div[contains(@class,'group-body')]" +
                        "//div[normalize-space(text())='" + propertyName + "']"
        );

        // Find matching property elements
        List<WebElement> properties = getDriver().findElements(propertyLocator);

        boolean isDisplayed = properties.stream()
                .anyMatch(WebElement::isDisplayed);

        // Validate expected visibility
        assertEquals(isDisplayed, shouldBeDisplayed,
                "Property '" + propertyName + "' " +
                        (shouldBeDisplayed ? "is not displayed" : "is still displayed") +
                        " under group '" + groupName + "'");
    }

    @And("User clicks the add button for {string} property in property window")
    public void userClicksTheAddButtonForProperty(String propertyName) {
        waitForAppReady();
        waitForCommonLoader();

        By plusIcon = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]" +
                        "/following-sibling::div//button[@aria-label='Add New']");
        ActionUtils.scroll(plusIcon);
        waitForClickable(plusIcon).click();

    }

    @And("User clicks the delete button for {string} integration property")
    public void userClicksTheDeleteButtonForIntegrationProperty(String propertyName) {
        waitForAppReady();
        waitForCommonLoader();

        By plusIcon = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]" +
                        "/following-sibling::div//button[@aria-label='Remove All']");
        ActionUtils.scroll(plusIcon);
        waitForClickable(plusIcon).click();

    }

    @Then("Jira project items popup should be displayed for:")
    public void jiraProjectItemsPopupShouldBeDisplayedFor(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        Map<String, String> data = table.asMaps(String.class, String.class).get(0);

        String attributeName = data.get("Attribute Name");
        String integrationProperty = data.get("Integration Property");
        String application = data.get("Application");

        String expectedHeader = attributeName + " - "
                + integrationProperty + " - Add Links - " + application;

        By header = By.xpath("//ngb-modal-window//h4");

        String actualHeader = waitUntilVisible(header).getText().trim();

        assertEquals(actualHeader, expectedHeader, "Jira project items popup header mismatch.");
    }

    @When("^User (selects|unselects) the following Jira items:$")
    public void userSelectsTheFollowingJiraItems(String action, DataTable table) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> items = table.asList(String.class);

        for (String itemName : items) {

            By rowLocator = By.xpath(
                    "//ngb-modal-window//tr[./td[normalize-space()='" + itemName + "']]");

            WebElement row = waitUntilVisible(rowLocator);

            WebElement checkBox = row.findElement(
                    By.xpath(".//td//input[@data-test='prolIntegrationList-row-checkbox']"));

            boolean shouldSelect = action.equalsIgnoreCase("selects");

            if (checkBox.isSelected() != shouldSelect) checkBox.click();
        }
    }

    @Then("Jira project items should be displayed under Integration property {string}")
    public void jiraProjectItemsShouldBeDisplayedUnderIntegrationProperty(String propertyName, DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        sleep();
        List<String> expectedItems = table.asList(String.class);

        By propertySection = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]");

        WebElement property = waitUntilVisible(propertySection);

        List<WebElement> actualItems = property.findElements(
                By.xpath("./following-sibling::div//td/a"));

        List<String> actualItemNames = actualItems.stream()
                .map(item -> item.getText().trim())
                .toList();

        assertTrue(actualItemNames.containsAll(expectedItems),
                "Expected Jira items " + expectedItems
                        + " were not found under Integration property " + propertyName
                        + ". Actual items: " + actualItemNames);
    }

    @Then("Jira project items should be empty under Integration property {string}")
    public void jiraProjectItemsShouldBeEmptyUnderIntegrationProperty(String propertyName) {

        waitForAppReady();
        waitForCommonLoader();

        By propertySection = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]");

        WebElement property = waitUntilVisible(propertySection);

        List<WebElement> actualItems = property.findElements(
                By.xpath("./following-sibling::div//td/a"));

        List<String> actualItemNames = actualItems.stream()
                .map(item -> item.getText().trim())
                .filter(item -> !item.isEmpty())
                .toList();

        assertTrue(actualItemNames.isEmpty(),
                "Expected no Jira items under Integration property " + propertyName
                        + ", but found: " + actualItemNames);
    }

    @Then("Add button should not be displayed for property in property window {string}")
    public void addButtonShouldNotBeDisplayedForIntegrationProperty(String propertyName) {

        waitForAppReady();
        waitForCommonLoader();

        By plusIcon = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]" +
                        "/following-sibling::div//button[@aria-label='Add New']"
        );

        List<WebElement> addButtons = getDriver().findElements(plusIcon);

        assertTrue(addButtons.isEmpty() || addButtons.stream().noneMatch(WebElement::isDisplayed),
                "Add button is displayed for integration property: " + propertyName
        );
    }

    @Then("Attribute {string} should be displayed under {string} in Properties window")
    public void attributeShouldBeDisplayedUnderInPropertiesWindow(String propertyName, String attributeGroupName) {
        verifyPropertyVisibilityUnderGroupInPropertyWindow(propertyName, attributeGroupName, true);
    }

    @Then("Attribute {string} should not be displayed under {string} in Properties window")
    public void attributeShouldNotBeDisplayedUnderInPropertiesWindow(String propertyName, String attributeGroupName) {
        verifyPropertyVisibilityUnderGroupInPropertyWindow(propertyName, attributeGroupName, false);
    }

    private void verifyPropertyVisibilityUnderGroupInPropertyWindow(
            String propertyName, String groupName, boolean expectedVisibility) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> attributes = getDriver()
                .findElements(By.xpath(
                        "//app-property-window//h4[normalize-space()='" + groupName + "']" +
                                "//following-sibling::div[1]//div[./label]"))
                .stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .toList();

        assertEquals(
                attributes.contains(propertyName),
                expectedVisibility,
                "Attribute '" + propertyName + "' visibility validation failed under group '"
                        + groupName + "'. Expected visibility: " + expectedVisibility
        );
    }


    @Then("Dropdown {string} in property window should displayed {string} value")
    public void dropdownInPropertyWindowShouldDisplayedValue(String propertyName, String value) {
        waitForAppReady();
        By dropdownLocator = By.xpath(
                "//app-property-window//div[contains(@class,'mb-1') " +
                        "and .//label[.//span[normalize-space()='" + propertyName + "'] " +
                        "or normalize-space()='" + propertyName + "']]");
        WebElement dropdown = waitUntilVisible(dropdownLocator);
        WebElement actualValue = dropdown.findElement(By.xpath(
                "./child::div[.//div[contains(@class,'ng-value')]]//span[text()]"));
        assertEquals(actualValue.getText(), value);
    }

    @Then("Property {string} value should be shown {string} in property window read only mode")
    public void propertyValueShouldBeShownInPropertyWindow(String propertyName, String expectedValue) {
        waitForAppReady();
        By value = By.xpath(
                "//app-property-window//div[.//span[normalize-space()='" + propertyName + "'] " +
                        "or normalize-space()='" + propertyName + "']//following-sibling::div//p[text()]");
        String text = waitUntilVisible(value).getText();
        assertEquals(text, expectedValue);
    }

    @And("Upload the exported properties file {string}")
    public void uploadTheExportedPropertiesFile(String fileName) {

        String filePath = ConfigReader.get("testResourcesPath") + fileName;

        FileUtil.chooseFile(By.cssSelector("input[type='file']"), filePath);

    }

    @And("Upload the downloaded properties file {string}")
    public void uploadTheDownloadedPropertiesFile(String fileName) {

        String filePath = ConfigReader.get("downloadPath") + fileName;

        FileUtil.chooseFile(By.cssSelector("input[type='file']"), filePath);

    }

    @And("User rename the downloaded file {string} to {string}")
    public void userRenameTheDownloadedFile(String oldFileName, String newFileName) throws IOException {

        String downloadPath = ConfigReader.get("downloadPath");

        Path sourcePath = Paths.get(downloadPath, oldFileName);
        Path targetPath = Paths.get(downloadPath, newFileName);

        if (!Files.exists(sourcePath)) {
            throw new NoSuchFileException("Downloaded file not found: " + sourcePath);
        }

        Files.move(sourcePath, targetPath, StandardCopyOption.REPLACE_EXISTING);
    }

    @Then("^User should see the following fields in Connector Attributes page$")
    public void userShouldSeeConnectorAttributesFields(DataTable dataTable) {

        for (String fieldName : dataTable.asList()) {

            By field = By.xpath(
                    "//*[self::label or self::h3 or self::span]" +
                            "[normalize-space()='" + fieldName + "']"
            );

            assertTrue(getDriver().findElement(field).isDisplayed(), "Field is not displayed: " + fieldName);
        }
    }

    @Then("User searches {string} in {string} dropdown and verifies matching suggestions")
    public void userSearchesAndVerifiesMatchingSuggestions(String keyword, String fieldName) {
        waitForAppReady();
        waitForCommonLoader();

        By searchField = By.xpath("//label[normalize-space()='" + fieldName + "']" +
                "/following::app-select[1]//input[@type='text']");

        WebElement element = waitUntilVisible(searchField);
        element.click();
        element.clear();
        element.sendKeys(keyword);

        By suggestionsLocator = By.xpath("//ng-dropdown-panel//div[contains(@class,'ng-option') and @role='option']");

        waitUntilVisible(suggestionsLocator);

        List<WebElement> suggestions = getDriver().findElements(suggestionsLocator);

        assertFalse(suggestions.isEmpty(), "No matching suggestions displayed for: " + keyword);

        for (WebElement suggestion : suggestions) {
            String actualText = suggestion.getText().trim();

            assertTrue(actualText.toLowerCase().contains(keyword.toLowerCase()),
                    "Unexpected suggestion: " + actualText);
        }
    }

    @Then("User validates the following traceability relationships")
    public void validateTraceabilityRelationships(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        sleep(5000);
        List<Map<String, String>> relationships =
                dataTable.asMaps(String.class, String.class);

        // Validate current artifact name from Basic Attributes
        By sourceLocator = By.xpath(
                "//h4[normalize-space()='Basic Attributes']" +
                        "/following-sibling::table//tr[td/label[normalize-space()='Name']]/td[2]"
        );

        String actualElement = getDriver().findElement(sourceLocator).getText().trim();

        // Locate Traceability table
        By traceabilityRows = By.xpath(
                "//h4[normalize-space()='Traceability']" +
                        "/following-sibling::app-show-more//table" +
                        "//tr/td[contains(@class,'w-100')]"
        );

        List<WebElement> rows = getDriver().findElements(traceabilityRows);

        assertFalse(rows.isEmpty(), "No traceability relationships found");

        for (Map<String, String> relationship : relationships) {

            String source = relationship.get("Source");
            String target = relationship.get("Target");
            String connectorProperty = relationship.get("Connector Property");
            String direction = relationship.get("Direction");

            // Determine which element should be displayed on the current page
            String expectedCurrentElement =
                    direction.equalsIgnoreCase("from") ? target : source;

            assertEquals(actualElement, expectedCurrentElement,
                    "Current artifact element mismatch");

            // Determine which element should be present in the traceability row
            String expectedRelatedElement =
                    direction.equalsIgnoreCase("from") ? source : target;

            boolean relationshipFound = rows.stream().anyMatch(row -> {

                List<WebElement> connector = row.findElements(
                        By.xpath(".//a[normalize-space()='" + connectorProperty + "']")
                );

                List<WebElement> relatedElements = row.findElements(
                        By.xpath(".//a[normalize-space()='" + expectedRelatedElement + "']")
                );

                List<WebElement> directions = row.findElements(
                        By.xpath(".//span[normalize-space()='" + direction + "']")
                );

                return !connector.isEmpty()
                        && !relatedElements.isEmpty()
                        && !directions.isEmpty();
            });

            assertTrue(relationshipFound,
                    "Traceability relationship not found: Source = " + source
                            + ", Connector Property = " + connectorProperty
                            + ", Target = " + target
                            + ", Direction = " + direction);
        }
    }

    @And("User clicks the remove button for {string} connector property in property window")
    public void userClicksTheRemoveButtonForConnectorProperty(String propertyName) {
        waitForAppReady();
        waitForCommonLoader();

        By removeIcon = By.xpath("//app-mdg-connector-list" +
                "//tr[.//a[contains(text(),'" + propertyName + "')]]//app-button-clear//button");
        ActionUtils.scroll(removeIcon);
        waitForClickable(removeIcon).click();

    }

    @Then("Connected items should be displayed under Connector property {string}")
    public void connectedItemsItemsShouldBeDisplayedUnderConnectorProperty(String propertyName, DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        sleep();
        List<String> expectedItems = table.asList(String.class);

        By propertySection = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]");

        WebElement property = waitUntilVisible(propertySection);

        List<WebElement> actualItems = property.findElements(
                By.xpath("./following-sibling::div//td/a"));

        List<String> actualItemNames = actualItems.stream()
                .map(item -> item.getText().trim())
                .toList();

        assertTrue(actualItemNames.containsAll(expectedItems),
                "Expected Jira items " + expectedItems
                        + " were not found under Integration property " + propertyName
                        + ". Actual items: " + actualItemNames);
    }

    @Then("Connected items should be empty under Connector property {string}")
    public void connectedItemsShouldBeEmptyUnderConnectorProperty(String propertyName) {

        waitForAppReady();
        waitForCommonLoader();

        By propertySection = By.xpath(
                "//app-property-window//div[./label[normalize-space()='" + propertyName + "']]");

        WebElement property = waitUntilVisible(propertySection);

        List<WebElement> actualItems = property.findElements(
                By.xpath("./following-sibling::div//td/a"));

        List<String> actualItemNames = actualItems.stream()
                .map(item -> item.getText().trim())
                .filter(item -> !item.isEmpty())
                .toList();

        assertTrue(actualItemNames.isEmpty(),
                "Expected no Jira items under Integration property " + propertyName
                        + ", but found: " + actualItemNames);
    }

    @Then("^User validates the following relationships in Traceability panel$")
    public void validateTraceabilityPanelRelationships(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> relationships = dataTable.asMaps(String.class, String.class);

        WebElement traceabilityPanel = getDriver().findElement(By.cssSelector("app-property-traceability-section"));

        assertTrue(traceabilityPanel.isDisplayed(), "Traceability panel is not displayed");

        assertEquals(traceabilityPanel.findElement(By.cssSelector("h4")).getText().trim(),
                "Traceability",
                "Traceability heading mismatch"
        );

        List<WebElement> rows = traceabilityPanel.findElements(By.cssSelector(".traceability table tr"));

        assertFalse(rows.isEmpty(), "No traceability relationships found in panel");

        for (Map<String, String> relationship : relationships) {

            String connectorProperty = relationship.get("Connector Property");
            String direction = relationship.get("Direction");
            String relatedElement = relationship.get("Related Element");

            boolean relationshipFound = rows.stream().anyMatch(row -> {

                String rowText = row.getText();

                List<WebElement> connector = row.findElements(
                        By.xpath(".//a[normalize-space()='" +
                                connectorProperty + "']")
                );

                List<WebElement> relatedElements = row.findElements(
                        By.xpath(".//a[normalize-space()='" +
                                relatedElement + "']")
                );

                List<WebElement> directions = row.findElements(
                        By.xpath(".//span[contains(normalize-space(),'" +
                                direction + "')]")
                );

                return !connector.isEmpty()
                        && !relatedElements.isEmpty()
                        && !directions.isEmpty();
            });

            assertTrue(relationshipFound,
                    "Traceability relationship not found: Connector Property = "
                            + connectorProperty
                            + ", Direction = " + direction
                            + ", Related Element = " + relatedElement);
        }
    }

    @Then("^User should see \"([^\"]*)\" message in Traceability panel$")
    public void validateNoTraceabilityMessage(String expectedMessage) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement traceabilityPanel =
                getDriver().findElement(By.cssSelector("app-property-traceability-section"));

        assertTrue(traceabilityPanel.isDisplayed(),
                "Traceability panel is not displayed");

        WebElement message = traceabilityPanel.findElement(
                By.xpath(".//*[normalize-space()='" + expectedMessage + "']")
        );

        assertTrue(message.isDisplayed(),
                "Expected message is not displayed: " + expectedMessage);

        List<WebElement> rows = traceabilityPanel.findElements(
                By.cssSelector(".traceability table tr")
        );

        assertTrue(rows.isEmpty(),
                "Traceability relationships are still displayed");
    }

    @Then("User validates element icons in search results")
    public void validateElementIconsInSearchResults(DataTable dataTable) {

        List<Map<String, String>> elements = dataTable.asMaps(String.class, String.class);

        for (Map<String, String> element : elements) {

            String elementName = element.get("ElementName");
            String baseType = element.get("BaseType");
            boolean expectedIcon = Boolean.parseBoolean(element.get("ExpectedIcon"));

            By rowLocator = By.xpath(
                    "//p-table[@data-tablename='repositorySearchResultTable']" +
                            "//tr[.//app-datatables-name//span[normalize-space()='" + elementName + "']]"
            );

            WebElement row = waitUntilVisible(rowLocator);

            List<WebElement> icons = row.findElements(
                    By.cssSelector("app-datatables-name i.pbicon")
            );

            if (expectedIcon) {

                assertFalse(icons.isEmpty(),
                        "Icon is missing for element: " + elementName);

                WebElement icon = icons.get(0);

                assertTrue(icon.isDisplayed(),
                        "Icon is not displayed for element: " + elementName);

                String expectedIconClass = "pbicon-UML_" + baseType;
                String actualIconClass = icon.getAttribute("class");

                assert actualIconClass != null;
                assertTrue(actualIconClass.contains(expectedIconClass),
                        "Incorrect icon for element: " + elementName
                                + ". Expected: " + expectedIconClass
                                + ", Actual: " + actualIconClass);

            } else {

                assertTrue(icons.isEmpty(),
                        "Icon should not be displayed for element: " + elementName);
            }
        }
    }

    @Then("All artifacts inside descendant packages {string} should be enabled and all diagrams should be disabled")
    public void validateDescendantArtifactsAndDiagrams(String packageName) {

        System.out.println("\n========== DESCENDANT TREE VALIDATION ==========");

        WebElement modal = getDriver().findElement(By.xpath("//ngb-modal-window"));
        WebElement selectedPackage = modal.findElement(
                By.xpath(".//li[@role='treeitem' and @aria-label='" + packageName + "']")
        );

        // 1. Validate selected package descendants
        validateTreeNode(selectedPackage);

        System.out.println("========== VALIDATION COMPLETED ==========\n");
    }

    private void validateTreeNode(WebElement parentNode) {

        List<WebElement> childNodes = parentNode.findElements(
                By.xpath("./ul[@role='group']/p-treenode/li[@role='treeitem']")
        );

        for (WebElement child : childNodes) {

            List<WebElement> icons = child.findElements(
                    By.cssSelector(".p-tree-node-icon")
            );

            if (icons.isEmpty()) {
                continue;
            }

            String iconClass = icons.get(0).getAttribute("class");
            String nodeName = child.getAttribute("aria-label");

            WebElement checkbox = child.findElement(
                    By.cssSelector("p-checkbox input[type='checkbox']")
            );

            boolean isEnabled = checkbox.isEnabled();

            if (iconClass.contains("Diagram")) {

                System.out.println(
                        "[DISABLED] Diagram  : " + nodeName
                );

                assertFalse(
                        isEnabled,
                        "Diagram should be disabled: " + nodeName
                );

            } else if (iconClass.contains("Package")) {

                System.out.println(
                        "[" + (isEnabled ? "ENABLED" : "DISABLED")
                                + "] Package  : " + nodeName
                );

                assertTrue(
                        isEnabled,
                        "Descendant package should be enabled: " + nodeName
                );

                expandPackageIfCollapsed(child);

                validateTreeNode(child);

            } else {

                System.out.println(
                        "[" + (isEnabled ? "ENABLED" : "DISABLED")
                                + "] Artifact : " + nodeName
                );

                assertTrue(
                        isEnabled,
                        "Artifact should be enabled: " + nodeName
                );
            }
        }
    }

    private void expandPackageIfCollapsed(WebElement packageNode) {

        String expanded = packageNode.getAttribute("aria-expanded");

        if ("false".equalsIgnoreCase(expanded)) {

            WebElement expandButton = packageNode.findElement(
                    By.cssSelector("button[data-pc-section='toggler']")
            );

            expandButton.click();
            waitUntil(() -> "true".equalsIgnoreCase(packageNode.getAttribute("aria-expanded")));
        }
    }

    @Then("User validates the following tree nodes state")
    public void user_validates_the_following_tree_nodes_state(DataTable dataTable) {

        waitForAppReady();
        waitForCommonLoader();
        sleep();

        WebElement modals = getDriver().findElement(By.xpath("//ngb-modal-window"));
        List<Map<String, String>> nodes = dataTable.asMaps();

        System.out.println("\n========== TREE NODE STATE VALIDATION ==========");

        for (Map<String, String> nodeData : nodes) {

            String nodeName = nodeData.get("Node Name");
            String expectedState = nodeData.get("Expected State");

            WebElement treeNode = modals.findElement(
                    By.xpath(".//li[@role='treeitem' and @aria-label='" + nodeName + "']"));

            WebElement checkbox = treeNode.findElement(
                    By.cssSelector("p-checkbox input[type='checkbox']")
            );

            boolean actualEnabled = checkbox.isEnabled();

            boolean expectedEnabled;

            if ("Enabled".equalsIgnoreCase(expectedState)) {
                expectedEnabled = true;
            } else if ("Disabled".equalsIgnoreCase(expectedState)) {
                expectedEnabled = false;
            } else {
                throw new IllegalArgumentException(
                        "Invalid expected state: " + expectedState
                );
            }

            System.out.println(
                    "[" + (actualEnabled ? "ENABLED" : "DISABLED")
                            + "] " + nodeName
                            + " | Expected: " + expectedState
            );

            assertEquals(
                    actualEnabled,
                    expectedEnabled,
                    "Incorrect checkbox state for node: " + nodeName
            );
        }

        System.out.println("========== TREE NODE STATE VALIDATION COMPLETED ==========\n");
    }

    @Then("User validates the following child nodes state")
    public void user_validates_the_following_child_nodes_state(DataTable dataTable) {

        List<Map<String, String>> nodes = dataTable.asMaps();

        WebElement modal = getDriver().findElement(By.xpath("//ngb-modal-window"));
        System.out.println("\n========== DIRECT CHILD NODE VALIDATION ==========");

        for (Map<String, String> nodeData : nodes) {

            String parentName = nodeData.get("Parent Node");
            String expectedState = nodeData.get("Expected State");

            WebElement parentNode = modal.findElement(
                    By.xpath(".//li[@role='treeitem' and @aria-label='"
                            + parentName + "']")
            );

            System.out.println("\nParent: " + parentName);

            // Validate only immediate children
            List<WebElement> childNodes = parentNode.findElements(
                    By.xpath("./ul[@role='group']/p-treenode/li[@role='treeitem']")
            );

            for (WebElement child : childNodes) {

                String childName = child.getAttribute("aria-label");

                WebElement checkbox = child.findElement(
                        By.cssSelector("p-checkbox input[type='checkbox']")
                );

                boolean actualEnabled = checkbox.isEnabled();

                boolean expectedEnabled =
                        "Enabled".equalsIgnoreCase(expectedState);

                if (!expectedEnabled && !"Disabled".equalsIgnoreCase(expectedState)) {
                    throw new IllegalArgumentException(
                            "Invalid expected state: " + expectedState
                    );
                }

                System.out.println(
                        "[" + (actualEnabled ? "ENABLED" : "DISABLED") + "] "
                                + childName + " | Expected: " + expectedState
                );

                assertEquals(
                        actualEnabled,
                        expectedEnabled,
                        "Incorrect checkbox state: " + childName
                );
            }
        }

        System.out.println("\n========== DIRECT CHILD VALIDATION COMPLETED ==========\n");
    }

    @Then("User validates element icons in connector {string}")
    public void validateElementIconsInConnector(String connectorName, DataTable dataTable) {

        waitForLoaderWithin(By.xpath("//app-property-window"));
        List<Map<String, String>> elements = dataTable.asMaps(String.class, String.class);

        for (Map<String, String> element : elements) {

            String elementName = element.get("ElementName");
            String baseType = element.get("BaseType");
            boolean expectedIcon = Boolean.parseBoolean(element.get("ExpectedIcon"));

            By rowLocator = By.xpath(
                    "//div[./div[normalize-space()='"+connectorName+"']]//app-mdg-connector-list" +
                            "//tr[.//a[normalize-space(translate(., ' ', ' '))='"+elementName+"']]"
            );

            WebElement row = waitUntilVisible(rowLocator);

            List<WebElement> icons = row.findElements(By.cssSelector("td i.pbicon"));

            if (expectedIcon) {

                assertFalse(icons.isEmpty(), "Icon is missing for element: " + elementName);

                WebElement icon = icons.get(0);

                assertTrue(icon.isDisplayed(), "Icon is not displayed for element: " + elementName);

                String expectedIconClass = "pbicon-UML_" + baseType;
                String actualIconClass = icon.getAttribute("class");

                assertTrue(actualIconClass != null &&
                                actualIconClass.contains(expectedIconClass),
                        "Incorrect icon for element: " + elementName
                                + ". Expected: " + expectedIconClass
                                + ", Actual: " + actualIconClass);
            } else {
                assertTrue(icons.isEmpty(), "Icon should not be displayed for element: " + elementName);
            }
        }
    }

    @Then("Form Designer property {string} should be hidden")
    public void verifyFormDesignerPropertyIsHidden(String propertyName) {

        waitForAppReady();

        By visibilityToggleLocator = By.cssSelector(
                "input[data-test^='mdgprofile-prop-visibility-toggle-'][data-test-id='"+propertyName+"']");
        WebElement visibilityToggle = getDriver().findElement(visibilityToggleLocator);
        assertFalse(visibilityToggle.isSelected(),
                "Expected property '" + propertyName + "' to be hidden, but its Show switch is enabled");
    }

    @And("User adds a new Form Designer group {string}")
    public void userAddsNewFormDesignerGroup(String groupName) {

        waitForAppReady();

        By groupInputsLocator = By.cssSelector("input[data-test^='mdgprofile-group-name-input-']");

        // Get existing group count
        int existingCount = getDriver().findElements(groupInputsLocator).size();

        // Click Add Group
        // Use your existing Add Group button locator here
        waitForClickable(By.cssSelector("button[data-test='mdgprofile-designer-addgroup-button']")).click();

        // Wait until a new group input is added
        waitUntil(() -> getDriver().findElements(groupInputsLocator).size() > existingCount);

        // Get the newly added input
        List<WebElement> groupInputs = getDriver().findElements(groupInputsLocator);

        WebElement newGroupInput = groupInputs.get(groupInputs.size() - 1);

        // Enter group name
        newGroupInput.clear();
        newGroupInput.sendKeys(groupName);
    }

    @Then("Following From Designer Groups should be shown:")
    public void followingFromDesignerGroupsShouldBeShown(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expectedGroup = dataTable.asList(String.class);

        List<String> actualGroup = getDriver()
                .findElements(By.cssSelector("input[data-test^='mdgprofile-group-name-input-']"))
                .stream()
                .map(element -> element.getDomProperty("value"))
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .toList();

        assertEquals(actualGroup.size(), expectedGroup.size(), "Group count mismatch.");

        assertTrue(actualGroup.containsAll(expectedGroup), "Group list mismatch.");
    }

    @Then("MDG Profile added success modal should be displayed for {string}")
    public void verifyModelingLanguageProfileSuccessModal(String modelingLanguageProfileName) {

        WebElement modal = WaitUtils.waitUntilVisible(By.cssSelector("ngb-modal-window[role='dialog']"));

        assertTrue(modal.isDisplayed(), "Success modal is not displayed");

        assertEquals(modal.findElement(By.cssSelector("span.text-success")).getText().trim(),
                "Profile created successfully!",
                "Success message does not match");

        assertEquals(modal.findElement(By.cssSelector("span.font-collaborate")).getText().trim(),
                modelingLanguageProfileName, "Modeling language Profile name does not match");

        assertTrue(modal.findElement(By.cssSelector("[data-test='mdgprofile-configure-stereotype-button']")).isDisplayed(),
                "Configure Stereotypes button is not displayed");
    }
}
