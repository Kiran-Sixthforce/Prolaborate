package org.test.prolaborate.stepDefinitions.charts.dynamicCharts;


import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.Color;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.ChartSteps;
import org.test.prolaborate.stepDefinitions.common.ModelingLanguageSteps;
import prolaborate.utils.WaitUtils;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

import static java.util.Collections.sort;
import static org.test.prolaborate.hooks.Hooks.getScenario;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class DynamicChartSteps extends BaseSteps {


    private static List<String> technologyPropertiesTaggedValues() {
        List<String> TaggedValueNames = new ArrayList<>();
        TaggedValueNames.add("demo");
        TaggedValueNames.add("activityType");
        TaggedValueNames.add("adHoc");
        TaggedValueNames.add("adHocOrdering");
        TaggedValueNames.add("cancelRemainingInstances");
        TaggedValueNames.add("implementation");
        TaggedValueNames.add("instantiate");
        TaggedValueNames.add("isATransaction");
        TaggedValueNames.add("isForCompensation");
        TaggedValueNames.add("loopCharacteristics");
        TaggedValueNames.add("state");
        TaggedValueNames.add("taskType");
        TaggedValueNames.add("triggeredByEvent");
        TaggedValueNames.add("behavior");
        TaggedValueNames.add("testBefore");
        TaggedValueNames.add("isACalledActivity");
        TaggedValueNames.add("isSequential");
        return TaggedValueNames;
    }

    private static List<String> moduleTaggedValues() {
        List<String> TaggedValueNames = new ArrayList<>();
        TaggedValueNames.add("demo");
        TaggedValueNames.add("Iteration");
        TaggedValueNames.add("Integer");
        TaggedValueNames.add("boolean");
        TaggedValueNames.add("Prol Priority");
        TaggedValueNames.add("Prol Status");
        TaggedValueNames.add("أهلًاسهلًا");
        TaggedValueNames.add("äöüandß");
        TaggedValueNames.add("Добропожаловать");
        TaggedValueNames.add("Release Versions");
        return TaggedValueNames;
    }

    private static List<String> prolTaskTaggedValues() {
        List<String> TaggedValueNames = new ArrayList<>();
        TaggedValueNames.add("demo");
        TaggedValueNames.add("Activity Type");
        TaggedValueNames.add("Assigned To");
        TaggedValueNames.add("Assignee");
        TaggedValueNames.add("Component");
        TaggedValueNames.add("Iteration");
        TaggedValueNames.add("Prol Priority");
        TaggedValueNames.add("Prol Status");
        TaggedValueNames.add("Release Versions");
        return TaggedValueNames;
    }

    private static List<String> inheritedTaggedValues() {
        List<String> TaggedValueNames = new ArrayList<>();
        TaggedValueNames.add("isClosed");
        return TaggedValueNames;
    }

    @Then("Dashboard should not contain common dropdown")
    public void dashboard_should_not_contain_common_dropdown() {
        waitForAppReady();
        waitForCommonLoader();

        boolean commonDropdown;
        try {
            commonDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]")).isDisplayed();
        } catch (Exception e) {
            commonDropdown = false;
        }
        System.out.println(commonDropdown);
        assertFalse(commonDropdown, "Dashboard contain Common dropdown\n--->TestCase Fail<---");
    }

    @Then("Dashboard should contain common dropdown")
    public void dashboardShouldContainCommonDropdown() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> commonDropdown = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]"));

        assertEquals(commonDropdown.size(), 1, "Dashboard does not contain common dropdown\n--->TestCase Fail<---");

        assertTrue(commonDropdown.get(0).isDisplayed(), "Common dropdown is not displayed\n--->TestCase Fail<---");

        String placeHolder = commonDropdown.get(0).findElement(By.xpath(".//div[contains(@class,'ng-placeholder')]")).getText().trim();
        assertEquals(placeHolder, "Choose a Layer");
    }

    @Then("Dashboard common dropdown should be clickable {string}")
    public void dashboardCommonDropdownShouldBeClickable(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//span[@class='ng-arrow-wrapper']")).click();//common dropdown
        boolean optionsList;
        try {
            optionsList = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel")).isDisplayed();
        } catch (Exception e) {
            optionsList = false;
        }
        assertTrue(optionsList, "Dropdown Options list is not shown\n--->TestCase Fail<---");
        System.out.println("Dropdown Options list is shown\n--->TestCase Pass<---");
    }

    @Then("Dashboard common dropdown should contain basic property and tagged values {string}")
    public void dashboardCommonDropdownShouldContainBasicPropertyAndTaggedValues(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));

        System.out.println(testCase);
        String groupOne = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]")).getText();
        assertEquals(groupOne, "TAGGED VALUES");
        String groupTwo = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][2]")).getText();
        assertEquals(groupTwo, "BASIC PROPERTIES");
        System.out.println(" Basic property and Tagged value is shown\n--->TestCase Pass<---");
    }

    @Then("Tagged values should list based on {string} stereotype in dashboard common dropdown")
    public void taggedValueShouldListBasedOnStereotypeInDashboardCommonDropdown(String stereotypeName) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = new ArrayList<>(Arrays.asList("Iteration", "Prol Priority", "Prol Status", "Release Versions", "boolean", "demo", "äöüandß", "Добропожаловать", "أهلًاسهلًا"));
        List<String> actual = new ArrayList<>();
        List<WebElement> commonDropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement commonDropdownOption : commonDropdownOptions) {
            if (Objects.equals(commonDropdownOption.getAttribute("role"), "group")) break;
            actual.add(commonDropdownOption.getText());
        }
        sort(actual);
        sort(expected);
        System.out.println("Actual : " + actual);
        System.out.println("Expected : " + expected);

        assertEquals(actual, expected, "Tagged values not shown properly\n--->TestCase Fail<---");
    }

    @Then("Dashboard common dropdown should contain reset to default option {string}")
    public void dashboardCommonDropdownShouldContainResetToDefaultOption(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        boolean resetOption;
        try {
            resetOption = getDriver().findElement(By.xpath("//div[@role='option']//span[text()=' Reset to default']")).isDisplayed();
        } catch (Exception e) {
            resetOption = false;
        }
        assertTrue(resetOption, "Reset to default option Unavailable\n--->TestCase Fail<---");
        System.out.println("Reset to default option Available\n--->TestCase Pass<---");

    }

    @Then("Dashboard common filter icon tooltip message should be shown when mouse over icon  {string}")
    public void dashboardCommonFilterIconTooltipMessageShouldBeShownWhenMouseOverIcon(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        WebElement filterIcon = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//i"));
        mouseHover(filterIcon);
        String tooltipMessage = getDriver().findElement(By.xpath("//div[@class='tooltip-inner']")).getText();
        assertEquals(tooltipMessage, "Apply layer on dashboard", "Tooltip message is not shown properly\n--->TestCase Fail<---");
        System.out.println("Tooltip message is shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown search properly working {string}")
    public void validateDashboardCommonDropdownSearchProperlyWorking(String testCase) {
        sleep();
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//input")).sendKeys("name");//common dropdown search field
        int dropdownOptionsCount = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='option']")).size();
        assertEquals(dropdownOptionsCount, 1, "Search result not shown properly\n--->TestCase Fail<---");
        String searchResult = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='option']")).getText();
        assertEquals(searchResult, "Name", "Search result not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown search working properly\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown search properly working for multi language {string}")
    public void validateDashboardCommonDropdownSearchProperlyWorkingForMultiLanguage(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> expectedTaggedValueNames = moduleTaggedValues();
        List<Boolean> searchResult = new ArrayList<>();
        for (String value : expectedTaggedValueNames) {
            WebElement commonDropdownSearchField = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//input"));
            commonDropdownSearchField.sendKeys(value);//common dropdown search field
            sleep();
            int dropdownOptionsCount = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='option']")).size();
            assertEquals(dropdownOptionsCount, 1, "Search result not shown properly\n--->TestCase Fail<---");
            String commonDropdown = getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='option']")).getText();
            searchResult.add(commonDropdown.equals(value));
            commonDropdownSearchField.clear();
        }
        assertFalse(searchResult.contains(false), "Search result not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown Multi Language search working properly\n--->TestCase Pass<---");
    }

    @Then("Dashboard common dropdown should contain created basic properties only {string} {string}")
    public void dashboardCommonDropdownShouldContainCreatedBasicPropertiesOnly(String basicPropertiesNames, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> expectedBasicPropertiesNames = new ArrayList<>(List.of(basicPropertiesNames.split(",")));
        System.out.println("Expected - " + expectedBasicPropertiesNames);
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> commonDropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));
        for (WebElement commonDropdownOption : commonDropdownOptions) {
            if (Objects.equals(commonDropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(commonDropdownOption.getText());
        }
        System.out.println("Actual - " + taggedValueNames);
        boolean commonDropdownList = expectedBasicPropertiesNames.containsAll(taggedValueNames) && taggedValueNames.containsAll(expectedBasicPropertiesNames);
        assertTrue(commonDropdownList, "Basic Properties not shown properly\n--->TestCase Fail<---");
        System.out.println(" Basic Properties is shown\n--->TestCase Pass<---");
    }

    @Then("Validate all charts are rendered based on the choose property in common dropdown {string} {string}")
    public void validateAllChartsAreRenderedBasedOnTheChoosePropertyInCommonDropdown(String property, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        String[] text = property.split("=");
        String propertyName = text[0].trim();
        System.out.println("Property name: " + propertyName);
        String propertyValue = text[1].trim();
        System.out.println("Property value: " + propertyValue);
        Actions act = new Actions(getDriver());

        List<WebElement> Widgets = getDriver().findElements(By.xpath("//gridster-item")); // Getting Widgets

        for (int i = 0; i < Widgets.size(); i++) {
            sleep();
            act.moveToElement(Widgets.get(i));
            int j = i + 1;
            int k = Widgets.size() - i;
            WebElement maximizePie = getDriver().findElement(By.xpath("(//button[contains(@class,'minmax')])[" + j + "]"));
            act.moveToElement(maximizePie);
            act.click().build().perform();
            sleep();
            String elementNameInChart;
            String sourceTagNames = getScenario().getSourceTagNames().iterator().next();
            System.out.println("Chart - " + sourceTagNames);
            if (sourceTagNames.contains("@Bar") || sourceTagNames.contains("@Column")) {
                System.out.println("its Bar or Column Chart");
                elementNameInChart = getDriver().findElement(By.xpath("(//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*)[" + k + "]")).getText();
                assertEquals(elementNameInChart, propertyValue, "All charts are not rendered based on choose common dropdown\n--->TestCase Fail<---");
            } else if (sourceTagNames.contains("Pie") || sourceTagNames.contains("Donut")) {
                System.out.println("its Pie or Donut Chart");
                WebElement Pie = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-data-labels')]/*)[" + j + "]"));
                mouseHover(Pie);
                sleep();
                elementNameInChart = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1])[" + j + "]")).getText();//pie name shown in tooltip when hover in pie
                assertEquals(elementNameInChart, propertyValue, "All charts are not rendered based on choose common dropdown\n--->TestCase Fail<---");
            } else if (sourceTagNames.contains("@StackedBar")) {
                System.out.println("its StackedBar Chart");
                elementNameInChart = getDriver().findElement(By.xpath("(//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*)[" + k + "]")).getText();
                assertEquals(elementNameInChart, propertyName, "All charts are not rendered based on choose common dropdown\n--->TestCase Fail<---");
            } else {
                System.out.println("Element Name is not available");
            }
            getDriver().findElement(By.xpath("(//button[contains(@class,'minmax')])[" + j + "]")).click();
        }
        System.out.println(" All charts are rendered properly\n--->TestCase Pass<---");
    }

    @Then("Widget should not contain filter dropdown {string}")
    public void widgetShouldNotContainFilterDropdown(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        boolean filterDropdown;
        try {
            filterDropdown = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select")).isDisplayed();
        } catch (Exception e) {
            filterDropdown = false;
        }
        System.out.println(filterDropdown);
        assertFalse(filterDropdown, "Widget contain filter dropdown\n--->TestCase Fail<---");
        System.out.println("Widget not contain filter dropdown\n--->TestCase Pass<---");
    }

    @Then("Widget should contain filter dropdown {string}")
    public void widgetShouldContainFilterDropdown(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        boolean filterDropdown;
        try {
            filterDropdown = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select")).isDisplayed();
        } catch (Exception e) {
            filterDropdown = false;
        }
        System.out.println(filterDropdown);
        assertTrue(filterDropdown, "Widget not contain Filter dropdown\n--->TestCase Fail<---");
        System.out.println("Widget contain Filter dropdown\n--->TestCase Pass<---");
    }

    @Then("Widget filter dropdown should be clickable {string}")
    public void widgetFilterDropdownShouldBeClickable(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        boolean optionsList;
        try {
            optionsList = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel")).isDisplayed();
        } catch (Exception e) {
            optionsList = false;
        }
        assertTrue(optionsList, "Dropdown Options list is not shown\n--->TestCase Fail<---");
        System.out.println("Dropdown Options list is shown\n--->TestCase Pass<---");
    }

    @Then("Widget filter dropdown should contain basic property and tagged values {string}")
    public void widgetFilterDropdownShouldContainBasicPropertyAndTaggedValues(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        String groupOne = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]")).getText();
        String groupTwo = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][2]")).getText();
        boolean groupTypes = groupOne.equals("TAGGED VALUES") && groupTwo.equals("BASIC PROPERTIES");
        assertTrue(groupTypes, " Basic property and Tagged value not shown\n--->TestCase Fail<---");
        System.out.println(" Basic property and Tagged value is shown\n--->TestCase Pass<---");
    }

    @Then("Widget filter dropdown should contain enum and boolean type tagged values only {string}")
    public void widgetFilterDropdownShouldContainEnumAndBooleanTypeTaggedValuesOnly(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> expectedTaggedValueNames = moduleTaggedValues();
        String widgetDropdown = getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper'][1]/../..")).getAttribute("class");
        assert widgetDropdown != null;
        if (!widgetDropdown.contains("opened")) {
            getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper'][1]")).click();//widget dropdown
        }
        sleep();
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(dropdownOption.getText());
        }
        sort(taggedValueNames);
        sort(expectedTaggedValueNames);
        System.out.println("actual - " + taggedValueNames);
        System.out.println("expect - " + expectedTaggedValueNames);
        assertEquals(taggedValueNames, expectedTaggedValueNames, "Tagged values not shown properly\n--->TestCase Fail<---");
        System.out.println("Tagged values is shown\n--->TestCase Pass<---");
    }

    @Then("Widget {int} filter dropdown should contain created basic properties only {string} {string}")
    public void widgetFilterDropdownShouldContainCreatedBasicPropertiesOnly(Integer widgetNumber, String basicPropertiesNames, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        String[] expectedBasicPropertiesNames = basicPropertiesNames.split(",");
        System.out.println("Expected - " + Arrays.toString(expectedBasicPropertiesNames));
        sleep();
        By locator = By.xpath("//div[normalize-space(text())='Widget" + widgetNumber + "']/following-sibling::div//span[@class='ng-arrow-wrapper']");
        WaitUtils.waitForClickable(locator).click();


        String basicProperties_Xpath = "//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div";

        int widgetDropdownOptions = getDriver().findElements(By.xpath(basicProperties_Xpath)).size();
        assertEquals(widgetDropdownOptions, 1, "Basic Properties not shown properly\n--->TestCase Fail<---");

        String actualBasicPropertiesNames = getDriver().findElement(By.xpath(basicProperties_Xpath)).getText();
        System.out.println("Actual - " + actualBasicPropertiesNames);

        boolean widgetDropdownList = actualBasicPropertiesNames.equals(expectedBasicPropertiesNames[0]);
        assertTrue(widgetDropdownList, "Basic Properties not shown properly\n--->TestCase Fail<---");
        System.out.println(" Basic Properties is shown\n--->TestCase Pass<---");
    }

    @Then("Validate widget dropdown search properly working {string}")
    public void validateWidgetDropdownSearchProperlyWorking(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select/div//input")).sendKeys("demo");//common dropdown search field
        int dropdownOptionsCount = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div")).size();
        assertEquals(dropdownOptionsCount, 1, "Search result not shown properly\n--->TestCase Fail<---");
        String searchResult = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div")).getText();
        assertEquals(searchResult, "demo", "Search result not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown search working properly\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown should shown inherited properties {string}")
    public void validateDashboardCommonDropdownShouldShownInheritedProperties(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> expectedTaggedValueNames = inheritedTaggedValues();
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> commonDropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement commonDropdownOption : commonDropdownOptions) {
            if (Objects.equals(commonDropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(commonDropdownOption.getText());
        }
        System.out.println("Actual Tagged values - " + taggedValueNames);
        boolean commonDropdownList = expectedTaggedValueNames.containsAll(taggedValueNames) && taggedValueNames.containsAll(expectedTaggedValueNames);
        assertTrue(commonDropdownList, "Tagged values not shown properly\n--->TestCase Fail<---");
        System.out.println("Tagged values is shown\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown should shown technology properties {string}")
    public void validateDashboardCommonDropdownShouldShownTechnologyProperties(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> expected = technologyPropertiesTaggedValues();
        List<String> actual = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            actual.add(dropdownOption.getText());
        }
        sort(expected);
        sort(actual);
        System.out.println("Expected - " + expected);
        System.out.println("Actual - " + actual);
        assertEquals(actual, expected, "Tagged values not shown properly\n--->TestCase Fail<---");
        System.out.println("Tagged values is shown\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown should not shown hidden properties {string} {string}")
    public void validateDashboardCommonDropdownShouldNotShownHiddenProperties(String hiddenProperty, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//span[@class='ng-arrow-wrapper']")).click();//common dropdown
        sleep();
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(dropdownOption.getText());
        }
        boolean dropdownList = !taggedValueNames.contains(hiddenProperty);
        assertTrue(dropdownList, "Hidden Tagged values shown\n--->TestCase Fail<---");
        System.out.println("Hidden Tagged values not shown\n--->TestCase Pass<---");
    }

    @Then("Validate dashboard common dropdown should shown hidden properties {string} {string}")
    public void validateDashboardCommonDropdownShouldShownHiddenProperties(String hiddenProperty, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(dropdownOption.getText());
        }
        boolean dropdownList = taggedValueNames.contains(hiddenProperty);
        assertFalse(dropdownList, "Hidden Tagged values not shown\n--->TestCase Fail<---");
        System.out.println("Hidden Tagged value shown\n--->TestCase Pass<---");
    }

    @Then("Validate widget dropdown should shown hidden basic properties {string} {string}")
    public void validateWidgetDropdownShouldShownHiddenBasicProperties(String hiddenProperty, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        List<String> basicPropertiesNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            basicPropertiesNames.add(dropdownOption.getText());
        }
        boolean dropdownList = basicPropertiesNames.contains(hiddenProperty);
        assertTrue(dropdownList, "Hidden basic properties not shown\n--->TestCase Fail<---");
        System.out.println("Hidden basic properties shown\n--->TestCase Pass<---");
    }

    @Then("Validate widget dropdown should shown not hidden properties {string} {string}")
    public void validateWidgetDropdownShouldShownNotHiddenProperties(String hiddenProperty, String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        List<String> basicPropertiesNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            basicPropertiesNames.add(dropdownOption.getText());
        }
        System.out.println("Togged values shown - " + basicPropertiesNames);
        boolean contains = basicPropertiesNames.contains(hiddenProperty);
        assertFalse(contains, "Hidden properties is shown\n--->TestCase Fail<---");
        System.out.println("Hidden properties is not shown\n--->TestCase Pass<---");
    }

    @Then("Widget dropdown should not contain created other attribute {string} {string}")
    public void widgetDropdownShouldNotContainCreatedOtherAttribute(String propertyName, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        List<String> taggedValuesName = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValuesName.add(dropdownOption.getText());
        }
        System.out.println("Togged values shown - " + taggedValuesName);
        boolean contains = taggedValuesName.contains(propertyName);
        assertFalse(contains, "hidden Property is displayed \n--->TestCase Fail<---");
        System.out.println("hidden Property is not shown\n--->TestCase Pass<---");
    }

    @Then("Validate chart are rendered based on the chosen property {string} {string}")
    public void validateChartAreRenderedBasedOnTheChosenProperty(String property, String testCase) {
        System.out.println(testCase);
        waitForAppReady();
        waitForCommonLoader();
        String[] text = property.split("=");
        String propertyName = text[0].trim();
        System.out.println("Property name: " + propertyName);
        String propertyValue = text[1].trim().toLowerCase();
        System.out.println("Property value: " + propertyValue);
        String elementNameInChart = null;

        if (ChartSteps.ChartType.contains("Bar") || ChartSteps.ChartType.contains("Column")) {
            elementNameInChart = getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*")).getText().toLowerCase();
        } else if (ChartSteps.ChartType.contains("Donut") || ChartSteps.ChartType.contains("Pie")) {
            WebElement chart = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
            mouseHover(chart);
            elementNameInChart = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]")).getText().toLowerCase();//pie name shown in tooltip when hover in pie
        } else {
            System.out.println("Undefined Chart Type");
        }
        System.out.println("Actual chart Names: " + elementNameInChart);
        assertEquals(elementNameInChart, propertyValue, "Charts not rendered properly\n--->TestCase Fail<---");
        System.out.println("Charts rendered properly\n--->TestCase Pass<---");
    }

    @Then("Detailed reports table should be shown based on chosen property in widget dropdown {string} {string}")
    public void detailedReportsTableShouldBeShownBasedOnChosenPropertyInWidgetDropdown(String property, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        String[] text = property.split("=");
        String propertyName = text[0].trim();
        System.out.println("Property name: " + propertyName);
        String propertyValue = text[1].trim();
        System.out.println("Property value: " + propertyValue);
        WebElement tableSeries = getDriver().findElement(By.xpath("//label[contains(text(),' Applied Filters :')]//following-sibling::div/span/span"));//Table series value
        String tableSeriesValue = tableSeries.getText();
        System.out.println("Actual Table Series Value: " + tableSeriesValue);
        assertEquals(tableSeriesValue, propertyValue, "Table is not render properly\n--->TestCase Fail<---");
        System.out.println("Table is render properly\n--->TestCase Pass<---");
    }

    @Then("Chart and legend color should be shown based on property chosen {string}")
    public void chartAndLegendColorShouldBeShownBasedOnPropertyChosen(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        WebElement legend = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[2]"));
        String legendColor = Color.fromString(legend.getCssValue("fill")).asHex();
        System.out.println("Actual Legend Color: " + legendColor);
        WebElement chart = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-series highcharts-series')]//*"));
        String chartColor = Color.fromString(chart.getCssValue("fill")).asHex();
        System.out.println("Actual Chart Color: " + chartColor);
        boolean colors = legendColor.equals(chartColor) && legendColor.equals(ModelingLanguageSteps.color);
        assertTrue(colors, "Chart and Legend color is not show properly\n--->TestCase Fail<---");
        System.out.println("Chart and Legend color is show properly\n--->TestCase Pass<---");

    }

    @Then("Widget dropdown should not contain tagged values {string}")
    public void widgetDropdownShouldNotContainTaggedValues(String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        String groupOne = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]")).getText();
        boolean groupTypes = groupOne.equals("BASIC PROPERTIES");
        assertTrue(groupTypes, "Tagged value shown\n--->TestCase Fail<---");
        System.out.println("Tagged value is not  shown\n--->TestCase Pass<---");
    }

    @Then("Dashboard dropdown should not contain created other attribute {string} {string}")
    public void dashboardDropdownShouldNotContainCreatedOtherAttribute(String propertyName, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//span[@class='ng-arrow-wrapper']")).click();//dashboard dropdown
        List<String> taggedValuesName = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValuesName.add(dropdownOption.getText());
        }
        boolean dropdownList = !taggedValuesName.contains(propertyName);
        assertTrue(dropdownList, "Other attributes properties is shown\n--->TestCase Fail<---");
        System.out.println("Other attributes properties is not shown\n--->TestCase Pass<---");
    }

    @Then("Dashboard dropdown should contains tagged values based on stereotype {string} {string}")
    public void dashboardDropdownShouldContainsTaggedValuesBasedOnStereotype(String stereotype, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(dropdownOption.getText());
        }
        sort(taggedValueNames);
        boolean dropdownList;
        switch (stereotype) {
            case "Module" -> {
                System.out.println("Stereotype - Module");
                System.out.println("Actual - " + taggedValueNames);
                List<String> expected = moduleTaggedValues();
                sort(expected);
                System.out.println("Expected - " + expected);
                dropdownList = taggedValueNames.equals(expected);
            }
            case "ProlTask" -> {
                System.out.println("Stereotype - ProlTask");
                System.out.println("Actual - " + taggedValueNames);
                List<String> expected = prolTaskTaggedValues();
                sort(expected);
                System.out.println("Expected - " + expected);

                dropdownList = taggedValueNames.equals(expected);
            }

            default -> throw new IllegalStateException("Unexpected value: " + stereotype);
        }
        assertTrue(dropdownList, "Tagged values not shown properly\n--->TestCase Fail<---");
        System.out.println("Tagged values is shown\n--->TestCase Pass<---");
    }

    @Then("Widget dropdown should contains tagged values based on stereotype {string} {string}")
    public void widgetDropdownShouldContainsTaggedValuesBasedOnStereotype(String stereotype, String testCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(testCase);
        String widgetDropdown = getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper'][1]/../..")).getAttribute("class");
        assert widgetDropdown != null;
        if (!widgetDropdown.contains("opened")) {
            getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper'][1]")).click();//widget dropdown
        }
        sleep();
        List<String> taggedValueNames = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));
        for (WebElement dropdownOption : dropdownOptions) {
            if (Objects.equals(dropdownOption.getAttribute("role"), "group")) break;
            taggedValueNames.add(dropdownOption.getText());
        }
        sort(taggedValueNames);
        boolean dropdownList;
        switch (stereotype) {
            case "Module" -> {
                System.out.println("Stereotype - Module");
                System.out.println("Actual - " + taggedValueNames);
                List<String> expected = moduleTaggedValues();
                sort(expected);
                System.out.println("Expected - " + expected);
                dropdownList = taggedValueNames.equals(expected);
            }
            case "ProlTask" -> {
                System.out.println("Stereotype - ProlTask");
                System.out.println("Actual - " + taggedValueNames);
                List<String> expected = prolTaskTaggedValues();
                sort(expected);
                System.out.println("Expected - " + expected);

                dropdownList = taggedValueNames.equals(expected);
            }

            default -> throw new IllegalStateException("Unexpected value: " + stereotype);
        }
        assertTrue(dropdownList, "Tagged values not shown properly\n--->TestCase Fail<---");
        System.out.println("Tagged values is shown\n--->TestCase Pass<---");
    }

    @Then("Validate widget dropdown should be contains created basic property {string} {string}")
    public void validateWidgetDropdownShouldBeContainsCreatedBasicProperty(String basicPropertyName, String TestCase) {
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        System.out.println(TestCase);
        getDriver().findElement(By.xpath("//app-navigate-charts-page//ng-select")).click();// Widget DropDown
        List<WebElement> basicProperties = getDriver().findElements(By.xpath("//app-navigate-charts-page//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));// Under the Basic Properties in Dropdown
        assert basicProperties.size() == 1 : "Expected only one element, but found " + basicProperties.size();
        System.out.println("Shown Property - " + basicProperties.get(0).getText());
        assert basicProperties.get(0).getText().equals(basicPropertyName) : "Properties Name not shown Properly";
    }

}
