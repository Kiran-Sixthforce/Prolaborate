package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.SectionSteps;

import java.util.*;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class DesignerConfigurationSteps extends BaseSteps  {
    
    List<String> actualTypesForTwoPackage;

    private String getQueryFieldValue() {

        return waitUntilVisible(
                By.xpath("//textarea[@placeholder='Enter Query here']")
        ).getAttribute("value");
    }

    private List<String> getDropdownValues() {

        waitForCommonLoader();

        return getDriver()
                .findElements(By.xpath("//ng-dropdown-panel//span[text()] | " +
                        "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//a"))
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .sorted()
                .toList();
    }

    private List<String> getSelectedValues(String fieldName) {

        By values = By.xpath(
                "//label/span[text()='" + fieldName + "']" +
                        "//following::ng-select[1]" +
                        "/div//span[contains(@class,'select-option-label')]"
        );

        return getDriver().findElements(values).stream()
                .map(WebElement::getText)
                .map(String::trim)
                .sorted()
                .toList();
    }

// following ADDED BY SARAVANAN

    private List<String> getAllDropdownValuesWithScroll() {

        waitForCommonLoader();

        By scrollLocator = By.xpath(
                "//ng-dropdown-panel//div[@role='listbox' and contains(@class,'scroll-host')]"
        );

        By optionLocator = By.xpath(
                "//ng-dropdown-panel//div[@role='option']//span[contains(@class,'select-option-label')]"
        );

        WebElement scrollHost = getDriver().findElement(scrollLocator);

        JavascriptExecutor js = (JavascriptExecutor) getDriver();

        Set<String> values = new TreeSet<>();

        try {
            for (int i = 0; i < 100; i++) {

                getDriver().findElements(optionLocator)
                        .stream()
                        .map(WebElement::getText)
                        .map(String::trim)
                        .filter(text -> !text.isEmpty())
                        .forEach(values::add);

                Number scrollTop = (Number) js.executeScript(
                        "return arguments[0].scrollTop;", scrollHost);

                Number clientHeight = (Number) js.executeScript(
                        "return arguments[0].clientHeight;", scrollHost);

                Number scrollHeight = (Number) js.executeScript(
                        "return arguments[0].scrollHeight;", scrollHost);

                if (scrollTop.doubleValue() + clientHeight.doubleValue()
                        >= scrollHeight.doubleValue() - 1) {
                    break;
                }

                js.executeScript(
                        "arguments[0].scrollTop += arguments[0].clientHeight * 0.8;",
                        scrollHost
                );

                Thread.sleep(250);
            }

            getDriver().findElements(optionLocator)
                    .stream()
                    .map(WebElement::getText)
                    .map(String::trim)
                    .filter(text -> !text.isEmpty())
                    .forEach(values::add);

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Dropdown scrolling interrupted", e);
        }

        return values.stream().toList();
    }

    @Then("stereotype scroll dropdown should display following values:")
    public void stereotypeScrollDropdownShouldDisplayFollowingValues(DataTable table) {

        List<String> expected = table.asList().stream().sorted().toList();

        List<String> actual = getAllDropdownValuesWithScroll();

        assertEquals(actual, expected,
                "Virtual scroll dropdown values mismatch");
    }

    @Then("dropdown should display following values:")
    public void dropdownShouldDisplayFollowingValues(DataTable table) {

        List<String> expected =
                table.asList().stream().sorted().toList();

        List<String> actual = getDropdownValues();

        assertEquals(actual, expected,
                "Dropdown values mismatch");
    }

    @Then("{string} field should display following values:")
    public void fieldShouldDisplayFollowingValues(String fieldName, DataTable table) {

        List<String> expected =
                table.asList().stream().sorted().toList();

        List<String> actual = getSelectedValues(fieldName);

        assertEquals(actual, expected,
                "Display values mismatch");
    }

    @Then("Query entry field should be empty")
    public void queryEntryFieldShouldBeEmpty() {
        assertTrue(
                getQueryFieldValue().isEmpty(),
                "Query field is not empty"
        );
    }

    @Then("Query entry field should not be empty")
    public void queryEntryFieldShouldNotBeEmpty() {
        assertFalse(
                getQueryFieldValue().isEmpty(),
                "Query field is not empty"
        );
    }

    @Then("{string} toggle should be {string}")
    public void toggleShouldBe(String toggleId, String expectedState) {

        boolean actual =
                getDriver().findElement(By.id(toggleId)).isSelected();

        boolean expected =
                expectedState.equalsIgnoreCase("ON");

        assertEquals(actual, expected,
                "Toggle state mismatch");
    }

    @Then("Designer configuration page should be displayed")
    public void designerConfigurationPageShouldBeDisplayed() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> chartTypes = getDriver().findElements(By.xpath("//label[text()='Choose Chart Type']//following::p[text()]"));
        for (WebElement chartType : chartTypes) {
            chartType.click();
            int designerConfiguration = getDriver().findElements(By.xpath("(//div[contains(@class,'container-fluid')])[1]")).size();//designer configuration part
            if (designerConfiguration == 1) {
                boolean designerConfigurationSection = getDriver().findElement(By.xpath("(//div[contains(@class,'container-fluid')])[1]")).isDisplayed();
                System.out.println(chartType.getText() + " Designer configuration section is displayed : " + designerConfigurationSection);
                assertTrue(designerConfigurationSection, "Testcase Fail");
               
            }
        }
    }

    @Then("All packages should be shown based on section in source selection {string}")
    public void allPackagesShouldBeShownBasedOnSectionInSourceSelectionRow(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> packages = getDriver().findElements(By.xpath("//p-treenode//span[@class='p-tree-node-label' or @class='p-treenode-label']"));//packages
        ArrayList<String> sourceSelection = new ArrayList<>();
        for (WebElement webElement : packages) {
            sourceSelection.add(webElement.getText().trim());
        }
        System.out.println("Packages in Source Selection :" + sourceSelection);
        assertEquals(sourceSelection, SectionSteps.artifacts, "Testcase Fail");
    }

    @Then("Select all levels check-box should be checked all type of charts {string}")
    public void selectAllLevelsCheckBoxShouldBeCheckedAllTypeOfChartsRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> chartTypes = getDriver().findElements(By.xpath("//label[text()='Choose Chart Type']//following::p[text()]"));
        for (WebElement chartType : chartTypes) {
            chartType.click();
            boolean selectAllLevels = getDriver().findElement(By.id("0")).isSelected();
            System.out.println(chartType.getText() + " SELECT ALL LEVELS check-box checked : " + selectAllLevels);
            assertTrue(selectAllLevels, "Testcase Fail");
            
           
        }
    }

    @Then("Elements should be shown in under expanded package {string}")
    public void elementsShouldBeShownInUnderExpandedPackageRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementName = getDriver().findElement(By.xpath("//span[text()=' Module1 ']"));
        assertTrue(elementName.isDisplayed(), "Testcase Fail");
        
       
    }

    @Then("Diagram should not be shown in under expanded package {string}")
    public void diagramShouldNotBeShownInUnderExpandedPackageRow(String testCase) {
        sleep();
        System.out.println(testCase);
        int elementName = getDriver().findElements(By.xpath("(//div[@aria-label='New wlemen'])[2]")).size();
        boolean elementNotShown = elementName == 0;
        assertTrue(elementNotShown, "Testcase Fail");
        
       
    }

    @Then("Designer configuration section should be disable state for all chart types {string}")
    public void designerConfigurationSectionShouldBeDisableStateForAllChartTypesRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> chartTypes = getDriver().findElements(By.xpath("//label[text()='Choose Chart Type']//following::p[text()]"));
        for (WebElement chartType : chartTypes) {
            chartType.click();
            WebElement designerConfiguration = getDriver().findElement(By.xpath("//div[@class='designer-configuration']/div[2]"));//designer configuration part
            boolean designerConfigurationSection = Objects.requireNonNull(designerConfiguration.getAttribute("class")).contains("disable");
            System.out.println(chartType.getText() + " Designer configuration section is disabled : " + designerConfigurationSection);
            assertTrue(designerConfigurationSection, "Testcase Fail");
            
           
        }
    }

    @Then("Type drop-down should be shown based on selected two package with recursively")
    public void typeDropDownShouldBeShownBasedOnSelectedTwoPackageWithRecursively() {
        sleep();
        System.out.println("Two packages selected");
        List<WebElement> types = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        actualTypesForTwoPackage = new ArrayList<>();
        for (WebElement type : types) {
            actualTypesForTwoPackage.add(type.getText());
        }
        System.out.println("Actual type shown when two package selected : " + actualTypesForTwoPackage);
    }

    @And("User remove from {string} dropdown field {string}")
    public void userRemoveFromDropdownField(String dropdownName, String value) {
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='" + dropdownName + "']//following::ng-select[1]/div//span[text()='" + value + "']/parent::span/preceding-sibling::span")).click();
    }

    @Then("Removed type should not be shown in type field  {string}")
    public void removedTypeShouldNotBeShownInTypeFieldRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedTypeFieldValues = new ArrayList<>(List.of("Component"));
        List<WebElement> types = getDriver().findElements(By.xpath("//label/span[text()='Type']//following::ng-select[1]/div//span[contains(@class,'select-option-label')]"));
        List<String> actualTypeFieldValues = new ArrayList<>();
        for (WebElement type : types) {
            actualTypeFieldValues.add(type.getText());
        }
        System.out.println("Expected Values  : " + expectedTypeFieldValues);
        System.out.println("Actual Values    : " + actualTypeFieldValues);
        assertEquals(actualTypeFieldValues, expectedTypeFieldValues, "Testcase Fail");
        
       
    }

    @Then("Validate all basic properties in designer configuration loads all the attributes of the selected artifact {string}")
    public void validateAllBasicPropertiesInDesignerConfigurationLoadsAllTheAttributesOfTheSelectedArtifactRow(String testCase) {
        sleep();
        System.out.println(testCase);

        List<String> expectedAttributes = Arrays.asList("Alias", "Author", "Keywords", "CreatedDate", "Complexity", "ModifiedDate", "Name", "Phase", "Status", "Stereotype", "Version");
        List<String> actualAttributes = new ArrayList<>();

        List<String> propertyChoose = new ArrayList<>(Arrays.asList("Filter by Property", "Y-Axis *", "Group values in Y-axis [optional]", "X-Axis"));
        for (String property : propertyChoose) {
            System.out.println("Validating section : " + property);
            if (property.equals("X-Axis")) {
                getDriver().findElement(By.id("sum")).click();//sum redia button
            }
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][1]")).click();//select basic properties
            getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='Basic Properties']")).click();
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][2]")).click();//property attributes dropdown
            List<WebElement> attributesDropdown = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
            for (WebElement attribute : attributesDropdown) {
                actualAttributes.add(attribute.getText());
            }
            sort(actualAttributes);
            sort(expectedAttributes);
            System.out.println("Actual attributes: " + actualAttributes);
            assertEquals(actualAttributes, expectedAttributes, "Testcase Fail");
            actualAttributes.clear();
            
           
        }
    }

    @Then("Validate all Tagged Values in designer configuration loads based on selected type {string}")
    public void validateAllTaggedValuesInDesignerConfigurationLoadsBasedOnSelectedTypeRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedTaggedValues = Arrays.asList("ChartProperties", "Tag");
        List<String> actualTaggedValues = new ArrayList<>();
        List<String> propertyChoose = new ArrayList<>(Arrays.asList("Filter by Property", "Y-Axis *", "Group values in Y-axis [optional]", "X-Axis"));
        for (String property : propertyChoose) {
            System.out.println("Validating section : " + property);
            if (property.equals("X-Axis")) {
                getDriver().findElement(By.id("sum")).click();//summ redia button
            }
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][1]")).click();//select basic properties
            getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='Tagged Values']")).click();
            sleep();
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][2]")).click();//property attributes dropdown
            List<WebElement> TaggedValuesDropdown = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[contains(@class,'ng-dropdown-panel-items')]/div/div"));
            for (WebElement TaggedValues : TaggedValuesDropdown) {
                actualTaggedValues.add(TaggedValues.getText());
            }
            System.out.println("Actual TaggedValues: " + actualTaggedValues);
            assertEquals(actualTaggedValues, expectedTaggedValues, "Testcase Fail");
            actualTaggedValues.clear();
            
           
        }
    }

    @Then("Validate all Tagged Values in designer configuration loads based on selected Stereotype {string}")
    public void validateAllTaggedValuesInDesignerConfigurationLoadsBasedOnSelectedStereotypeRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedTaggedValues = List.of("ChartProperties");
        List<String> actualTaggedValues = new ArrayList<>();
        List<String> propertyChoose = new ArrayList<>(Arrays.asList("Filter by Property", "Y-Axis *", "Group values in Y-axis [optional]", "X-Axis"));
        for (String property : propertyChoose) {
            System.out.println("Validating section : " + property);
            if (property.equals("X-Axis")) {
                getDriver().findElement(By.id("sum")).click();//summ redia button
            }
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][1]")).click();//select basic properties
            getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='Tagged Values']")).click();
            sleep();
            getDriver().findElement(By.xpath("//label/span[text()='" + property + "']//following::span[@class='ng-arrow-wrapper'][2]")).click();//property attributes dropdown
            List<WebElement> TaggedValuesDropdown = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[contains(@class,'ng-dropdown-panel-items')]/div/div"));
            for (WebElement TaggedValues : TaggedValuesDropdown) {
                actualTaggedValues.add(TaggedValues.getText());
            }
            System.out.println("Actual TaggedValues: " + actualTaggedValues);
            assertEquals(actualTaggedValues, expectedTaggedValues, "Testcase Fail");
            actualTaggedValues.clear();
            
           
        }
    }

    @Then("Query Configuration page should be appeared {string}")
    public void queryConfigurationPageShouldBeAppearedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement queryConfigurationPage = getDriver().findElement(By.xpath("(//div[contains(@class,'query-configuration')])[1]"));
        System.out.println("Query configuration page Appeared : " + queryConfigurationPage.isDisplayed());
        assertTrue(queryConfigurationPage.isDisplayed(), "Testcase Fail");
        
       
    }

    @Then("Designer configuration modal dialog should be appeared {string}")
    public void designerConfigurationModalDialogShouldBeAppearedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement designerConfigurationModalDialog = getDriver().findElement(By.xpath("//app-confirmdialog"));
        assertTrue(designerConfigurationModalDialog.isDisplayed(), "Testcase Fail");//popup window shown
        String resetDescription = "Use Reset if the new selection has a different kind of data. The current configuration will be lost and data in dropdowns will be refreshed.";
        String retainDescription = "Use Retain if the data is the same. The configuration will stay the same but the data in dropdowns will not be refreshed.";
        String dialogWindowText = getDriver().findElement(By.xpath("(//app-confirmdialog//p)[1]")).getText();
        System.out.println(dialogWindowText);
        assertTrue(dialogWindowText.contains(resetDescription), "Testcase Fail");//popup window reset text
        assertTrue(dialogWindowText.contains(retainDescription), "Testcase Fail");//popup window retain text
        
       
    }

    @Then("Designer configuration selected data should be retain {string}")
    public void designerConfigurationSelectedDataShouldBeRetainRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String typeShown = getDriver().findElement(By.xpath("//label/span[text()='Type']//following::ng-select[1]/div//span[contains(@class,'select-option-label')]")).getText();
        System.out.println("Type : " + typeShown);
        assertTrue(typeShown.contains("Component"), "Testcase Fail");
        
       
    }

    @Then("Designer configuration selected data should be rested {string}")
    public void designerConfigurationSelectedDataShouldBeRestedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        int typeShown = getDriver().findElements(By.xpath("//label/span[text()='Type']//following::ng-select[1]/div//span[contains(@class,'select-option-label')]")).size();
        boolean typeRemoved = typeShown == 0;
        System.out.println("Type is removed : " + typeRemoved);
        assertTrue(typeRemoved, "Testcase Fail");
        
       
    }

    @Then("Query entry field should be disabled state {string}")
    public void queryEntryFieldShouldBeDisabledStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean queryField = getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Query here']")).isEnabled();
        System.out.println("Query enter field is enable : " + queryField);
        boolean queryFieldText;
        try {
            getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Query here']")).sendKeys("test");
            queryFieldText = true;
        } catch (Exception e) {
            queryFieldText = false;
        }
        boolean enterQueryField = !queryField && !queryFieldText;
        System.out.println("Query enter field is not editable: " + enterQueryField);
        assertTrue(enterQueryField, "Testcase Fail");
        
       
    }

    @Then("Configuration note should be shown in bottom of the query configuration window {string}")
    public void configurationNoteShouldBeShownInBottomOfTheQueryConfigurationWindowRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String confirmationNote = "Once the auto-generated query is edited, you cannot go back to the Designer to edit the Configuration.";
        boolean confirmationNoteWindow = getDriver().findElement(By.xpath("//p[text()[normalize-space()='" + confirmationNote + "']]")).isDisplayed();
        System.out.println("confirmation Note is displayed : " + confirmationNoteWindow);
        assertTrue(confirmationNoteWindow, "Testcase Fail");
        
       
    }

    @Then("Edit auto generated query confirmation dialog window should be displayed {string}")
    public void editAutoGeneratedQueryConfirmationDialogWindowShouldBeDisplayedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String confirmationNote = "User can edit the query with this option. However, the traceability of any selected designer report or configuration is lost. Click OK to continue or CANCEL to exit.";
        boolean confirmationNoteWindow = getDriver().findElement(By.xpath("//app-confirmdialog//p[text()[normalize-space()='" + confirmationNote + "']]")).isDisplayed();
        getDriver().findElement(By.xpath("//span[text()='Ok']")).click();
        System.out.println("confirmation dialog window is displayed : " + confirmationNoteWindow);
        assertTrue(confirmationNoteWindow, "Testcase Fail");
        
       
    }

    @Then("Query entry field should be editable {string}")
    public void queryEntryFieldShouldBeEditableRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean queryField = getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Query here']")).isEnabled();
        System.out.println("Query enter field is enable : " + queryField);
        boolean queryFieldText;
        try {
            getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Query here']")).sendKeys("test");
            queryFieldText = true;
        } catch (Exception e) {
            queryFieldText = false;
        }
        boolean enterQueryField = queryField && queryFieldText;
        System.out.println("Query enter field is editable: " + enterQueryField);
        assertTrue(enterQueryField, "Testcase Fail");
        
       

    }

    @Then("Source selection selected data should be unchecked {string}")
    public void sourceSelectionSelectedDataShouldBeUncheckedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualCheckBoxStatus = new ArrayList<>();
        List<WebElement> checkBoxs = getDriver().findElements(By.xpath("//div[contains(@class,'p-treenode')]/div"));
        for (WebElement checkBox : checkBoxs) {
            actualCheckBoxStatus.add(checkBox.getAttribute("aria-checked"));
        }
        boolean checkBoxStatus = actualCheckBoxStatus.contains("true");
        assertFalse(checkBoxStatus, "Testcase Fail");
        
       

    }

}