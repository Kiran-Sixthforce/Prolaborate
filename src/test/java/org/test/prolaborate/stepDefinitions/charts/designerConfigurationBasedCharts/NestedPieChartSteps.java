package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

import static java.util.Collections.sort;
import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitForAppReady;

public class NestedPieChartSteps extends BaseSteps  {
    

    //tag1
    @Then("Source selection panel should be appeared in window {string}")
    public void sourceSelectionPanelShouldBeAppearedInWindowRow(String testCase){
        sleep();
        System.out.println(testCase);
        boolean sourceSelectionPanel = getDriver().findElement(By.xpath("//div[contains(@class,'selected-source')]")).isDisplayed();
        assertTrue(sourceSelectionPanel, "-->TestCase Fail<--\nSource Selection Panel not appeared");
        System.out.println("-->TestCase pass<--\nSource Selection Panel appeared");
        
    }

    //tag2
    @Then("^select all level check box should be (checked|unchecked)$")
    public void selectAllLevelCheckBoxShouldBe(String expectedState){
        waitForAppReady();

        boolean actualState = getDriver().findElement(By.id("0")).isSelected();
        boolean expectedStateValue = expectedState.equalsIgnoreCase("checked");
        assertEquals(actualState, expectedStateValue,
                "Select all level checkbox state mismatch. Expected: "
                        + expectedState + ", Actual: " + (actualState ? "checked" : "unchecked"));
    }

    //tag3
    @Then("Package in source section is based on sections {string}")
    public void packageInSourceSectionIsBasedOnSectionsRow(String testCase){
        sleep();
        System.out.println(testCase);
        boolean packageName = getDriver().findElement(By.xpath("//li[@aria-label='Enterprise Architecture Model']")).isDisplayed();
        assertTrue(packageName, "-->TestCase Fail<--\nPackage is not shown based on section");
        System.out.println("-->TestCase pass<--\nPackage is shown based on section");
        
    }

    //tag4
    @Then("Parent package should be disabled when child package checked {string} {string}")
    public void parentPackageShouldBeDisabledWhenChildPackageCheckedRow(String packageName, String testCase){
        sleep();
        System.out.println(testCase);
        String parentPackage = getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']")).getAttribute("class");
        System.out.println(parentPackage);
        assert parentPackage != null;
        boolean parentPackageState = !parentPackage.contains("selectable");
        assertTrue(parentPackageState, "Testcase Fail");
        assertTrue(true, "-->TestCase Fail<--\nPackage is not disabled");
        System.out.println("-->TestCase pass<--\nPackage is disabled");
        
    }

    //tag7
    @Then("Validate selected package should be added in selected source {string} {string}")
    public void validateSelectedPackageShouldBeAddedInSelectedSourceRow(String packageName, String testCase){
        sleep();
        System.out.println(testCase);
        boolean selectedPackage = getDriver().findElement(By.xpath("//label[text()='Selected Source']/following-sibling::div//p[text()='" + packageName + "']")).isDisplayed();
        assertTrue(selectedPackage, "-->TestCase Fail<--\nSelected package is not shown in selected source");
        System.out.println("-->TestCase pass<--\nSelected package is shown in selected source");
        
    }

    //tag8
    @Then("Validate user should able to remove selected package in selected source {string} {string}")
    public void validateUserShouldAbleToRemoveSelectedPackageInSelectedSourceRow(String packageName, String testCase){
        sleep();
        System.out.println(testCase);
        List<String> artifacts = new ArrayList<>();
        getDriver().findElement(By.xpath("//p[text()='" + packageName + "']/following-sibling::app-button-clear//fa-icon")).click();//remove package
        List<WebElement> childs = getDriver().findElements(By.xpath("//li[@aria-label='" + packageName + "']/following-sibling::ul//li"));
        for (WebElement child : childs) {
            String childClassValue = child.getAttribute("aria-checked");
            assert childClassValue != null;
            boolean Checked = childClassValue.contains("false");
            artifacts.add(String.valueOf(Checked));
        }
        WebElement parentPackage = getDriver().findElement(By.xpath("//li[@aria-label='" + packageName + "']"));
        boolean artifactStatus = !artifacts.contains("false") && Objects.equals(parentPackage.getAttribute("aria-checked"), "false");
        assertTrue(artifactStatus, "-->TestCase Fail<--\nUser can't remove artifact from selected source");
        System.out.println("-->TestCase pass<--\nUser can remove artifact from selected source");
        

    }

