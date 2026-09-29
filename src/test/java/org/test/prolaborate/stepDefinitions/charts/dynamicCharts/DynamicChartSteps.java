package org.test.prolaborate.stepDefinitions.charts.dynamicCharts;


import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.Color;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.ModelingLanguageSteps;
import prolaborate.utils.WaitUtils;

import java.util.*;
import java.util.stream.Collectors;

import static org.test.prolaborate.hooks.Hooks.getScenario;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class DynamicChartSteps extends BaseSteps {


    @Then("Dashboard should not contain common dropdown")
    public void dashboard_should_not_contain_common_dropdown() {
        waitForAppReady();
        waitForCommonLoader();

        boolean commonDropdown = isDisplayed(By.xpath("//div[contains(@class,'dashboard-common-filter')]"));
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

        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[contains(@class,'dashboard-common-filter')]//span[@class='ng-arrow-wrapper']")).click();//common dropdown
        boolean optionsList = isDisplayed(By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel"));
        assertTrue(optionsList, "Dropdown Options list is not shown\n--->TestCase Fail<---");
        System.out.println("Dropdown Options list is shown\n--->TestCase Pass<---");
    }

    @Then("Dashboard common dropdown should contain basic property and tagged values")
    public void dashboardCommonDropdownShouldContainBasicPropertyAndTaggedValues() {
        waitForCommonLoader();

        String xpath = "//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group']";

        assertEquals(
                getDriver().findElement(By.xpath(xpath + "[1]")).getText().trim(),
                "TAGGED VALUES",
                "Tagged Values group is not displayed."
        );

        assertEquals(
                getDriver().findElement(By.xpath(xpath + "[2]")).getText().trim(),
                "BASIC PROPERTIES",
                "Basic Properties group is not displayed."
        );
    }

    @Then("Dashboard common dropdown should display following tagged values:")
    public void dashboardCommonDropdownShouldDisplayFollowingTaggedValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> actual = new ArrayList<>();

        List<String> expected = table.asMaps().stream()
                .map(row -> row.get("Tagged Values"))
                .collect(Collectors.toList());

        List<WebElement> options = getDriver().findElements(By.xpath(
                "//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][1]/following-sibling::div"));

        for (WebElement option : options) {
            if ("group".equals(option.getAttribute("role"))) {
                break;
            }
            actual.add(option.getText().trim());
        }

        Collections.sort(actual);
        Collections.sort(expected);

        assertEquals(actual, expected,
                "Tagged values not shown properly\n--->TestCase Fail<---");
    }

    @Then("Dashboard common dropdown should display following basic properties:")
    public void dashboardCommonDropdownShouldDisplayFollowingBasicProperties(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> actual = new ArrayList<>();

        List<String> expected = table.asMaps().stream()
                .map(row -> row.get("Basic Properties"))
                .collect(Collectors.toList());

        List<WebElement> options = getDriver().findElements(By.xpath(
                "//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));

        for (WebElement option : options) {
            if ("group".equals(option.getAttribute("role"))) {
                break;
            }
            actual.add(option.getText().trim());
        }

        Collections.sort(actual);
        Collections.sort(expected);

        assertEquals(actual, expected,
                "Basic Properties not shown properly\n--->TestCase Fail<---");
    }

    @Then("Dashboard common dropdown should contain reset to default option")
    public void dashboardCommonDropdownShouldContainResetToDefaultOption() {
        waitForCommonLoader();

        By resetOption = By.xpath("//div[@role='option']//span[normalize-space()='Reset to default']");

        assertFalse(
                getDriver().findElements(resetOption).isEmpty(),
                "Reset to default option is unavailable."
        );

    }

    @Then("Dashboard common dropdown search should properly working for multi language")
    public void dashboardCommonDropdownSearchShouldProperlyWorkingForMultiLanguage(DataTable table) {
        waitForCommonLoader();

        List<String> expected = table.asMaps().stream()
                .map(row -> row.get("InputData"))
                .toList();

        final By searchField = By.xpath("//div[contains(@class,'dashboard-common-filter')]//input");
        final By dropdownOptions = By.xpath("//div[contains(@class,'dashboard-common-filter')]//ng-dropdown-panel//div[@role='option']");

        WebElement searchBox = getDriver().findElement(searchField);

        for (String expectedValue : expected) {

            searchBox.clear();
            searchBox.sendKeys(expectedValue);
            sleep();

            List<WebElement> options = getDriver().findElements(dropdownOptions);

            assertEquals(options.size(), 1, "Expected exactly one result for search: " + expectedValue);

            assertEquals(options.get(0).getText().trim(), expectedValue, "Incorrect search result for: " + expectedValue);
        }
    }

    @Then("Validate all charts are rendered based on the choose property in common dropdown {string}")
    public void validateAllChartsAreRenderedBasedOnTheChoosePropertyInCommonDropdown(String property) {
        waitForCommonLoader();

        String[] text = property.split("=");
        String propertyName = text[0].trim();
        System.out.println("Property name: " + propertyName);
        String propertyValue = text[1].trim();
        System.out.println("Property value: " + propertyValue);
        Actions act = new Actions(getDriver());

        List<WebElement> widgets = getDriver().findElements(By.xpath("//gridster-item")); // Getting widgets

        for (int i = 0; i < widgets.size(); i++) {
            sleep();
            act.moveToElement(widgets.get(i));
            int j = i + 1;
            int k = widgets.size() - i;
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

    @Then("Widget should not contain filter dropdown")
    public void widgetShouldNotContainFilterDropdown() {
        waitForCommonLoader();

        boolean filterDropdown = isDisplayed(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select"));
        assertFalse(filterDropdown, "Widget contain filter dropdown\n--->TestCase Fail<---");
        System.out.println("Widget not contain filter dropdown\n--->TestCase Pass<---");
    }

    @Then("Widget should contain filter dropdown")
    public void widgetShouldContainFilterDropdown() {
        waitForCommonLoader();

        boolean filterDropdown = isDisplayed(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select"));
        assertTrue(filterDropdown, "Widget not contain Filter dropdown\n--->TestCase Fail<---");
        System.out.println("Widget contain Filter dropdown\n--->TestCase Pass<---");
    }

    @Then("Widget filter dropdown should be clickable")
    public void widgetFilterDropdownShouldBeClickable() {
        waitForCommonLoader();

        getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        boolean optionsList  = isDisplayed(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel"));;
        assertTrue(optionsList, "Dropdown Options list is not shown\n--->TestCase Fail<---");
        System.out.println("Dropdown Options list is shown\n--->TestCase Pass<---");
    }

    @Then("Widget filter dropdown should contain basic property and tagged values")
    public void widgetFilterDropdownShouldContainBasicPropertyAndTaggedValues() {
        waitForCommonLoader();

        String xpath = "//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group']";

        assertEquals(
                getDriver().findElement(By.xpath(xpath + "[1]")).getText().trim(),
                "TAGGED VALUES",
                "Tagged Values group is not displayed."
        );

        assertEquals(
                getDriver().findElement(By.xpath(xpath + "[2]")).getText().trim(),
                "BASIC PROPERTIES",
                "Basic Properties group is not displayed."
        );
    }

    @Then("Widget filter dropdown should display following tagged values:")
    public void widgetFilterDropdownShouldDisplayFollowingTaggedValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> actual = new ArrayList<>();

        List<String> expected = table.asMaps().stream()
                .map(row -> row.get("Tagged Values"))
                .collect(Collectors.toList());

        List<WebElement> options = getDriver().findElements(By.xpath(
                "//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div"));

        for (WebElement option : options) {
            if ("group".equals(option.getAttribute("role"))) {
                break;
            }
            actual.add(option.getText().trim());
        }

        Collections.sort(actual);
        Collections.sort(expected);

        assertEquals(actual, expected,
                "Tagged values not shown properly\n--->TestCase Fail<---");
    }

    @Then("Widget filter dropdown should display following basic properties:")
    public void widgetFilterDropdownShouldDisplayFollowingBasicProperties(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> actual = new ArrayList<>();

        List<String> expected = table.asMaps().stream()
                .map(row -> row.get("Basic Properties"))
                .collect(Collectors.toList());

        List<WebElement> options = getDriver().findElements(By.xpath(
                "//app-navigate-charts-page//ng-dropdown-panel//div[@role='group'][2]//following-sibling::div"));

        for (WebElement option : options) {
            if ("group".equals(option.getAttribute("role"))) {
                break;
            }
            actual.add(option.getText().trim());
        }

        Collections.sort(actual);
        Collections.sort(expected);

        assertEquals(actual, expected,
                "Basic Properties not shown properly\n--->TestCase Fail<---");
    }

    @Then("Widget {int} filter dropdown should contain created basic properties only {string}")
    public void widgetFilterDropdownShouldContainCreatedBasicPropertiesOnly(Integer widgetNumber, String basicPropertiesNames) {
        waitForCommonLoader();

        List<String> expectedProperties = Arrays.stream(basicPropertiesNames.split(","))
                .map(String::trim)
                .toList();

        By widgetDropdown = By.xpath(
                "//div[normalize-space()='Widget" + widgetNumber + "']" +
                        "/following-sibling::div//span[@class='ng-arrow-wrapper']");

        WaitUtils.waitForClickable(widgetDropdown).click();

        By propertyOptions = By.xpath(
                "//div[text()=' View ']/following-sibling::div" +
                        "//ng-select//ng-dropdown-panel//div[@role='group'][2]/following-sibling::div");

        List<WebElement> options = Collections.singletonList(waitUntilVisible(propertyOptions));

        List<String> actualProperties = options.stream()
                .map(e -> e.getText().trim())
                .filter(text -> !text.isEmpty())
                .toList();

        assertEquals(actualProperties, expectedProperties, "Basic Properties displayed are incorrect.");
    }

    @Then("Validate widget dropdown search properly working {string}")
    public void validateWidgetDropdownSearchProperlyWorking(String testCase) {
        waitForCommonLoader();
        
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select/div//input")).sendKeys("demo");//common dropdown search field
        int dropdownOptionsCount = getDriver().findElements(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div")).size();
        assertEquals(dropdownOptionsCount, 1, "Search result not shown properly\n--->TestCase Fail<---");
        String searchResult = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div")).getText();
        assertEquals(searchResult, "demo", "Search result not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown search working properly\n--->TestCase Pass<---");
    }

    @Then("Dashboard common dropdown should not contains following property {string}")
    public void dashboardCommonDropdownShouldNotContainsFollowingProperty(String hiddenProperty) {
        waitForCommonLoader();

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

    @Then("Detailed reports table should be shown based on chosen property in widget dropdown {string} {string}")
    public void detailedReportsTableShouldBeShownBasedOnChosenPropertyInWidgetDropdown(String property, String testCase) {
        waitForCommonLoader();
        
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

    @Then("Chart and legend color should be shown based on property chosen")
    public void chartAndLegendColorShouldBeShownBasedOnPropertyChosen() {
        waitForCommonLoader();

        WebElement legend = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[2]"));
        WebElement chart = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-series highcharts-series')]//*"));

        String legendColor = Color.fromString(legend.getCssValue("fill")).asHex();
        String chartColor = Color.fromString(chart.getCssValue("fill")).asHex();

        System.out.println("Actual Legend Color: " + legendColor);
        System.out.println("Actual Chart Color: " + chartColor);
        assertEquals(
                legendColor, chartColor,
                "Legend colour and chart colour do not match.");
        assertEquals(
                legendColor, ModelingLanguageSteps.color,
                "Legend colour does not match the selected property colour.");
    }

    @Then("Widget dropdown should not contain tagged values")
    public void widgetDropdownShouldNotContainTaggedValues() {
        waitForCommonLoader();

        getDriver().findElement(By.xpath("//div[text()=' View ']/following::span[@class='ng-arrow-wrapper']")).click();//widget dropdown
        String groupOne = getDriver().findElement(By.xpath("//div[text()=' View ']/following-sibling::div//ng-select//ng-dropdown-panel//div[@role='group'][1]")).getText();
        boolean groupTypes = groupOne.equals("BASIC PROPERTIES");
        assertTrue(groupTypes, "Tagged value shown\n--->TestCase Fail<---");
        System.out.println("Tagged value is not  shown\n--->TestCase Pass<---");
    }
}