    //tag9
    @Then("Validate MDG based report toggle button should be ON state {string}")
    public void validateMDGBasedReportToggleButtonShouldBeONStateRow(String testCase){
        sleep();
        System.out.println(testCase);
        boolean chartDesignerSubreport = getDriver().findElement(By.id("chartDesignerSubreport")).isSelected();
        assertTrue(chartDesignerSubreport, "-->TestCase Fail<--\nMDG based report toggle button is OFF state");
        System.out.println("-->TestCase pass<--\nMDG based report toggle button is ON state");
        
    }

    //tag10
    @Then("Validate designer configuration panel should enable after chose package in source selection {string}")
    public void validateDesignerConfigurationPanelShouldEnableAfterChosePackageInSourceSelectionRow(String testCase){
        sleep();
        System.out.println(testCase);
        WebElement designerConfiguration = getDriver().findElement(By.xpath("//div[@class='designer-configuration']/div[2]"));//designer configuration part
        boolean designerConfigPanel1 = Objects.requireNonNull(designerConfiguration.getAttribute("class")).contains("disable");
        System.out.println("Designer configuration panel is disabled : " + designerConfigPanel1);
        getDriver().findElement(By.xpath("//li[@aria-label='Charts1']")).click();//package select in source selection
        boolean designerConfigPanel2 = !Objects.requireNonNull(designerConfiguration.getAttribute("class")).contains("disable");
        System.out.println("Designer configuration panel is enable : " + designerConfigPanel2);
        boolean designConfig = designerConfigPanel1 && designerConfigPanel2;
        assertTrue(designConfig, "-->TestCase Fail<--\nDesigner configuration panel is enable/disable not properly");
        System.out.println("-->TestCase pass<--\nDesigner configuration panel is enable/disable properly");
        


    }

    //tag11
    @Then("Validate user should not able to do next without chose package {string}")
    public void validateUserShouldNotAbleToDoNextWithoutChosePackageRow(String testCase){
        sleep();
        System.out.println(testCase);
        String aClassValueOfNextButton = getDriver().findElement(By.xpath("//span[text()='Next']/parent::button")).getAttribute("class");
        assert aClassValueOfNextButton != null;
        boolean nextButton = aClassValueOfNextButton.contains("disabled");
        System.out.println("Next button is disable: " + nextButton);
        assertTrue(nextButton, "-->TestCase Fail<--\nNext button is enable with-out select package");
        System.out.println("-->TestCase pass<--\nNext button is disbale with-out select package");
        

    }

    //tag12
    @Then("Validate type and stereotype dropdown should shown list based on chosen package {string}")
    public void validateTypeAndStereotypeDropdownShouldShownListBasedOnChosenPackageRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        List<String> expectedType = new ArrayList<>(Arrays.asList("Component", "Requirement", "Package"));
        List<WebElement> types = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
        List<String> actualType = new ArrayList<>();
        for (WebElement type : types) {
            actualType.add(type.getText());
        }
        System.out.println("Expected type     : " + expectedType);
        System.out.println("Actual type shown : " + actualType);
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        getDriver().findElement(By.xpath("//label/span[text()='Stereotype']//following::span[@class='ng-arrow-wrapper'][1]")).click();//StereoType dropdown
        List<String> expectedStereoType = new ArrayList<>(Arrays.asList("Module", "Package", "ProlTask"));
        List<WebElement> stereoTypes = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
        List<String> actualStereoType = new ArrayList<>();
        for (WebElement stereoType : stereoTypes) {
            actualStereoType.add(stereoType.getText());
        }
        System.out.println("Expected StereoType     : " + expectedStereoType);
        System.out.println("Actual StereoType shown : " + actualStereoType);
        boolean type = expectedType.equals(actualType);
        boolean stereoType = expectedStereoType.equals(actualStereoType);
        boolean dropDowns = type && stereoType;
        System.out.println("Type and StereoType Dropdowns shown properly : " + dropDowns);
        assertTrue(dropDowns, "-->TestCase Fail<--\nType and StereoType Dropdowns not shown properly");
        System.out.println("-->TestCase pass<--\nType and StereoType Dropdowns shown properly");
        
    }

    //tag14
    @Then("Validate user should able to find type and stereotype from dropdown by search {string}")
    public void validateUserShouldAbleToFindTypeAndStereotypeFromDropdownBySearchRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//span[text()='Type']/following::input[1]")).sendKeys("Component");//Type dropdown
        List<String> expectedType = new ArrayList<>(List.of("Component"));
        List<WebElement> types = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
        List<String> actualType = new ArrayList<>();
        for (WebElement type : types) {
            actualType.add(type.getText());
        }
        System.out.println("Expected type     : " + expectedType);
        System.out.println("Actual type shown : " + actualType);
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        getDriver().findElement(By.xpath("//span[text()='Stereotype']/following::input[2]")).sendKeys("Package");//StereoType dropdown
        List<String> expectedStereoType = new ArrayList<>(List.of("Package"));
        List<WebElement> stereoTypes = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
        List<String> actualStereoType = new ArrayList<>();
        for (WebElement stereoType : stereoTypes) {
            actualStereoType.add(stereoType.getText());
        }
        System.out.println("Expected StereoType     : " + expectedStereoType);
        System.out.println("Actual StereoType shown : " + actualStereoType);
        boolean type = expectedType.equals(actualType);
        boolean stereoType = expectedStereoType.equals(actualStereoType);
        boolean dropDowns = type && stereoType;
        System.out.println("Type and StereoType Dropdowns shown properly : " + dropDowns);
        assertTrue(dropDowns, "-->TestCase Fail<--\nType and StereoType Dropdowns not shown properly");
        System.out.println("-->TestCase pass<--\nType and StereoType Dropdowns shown properly");
        
    }

    //tag15
    @Then("Validate tagged values in filter by property should shown based on type or stereotype  {string}")
    public void validateTaggedValuesInFilterByPropertyShouldShownBasedOnTypeOrStereotypeRow(String testCase){
        sleep();
        System.out.println(testCase);
        //-----------1st type
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        getDriver().findElement(By.xpath("//span[text()='Requirement']")).click();//select from dropdown
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Filter by Property type dropdown
        getDriver().findElement(By.xpath("//span[text()='Tagged Values']")).click(); // from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        List<String> expectedTaggedValues = new ArrayList<>(Arrays.asList("Activity Type", "Assigned To", "Assignee", "Component", "demo", "End Date", "enum", "Estimate", "Iteration", "Prol Priority", "Prol Status", "Release Versions", "Started Date", "Vendor", "Date"));
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValues = new ArrayList<>();
        for (WebElement taggedValue : taggedValues) {
            actualTaggedValues.add(taggedValue.getText());
        }
        sort(expectedTaggedValues);
        sort(actualTaggedValues);
        System.out.println("Expected TaggedValues     : " + expectedTaggedValues);
        System.out.println("Actual TaggedValues shown : " + actualTaggedValues);

        boolean typeOne = expectedTaggedValues.equals(actualTaggedValues);
        System.out.println("Tagged Values shown Based on Type One : " + typeOne);
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown

        //---------2nd type
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        sleep();
        getDriver().findElement(By.xpath("(//span[text()='Requirement'])[2]")).click();//remove from dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Class']")).click();//select from dropdown

        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        List<String> expectedTaggedValues1 = new ArrayList<>(Arrays.asList("ChartProperties", "Tag"));
        List<WebElement> taggedValues1 = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValues1 = new ArrayList<>();
        for (WebElement taggedValue1 : taggedValues1) {
            actualTaggedValues1.add(taggedValue1.getText());
        }
        System.out.println("Expected TaggedValues     : " + expectedTaggedValues1);
        System.out.println("Actual TaggedValues shown : " + actualTaggedValues1);

        boolean typeTwo = expectedTaggedValues1.equals(actualTaggedValues1);
        System.out.println("Tagged Values shown Based on Type Two : " + typeOne);
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        // -------------1st Stereotype
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        getDriver().findElement(By.xpath("(//span[text()='Class'])[2]")).click();//remove from dropdown
        getDriver().findElement(By.xpath("//label/span[text()='Type']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Type dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Stereotype']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Stereotype dropdown
        getDriver().findElement(By.xpath("//span[text()='Chart']")).click();//select from dropdown
        getDriver().findElement(By.xpath("//label/span[text()='Stereotype']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Stereotype dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        List<String> expectedTaggedValuesStereotype1 = new ArrayList<>(List.of("ChartProperties"));
        List<WebElement> taggedValuesStereotype1 = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValuesStereotype1 = new ArrayList<>();
        for (WebElement taggedValueStereotype1 : taggedValuesStereotype1) {
            actualTaggedValuesStereotype1.add(taggedValueStereotype1.getText());
        }
        System.out.println("Expected TaggedValues     : " + expectedTaggedValuesStereotype1);
        System.out.println("Actual TaggedValues shown : " + actualTaggedValuesStereotype1);

        boolean stereoTypeOne = expectedTaggedValuesStereotype1.equals(actualTaggedValuesStereotype1);
        System.out.println("Tagged Values shown Based on Stereotype One : " + stereoTypeOne);
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        // -------------2st Stereotype
        getDriver().findElement(By.xpath("//label/span[text()='Stereotype']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Stereotype dropdown
        getDriver().findElement(By.xpath("(//span[text()='Chart'])[2]")).click();//remove from dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='component']")).click();//select from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Stereotype']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Stereotype dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        List<String> expectedTaggedValuesStereotype2 = new ArrayList<>(Arrays.asList("createdMDGdatereview", "Go live", "integer", "Plan"));
        List<WebElement> taggedValuesStereotype2 = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValuesStereotype2 = new ArrayList<>();
        for (WebElement taggedValueStereotype2 : taggedValuesStereotype2) {
            actualTaggedValuesStereotype2.add(taggedValueStereotype2.getText());
        }
        System.out.println("Expected TaggedValues     : " + expectedTaggedValuesStereotype2);
        System.out.println("Actual TaggedValues shown : " + actualTaggedValuesStereotype2);

        boolean stereoTypeTwo = expectedTaggedValuesStereotype2.equals(actualTaggedValuesStereotype2);
        System.out.println("Tagged Values shown Based on Stereotype Two : " + stereoTypeTwo);
        boolean taggedValuesDropDown = typeOne && typeTwo && stereoTypeOne && stereoTypeTwo;
        System.out.println("Filter By Property Tagged Values shown properly : " + taggedValuesDropDown);
        assertTrue(taggedValuesDropDown, "-->TestCase Fail<--\nFilter By Property Tagged Values not shown properly");
        System.out.println("-->TestCase pass<--\nFilter By Property Tagged Values shown properly");
        
    }

    //tag16
    @Then("Validate basic properties should shown default all properties {string}")
    public void validateBasicPropertiesShouldShownDefaultAllPropertiesRow(String testCase){
        sleep();
        System.out.println(testCase);
        List<String> expectedBasicProperties = new ArrayList<>(Arrays.asList("Alias", "Author", "Complexity", "CreatedDate", "Keywords", "ModifiedDate", "Name", "Phase", "Status", "Stereotype", "Version"));
        List<WebElement> basicProperties = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualBasicProperties = new ArrayList<>();
        for (WebElement BasicProperty : basicProperties) {
            actualBasicProperties.add(BasicProperty.getText());
        }
        sort(expectedBasicProperties);
        sort(actualBasicProperties);
        System.out.println("Expected BasicProperties     : " + expectedBasicProperties);
        System.out.println("Actual BasicProperties shown : " + actualBasicProperties);

        boolean basicPropertiesList = expectedBasicProperties.equals(actualBasicProperties);
        System.out.println("Filter By Property Basic Properties shown properly : " + basicPropertiesList);
        assertTrue(basicPropertiesList, "-->TestCase Fail<--\nFilter By Property Basic Properties not shown properly");
        System.out.println("-->TestCase pass<--\nFilter By Property Basic Properties shown properly");
        
    }

    //tag17
    @Then("Validate user should able to search in tagged values dropdown field  {string}")
    public void validateUserShouldAbleToSearchInTaggedValuesDropdownFieldRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::input[2]")).sendKeys("demo");
        List<String> expectedTaggedValues = new ArrayList<>(List.of("demo"));
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValues = new ArrayList<>();
        for (WebElement taggedValue : taggedValues) {
            actualTaggedValues.add(taggedValue.getText());
        }
        System.out.println("Expected TaggedValue     : " + expectedTaggedValues);
        System.out.println("Actual TaggedValue shown : " + actualTaggedValues);

        boolean taggedValuesList = expectedTaggedValues.equals(actualTaggedValues);
        System.out.println("Filter By Property Tagged Values shown based on search : " + taggedValuesList);
        assertTrue(taggedValuesList, "-->TestCase Fail<--\nFilter By Property Tagged Values not shown based on search properly");
        System.out.println("-->TestCase pass<--\nFilter By Property Tagged Values shown based on search properly");
        
    }

    //tag18
    @Then("Validate user should able to select only one tagged values or basic property dropdown field in filter by property {string}")
    public void validateUserShouldAbleToSelectOnlyOneTaggedValuesOrBasicPropertyDropdownFieldInFilterByPropertyRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Filter by Property type dropdown
        getDriver().findElement(By.xpath("//span[text()='Tagged Values']")).click(); // from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        getDriver().findElement(By.xpath("//span[text()='demo']")).click();//from dropdown
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='enum']")).click();//from dropdown
        sleep();
        String taggedValueInField = getDriver().findElement(By.xpath("(//label/span[text()='Filter by Property']//following::div[contains(@class,'select-container')][2]//span[2])[1]")).getText();
        System.out.println("Dropdown Field: " + taggedValueInField);
        boolean taggedValue = taggedValueInField.equals("enum");
        System.out.println("User can't select multiple tagged values in dropdown : " + taggedValue);

        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Filter by Property type dropdown
        getDriver().findElement(By.xpath("//span[text()='Basic Properties']")).click(); // from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Name']")).click();//from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Filter by Property dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Alias']")).click();//from dropdown
        sleep();
        String basicPropertyInDropdownField = getDriver().findElement(By.xpath("(//label/span[text()='Filter by Property']//following::div[contains(@class,'select-container')][2]//span[2])[1]")).getText();
        System.out.println("Dropdown Field: " + basicPropertyInDropdownField);
        boolean basicProperty = basicPropertyInDropdownField.equals("Alias");
        System.out.println("User can't select multiple basic property in dropdown : " + basicProperty);
        boolean dropDownField = taggedValue && basicProperty;
        System.out.println("User can't select multiple values in dropdown field :" + dropDownField);
        assertTrue(dropDownField, "-->TestCase Fail<--\nUser can select multiple values in dropdown field");
        System.out.println("-->TestCase pass<--\nUser can't select multiple values in dropdown field");
        

    }

    //tag19
    @Then("Validate user should able to entered multiple values in filter value field {string}")
    public void validateUserShouldAbleToEnteredMultipleValuesInFilterValueFieldRow(String testCase){
        sleep();
        System.out.println(testCase);
        List<String> expectedValues = new ArrayList<>();
        expectedValues.add("1");
        expectedValues.add("2");
        List<WebElement> values = getDriver().findElements(By.xpath("//span[starts-with(@class,'tag-item')]"));
        List<String> value = new ArrayList<>();
        for (WebElement webElement : values) {
            value.add(webElement.getText());
        }
        System.out.println("Actual Tagged value - " + value);
        System.out.println("Expected Tagged value - " + expectedValues);
        boolean filterValues = value.equals(expectedValues);
        System.out.println("User can entered multiple values in filter Values field :" + filterValues);
        assertTrue(filterValues, "-->TestCase Fail<--\nUser can't entered multiple values in filter Values field");
        System.out.println("-->TestCase pass<--\nUser can entered multiple values in filter Values field");
        
    }

    //tag20
    @Then("Validate filter values field should be disabled when remove filter by property {string}")
    public void validateFilterValuesFieldShouldBeDisabledWhenRemoveFilterByPropertyRow(String testCase){
        sleep();
        System.out.println(testCase);
        WebElement filterValues = getDriver().findElement(By.xpath("//span[text()='Filter by Property']/following::div[contains(@class,'designer-filter-value')]/div"));
        boolean filterValuesFieldBeforeRemove = !Objects.requireNonNull(filterValues.getAttribute("class")).contains("disable");
        System.out.println("Before remove filter by property the filter values field is enabled : " + filterValuesFieldBeforeRemove);
        getDriver().findElement(By.xpath("//span[text()='Filter by Property']/following::span[@title='Clear'][1]")).click();//type remove
        boolean filterValuesFieldAfterRemove = Objects.requireNonNull(filterValues.getAttribute("class")).contains("disable");
        System.out.println("After remove filter by property the filter values field is disabled : " + filterValuesFieldAfterRemove);
        boolean filterValuesField = filterValuesFieldBeforeRemove && filterValuesFieldAfterRemove;
        System.out.println("Filter Values field is enable/disable properly :" + filterValuesField);
        assertTrue(filterValuesField, "-->TestCase Fail<--\nFilter Values field is enable/disable not properly");
        System.out.println("-->TestCase pass<--\nFilter Values field is enable/disable properly");
        

    }

    //tag21
    @Then("Validate tagged values value drop down shown based on stereotype {string}")
    public void validateTaggedValuesValueDropDownShownBasedOnStereotypeRow(String testCase){
        sleep();
        System.out.println(testCase);
        List<String> expectedTaggedValuesStereotype = new ArrayList<>(List.of("ChartProperties"));
        List<WebElement> taggedValuesStereotype = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> actualTaggedValuesStereotype = new ArrayList<>();
        for (WebElement taggedValueStereotype : taggedValuesStereotype) {
            actualTaggedValuesStereotype.add(taggedValueStereotype.getText());
        }
        System.out.println("Expected TaggedValues     : " + expectedTaggedValuesStereotype);
        System.out.println("Actual TaggedValues shown : " + actualTaggedValuesStereotype);

        boolean taggedValuesValue = expectedTaggedValuesStereotype.equals(actualTaggedValuesStereotype);
        System.out.println("Tagged Values shown Based on Stereotype : " + taggedValuesValue);
        assertTrue(taggedValuesValue, "-->TestCase Fail<--\nTagged Values in not shown properly");
        System.out.println("-->TestCase pass<--\nTagged Values in shown properly");
        
    }


    //tag25
    @Then("Validate display label default basic properties and name should be selected in field {string}")
    public void validateDisplayLabelDefaultBasicPropertiesAndNameShouldBeSelectedInFieldRow(String testCase){
        sleep();
        System.out.println(testCase);
        String displayLabelType = getDriver().findElement(By.xpath("(//span[contains(text(),'Display Label')]/../parent::div/following-sibling::div[1]//span[contains(@class,'label')])[1]")).getText();
        String displayLabelTypeValue = getDriver().findElement(By.xpath("(//span[contains(text(),'Display Label')]/../parent::div/following-sibling::div[1]//span[contains(@class,'label')])[2]")).getText();
        boolean defaultSelected = displayLabelType.equals("Basic Properties") && displayLabelTypeValue.equals("Name");
        System.out.println("Display Label selected by default Basic Properties and Name : " + defaultSelected);
        assertTrue(defaultSelected, "-->TestCase Fail<--\nDisplay label not selected by default Basic Properties and Name");
        System.out.println("-->TestCase pass<--\nDisplay label selected by default Basic Properties and Name");
        

    }

    //tag26
    @Then("Validate display label fields should shown selected values {string} {string} {string}")
    public void validateDisplayLabelFieldsShouldShownSelectedValuesRow(String displayLabelProperty, String displayLabelValue, String testCase){
        sleep();
        System.out.println(testCase);
        String LabelType = getDriver().findElement(By.xpath("(//span[contains(text(),'Display Label')]/../parent::div/following-sibling::div[1]//span[contains(@class,'label')])[1]")).getText();
        System.out.println(LabelType);
        String TypeValue = getDriver().findElement(By.xpath("(//span[contains(text(),'Display Label')]/../parent::div/following-sibling::div[1]//span[contains(@class,'label')])[2]")).getText();
        System.out.println(TypeValue);
        boolean Selected = LabelType.equals(displayLabelProperty) && TypeValue.equals(displayLabelValue);
        System.out.println("Display Label filed shown properly chosen : " + Selected);
        assertTrue(Selected, "-->TestCase Fail<--\nDisplay Label filed not shown properly chosen");
        System.out.println("-->TestCase pass<--\nDisplay Label filed shown properly chosen");
        
    }

    //tag27
    @Then("Validate user should able to select only one tagged values or basic property dropdown field in display label field {string}")
    public void validateUserShouldAbleToSelectOnlyOneTaggedValuesOrBasicPropertyDropdownFieldInDisplayLabelFieldRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Display Label * type dropdown
        getDriver().findElement(By.xpath("//span[text()='Tagged Values']")).click(); // from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Display Label * dropdown
        getDriver().findElement(By.xpath("//span[text()='demo']")).click();//from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Display Label * dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='enum']")).click();//from dropdown
        sleep();
        String taggedValueInField = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')][2]//span[2])[1]")).getText();
        System.out.println("Dropdown Field: " + taggedValueInField);
        boolean taggedValue = taggedValueInField.equals("enum");
        System.out.println("User can't select multiple tagged values in dropdown : " + taggedValue);

        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][1]")).click();//Display Label * type dropdown
        getDriver().findElement(By.xpath("//span[text()='Basic Properties']")).click(); // from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Display Label * dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Name']")).click();//from dropdown
        sleep();
        getDriver().findElement(By.xpath("//label/span[text()='Display Label *']//following::span[@class='ng-arrow-wrapper'][2]")).click();//Display Label * dropdown
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Alias']")).click();//from dropdown
        sleep();
        String basicPropertyInDropdownField = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')][2]//span[2])[1]")).getText();
        System.out.println("Dropdown Field: " + basicPropertyInDropdownField);
        boolean basicProperty = basicPropertyInDropdownField.equals("Alias");
        System.out.println("User can't select multiple basic property in dropdown : " + basicProperty);
        boolean dropDownField = taggedValue && basicProperty;
        System.out.println("User can't select multiple values in dropdown field :" + dropDownField);
        assertTrue(dropDownField, "-->TestCase Fail<--\nUser can select multiple values in dropdown field");
        System.out.println("-->TestCase pass<--\nUser can't select multiple values in dropdown field");
        
    }


    //tag28
    @Then("Validate user should not able add another level without display label select {string}")
    public void validateUserShouldNotAbleAddAnotherLevelWithoutDisplayLabelSelectRow(String testCase){
        sleep();
        System.out.println(testCase);
//        String[] propertyTypes = {"Basic Properties","Tagged Values"};
//        String displayLabelPropertyTypeField1 = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/div)[1]")).getText();
//        System.out.println("Display Label Property Type drop-down : " + displayLabelPropertyTypeField1);
//        String displayLabelPropertyNameField1 = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/div)[2]")).getText();
//        System.out.println("Display Label Property Name drop-down : " + displayLabelPropertyNameField1);
//        boolean propertyTypeField1 = Arrays.stream(propertyTypes).anyMatch(displayLabelPropertyTypeField1::contains);
//        boolean propertyNameField1 = displayLabelPropertyNameField1.equals("Name");
//        boolean displayLabelField1 = propertyTypeField1&&propertyNameField1;
//        System.out.println("Display label fields is selected : " + displayLabelField1);
//        scroll(getDriver().findElement(By.xpath("//span[text()='Add Level 2']")));
//        getDriver().findElement(By.xpath("//span[text()='Add Level 2']")).click();//add level 2 button
//        sleep();
//        boolean level2 = getDriver().findElements(By.xpath("//div[contains(@class,'level2')]")).size()==1;
//        System.out.println("Level 2 is not added : " + level2);
//        boolean errorMessage = getDriver().findElement(By.className("minheight20")).getText().isEmpty();
//        System.out.println("Error message is not display label field : " + errorMessage);
//        boolean addLevel2 = displayLabelField1 && level2;
//        System.out.println("User can add level 2 when display label selected : " + addLevel2);

        getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/span)[1]")).click();//remove property Type
//        getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/span)[2]")).click();//remove property Name

        String displayLabelPropertyTypeField = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/div)[1]")).getText();
        System.out.println("Display Label Property Type drop-down : " + displayLabelPropertyTypeField);
        String displayLabelPropertyNameField = getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/div)[2]")).getText();
        System.out.println("Display Label Property Name drop-down : " + displayLabelPropertyNameField);
        boolean propertyTypeField = displayLabelPropertyTypeField.equals("Select Type");
        boolean propertyNameField = displayLabelPropertyNameField.equals("Search");
        boolean displayLabelField = propertyTypeField && propertyNameField;
        System.out.println("Display label fields is empty : " + displayLabelField);
        scroll(By.xpath("//span[text()='Add Level 2']"));
        getDriver().findElement(By.xpath("//span[text()='Add Level 2']")).click();//add level 2 button
        sleep();
        boolean level2_1 = getDriver().findElements(By.xpath("//div[contains(@class,'level2')]")).isEmpty();
        System.out.println("Level 2 is not added : " + level2_1);
        boolean errorMessage_1 = getDriver().findElement(By.className("minheight20")).getText().contains("Group 1 configuration should not be blank");
        System.out.println("Error message is shown in display label field : " + errorMessage_1);
        boolean addLevel2_1 = displayLabelField && level2_1;
        System.out.println("User can't add level 2 without display label : " + addLevel2_1);
        assertTrue(addLevel2_1, "-->TestCase Fail<--\nUser can add level 2 without display label ");
        System.out.println("-->TestCase pass<--\nUser can't add level 2 without display label ");
        

    }

    //tag29
    @Then("Validate connector direction in level two by default Both {string}")
    public void validateConnectorDirectionInLevelTwoByDefaultBothRow(String testCase){
        sleep();
        System.out.println(testCase);
        String connectorDirection = getDriver().findElement(By.xpath("(//label[text()='Choose connector direction']//following::div[contains(@class,'select-container')]/div)[1]")).getText();
        System.out.println("Choose Connector Direction  : " + connectorDirection);
        boolean connectorDirectionField = connectorDirection.equals("Both");
        System.out.println("Choose Connector Direction field shown properly : " + connectorDirectionField);
        assertTrue(connectorDirectionField, "-->TestCase Fail<--\nChoose Connector Direction field not shown properly");
        System.out.println("-->TestCase pass<--\nChoose Connector Direction field shown properly");
        
    }

    @Then("Validate level two should not get reset when remove display label in level one {string}")
    public void validateLevelTwoShouldNotGetResetWhenRemoveDisplayLabelInLevelOneRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::span[@title='Clear'][1])[1]")).click();//remove display label
        boolean connectorType = getDriver().findElement(By.xpath("(//label/span[text()='Type'])[2]//following::div//span[text()='Association']")).isDisplayed();
        System.out.println("Choose Connector Type field shown properly : " + connectorType);
        assertTrue(connectorType, "-->TestCase Fail<--\nChoose Connector Type field Reseted");
        System.out.println("-->TestCase pass<--\nChoose Connector Type field not Reseted");
        

    }

    //tag31
    @Then("Validate level two should not get reset when remove color code section in level one {string}")
    public void validateLevelTwoShouldNotGetResetWhenRemoveColorCodeSectionInLevelOneRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("(//label/span[text()='Color-code pie based on']//following::span[@title='Clear'][1])[1]")).click();//remove display label
        boolean connectorType = getDriver().findElement(By.xpath("(//label/span[text()='Type'])[2]//following::div//span[text()='Association']")).isDisplayed();
        System.out.println("Choose Connector Type field shown properly : " + connectorType);
        assertTrue(connectorType, "-->TestCase Fail<--\nChoose Connector Type field Reseted");
        System.out.println("-->TestCase pass<--\nChoose Connector Type field not Reseted");
        
    }

    //tag32
    @Then("Validate connector stereotype dropdown should be shown MDG technology based names {string}")
    public void validateConnectorStereotypeDropdownShouldBeShownMDGTechnologyBasedNamesRow(String testCase){
        sleep();
        System.out.println(testCase);
        List<String> expectedStereoType = new ArrayList<>(Arrays.asList("ArchiMate3::ArchiMate_Association", "UML::Association", "Archimate::ArchiMate_Association"));
        List<WebElement> stereoTypes = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));
        List<String> actualStereoType = new ArrayList<>();
        for (WebElement stereoType : stereoTypes) {
            actualStereoType.add(stereoType.getText());
        }
        System.out.println("Expected StereoType     : " + expectedStereoType);
        System.out.println("Actual StereoType shown : " + actualStereoType);
        assertEquals(actualStereoType, expectedStereoType, "Testcase Fail");
        
        
    }

    //tag33
    @Then("Validate user should not able next step without display label select in level two {string}")
    public void validateUserShouldNotAbleNextStepWithoutDisplayLabelSelectInLevelTwoRow(String testCase){
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("((//label/span[text()='Display Label *'])[2]//following::div[contains(@class,'select-container')]/span)[1]")).click();//remove property Type
//        getDriver().findElement(By.xpath("(//label/span[text()='Display Label *']//following::div[contains(@class,'select-container')]/span)[2]")).click();//remove property Name

        String displayLabelPropertyTypeField = getDriver().findElement(By.xpath("((//label/span[text()='Display Label *'])[2]//following::div[contains(@class,'select-container')]/div)[1]")).getText();
        System.out.println("Display Label Property Type drop-down : " + displayLabelPropertyTypeField);
        String displayLabelPropertyNameField = getDriver().findElement(By.xpath("((//label/span[text()='Display Label *'])[2]//following::div[contains(@class,'select-container')]/div)[2]")).getText();
        System.out.println("Display Label Property Name drop-down : " + displayLabelPropertyNameField);
        boolean propertyTypeField = displayLabelPropertyTypeField.equals("Select Type");
        boolean propertyNameField = displayLabelPropertyNameField.equals("Search");
        boolean displayLabelField = propertyTypeField && propertyNameField;
        System.out.println("Display label fields is empty : " + displayLabelField);
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Next']")).click();//next button
        sleep();
        boolean errorMessage_1 = getDriver().findElement(By.xpath("(//div[@class='minheight20'])[2]")).getText().contains("Group 2 configuration should not be blank");
        System.out.println("Error message is shown in display label field : " + errorMessage_1);
        assertTrue(errorMessage_1, "-->TestCase Fail<--\nUser can do next without display label ");
        System.out.println("-->TestCase pass<--\nUser can't do next without display label ");
        
    }
}


