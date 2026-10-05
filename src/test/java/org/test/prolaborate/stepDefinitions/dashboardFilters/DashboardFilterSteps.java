package org.test.prolaborate.stepDefinitions.dashboardFilters;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.apache.commons.lang3.StringUtils;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.*;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.ChartSteps;

import java.util.*;
import java.util.List;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.*;
import static prolaborate.utils.WaitUtils.*;

public class DashboardFilterSteps extends BaseSteps {

    By panelLocator = By.xpath("//app-dashboard-filter-panel");

    private static final Map<String, List<String>> TAGGED_VALUES = Map.of(

            "Module", List.of(
                    "äöüandß",
                    "boolean",
                    "Date",
                    "demo",
                    "أهلًاسهلًا",
                    "Добропожаловать",
                    "Started Date",
                    "Integer",
                    "End Date",
                    "Iteration",
                    "Prol Priority",
                    "Prol Status",
                    "Release Versions",
                    "String",
                    "Float",
                    "Decimal",
                    "Double"
            ),

            "ProlTask", List.of(
                    "Activity Type",
                    "Assigned To",
                    "Assignee",
                    "Component",
                    "Started Date",
                    "End Date",
                    "Iteration",
                    "Prol Priority",
                    "Prol Status",
                    "Release Versions",
                    "demo",
                    "Date",
                    "String",
                    "Estimate"
            ),

            "ArchiMate_ApplicationComponent", List.of(
                    "boolean",
                    "demo",
                    "أهلًاسهلًا",
                    "äöüandß",
                    "Добропожаловать",
                    "Date",
                    "Started Date",
                    "End Date",
                    "String",
                    "Integer",
                    "Float",
                    "Decimal",
                    "Double"
            ),

            "ArchiMate_ApplicationCollaboration", List.of(
                    "boolean",
                    "demo",
                    "أهلًاسهلًا",
                    "äöüandß",
                    "Добропожаловать",
                    "Date",
                    "Started Date",
                    "End Date",
                    "Active",
                    "Go live",
                    "Sun set",
                    "End of Life",
                    "String",
                    "Integer",
                    "Float",
                    "Decimal",
                    "Double"
            )
    );

    private String[] getAxisLabels(String widgetTitle) {

        String xpath;

        if (widgetTitle == null || widgetTitle.isBlank()) {
            xpath = "//*[contains(@data-test,'-xaxis-label')]/*";
        } else {
            xpath =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[contains(@data-test,'-xaxis-label')]/*";
        }

        List<WebElement> chartParts = getDriver().findElements(By.xpath(xpath));

        String[] actual = new String[chartParts.size()];

        for (int i = 0; i < chartParts.size(); i++) {
            actual[i] = chartParts.get(i)
                    .getText()
                    .trim()
                    .toLowerCase();
        }

        return actual;
    }

    private String[] getBubbleLabels(String widgetTitle) {

        String chartNodeLocator;
        String tooltipLocator;

        if (widgetTitle == null || widgetTitle.isBlank()) {
            chartNodeLocator = "//*[@data-test='chart-node']";
            tooltipLocator = "//*[contains(@class,'highcharts-tooltip')]//h4";
        } else {
            chartNodeLocator =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[@data-test='chart-node']";
            tooltipLocator =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[contains(@class,'highcharts-tooltip')]//h4";
        }

        List<WebElement> chartParts = getDriver().findElements(
                By.xpath(chartNodeLocator)
        );

        String[] actual = new String[chartParts.size()];

        int i = 0;

        for (WebElement chartPart : chartParts) {
            mouseHover(chartPart);

            WebElement tooltip = waitUntilVisible(
                    By.xpath(tooltipLocator)
            );

            actual[i++] = tooltip.getText()
                    .split("\n")[0]
                    .replace("●", "")
                    .trim()
                    .toLowerCase();
        }

        return actual;
    }

    private String[] getLifecycleLabels(String widgetTitle) {

        String YAxisLabelLocator;

        if (widgetTitle == null || widgetTitle.isBlank()) {
            YAxisLabelLocator = "//*[@data-test='advanced-road-map-yaxis-labels-0']/*";
        } else {
            YAxisLabelLocator =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[@data-test='advanced-road-map-yaxis-labels-0']/*";
        }

        List<WebElement> chartParts = getDriver().findElements(
                By.xpath(YAxisLabelLocator)
        );

        String[] actual = new String[chartParts.size()];

        for (int i = 0; i < chartParts.size(); i++) {
            actual[i] = chartParts.get(i)
                    .getText()
                    .trim()
                    .toLowerCase();
        }

        return actual;
    }

    private String[] getNestedPieLabels() {

        List<WebElement> chartParts = getDriver().findElements(
                By.xpath("//*[starts-with(@class,'highcharts-label highcharts-data-label')]//*[local-name()='textPath']")
        );

        String[] actual = new String[chartParts.size()];

        for (int i = 0; i < chartParts.size(); i++) {
            actual[i] = chartParts.get(i)
                    .getText()
                    .trim()
                    .toLowerCase();
        }

        return actual;
    }

    private String[] getDefaultChartLabels(String widgetTitle) {

        String labelLocator;
        String tooltipLocator;

        if (widgetTitle == null || widgetTitle.isBlank()) {
            labelLocator = "//*[@data-test='chart-label']";
            tooltipLocator = "//*[contains(@class,'highcharts-tooltip')]/*/*[1]";
        } else {
            labelLocator =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[@data-test='chart-label']";
            tooltipLocator =
                    "//span[normalize-space()='" + widgetTitle + "']" +
                            "/ancestor::div[contains(@class,'widget-header')]" +
                            "/following-sibling::div[contains(@class,'widget-content')]" +
                            "//*[contains(@class,'highcharts-tooltip')]/*/*[1]";
        }
        waitUntilVisible(By.xpath(labelLocator));

        List<WebElement> chartParts = getDriver().findElements(
                By.xpath(labelLocator)
        );

        String[] actual = new String[chartParts.size()];

        for (int i = 0; i < chartParts.size(); i++) {
            mouseHover(chartParts.get(i));
            WebElement elementName = getDriver().findElement(By.xpath(tooltipLocator));
            actual[i] = elementName.getText().toLowerCase();
        }

        return actual;
    }

    private String[] getChartLabels() {

        return switch (ChartSteps.ChartType.toLowerCase()) {
            case "bar", "stacked bar", "column", "stacked column" -> getAxisLabels(null);
            case "bubble" -> getBubbleLabels(null);
            case "lifecycle road map" -> getLifecycleLabels(null);
            case "nested pie" -> getNestedPieLabels();
            default -> getDefaultChartLabels(null);
        };
    }

    @Then("Chart should render based on following {string}")
    public void chartShouldRenderBasedOnFollowing(@NonNull String expectedValue) {

        waitForAppReady();
        waitForCommonLoader();

        String[] expected = Arrays.stream(expectedValue.split(","))
                .map(String::trim)
                .map(String::toLowerCase)
                .toArray(String[]::new);

        String[] actual = getChartLabels();

        Arrays.sort(expected);
        Arrays.sort(actual);

        System.out.println("Actual   : " + Arrays.toString(actual));
        System.out.println("Expected : " + Arrays.toString(expected));

        assertEquals(actual.length, expected.length,
                "Chart rendered with unexpected number of items");

        assertTrue(Arrays.equals(expected, actual),
                "Chart not rendered based on applied filter");
    }

    @Then("{string} Chart in {string} widget should render based on following {string}")
    public void chartInWidgetShouldRenderBasedOnFollowing(String chart, String widgetTitle,
                                                          String expectedValue) {
        waitForAppReady();
        waitForCommonLoader();

        String[] expected = Arrays.stream(expectedValue.split(","))
                .map(String::trim)
                .map(String::toLowerCase)
                .toArray(String[]::new);

        String[] actual = new String[0];
        switch (chart.toLowerCase()) {
            case "bar", "stacked bar", "column", "stacked column" -> actual = getAxisLabels(widgetTitle);
            case "bubble" -> actual = getBubbleLabels(widgetTitle);
            case "lifecycle road map" -> actual = getLifecycleLabels(widgetTitle);
            case "nested pie" -> getNestedPieLabels();
            default -> actual = getDefaultChartLabels(widgetTitle);
        }

        Arrays.sort(expected);
        Arrays.sort(actual);

        System.out.println("Actual   : " + Arrays.toString(actual));
        System.out.println("Expected : " + Arrays.toString(expected));

        assertEquals(actual.length, expected.length,
                "Chart rendered with unexpected number of items");

        assertTrue(Arrays.equals(expected, actual),
                "Chart not rendered based on applied filter");

    }

    @Then("Filter panel should be visible")
    public void filterPanelShouldBeVisible() {
        WebElement filterPanel = getDriver().findElement(panelLocator);
        waitForCommonLoader();
        assert filterPanel.isDisplayed() : "Modal window is Not Displayed \n ---> TestCase Fail";
    }

    @Then("Filter panel should have all the appropriate fields")
    public void filterPanelShouldHaveAllTheAppropriateFields() {

        WebElement panel = waitUntilVisible(panelLocator);

        // Header
        WebElement header = panel.findElement(By.xpath(".//div[contains(@class,'header')]//*[text()='FILTERS']"));

        // Clear All button
        WebElement clearAllBtn = panel.findElement(By.xpath(".//button[normalize-space()='Clear All']"));

        // Close button (chevron)
        WebElement closeBtn = panel.findElement(By.xpath(".//button[@aria-label='Close']"));

        WebElement stereotypeField = panel.findElement(
                By.xpath(".//label[contains(.,'Stereotype*')]/following::ng-select[1]"));

        WebElement addFilterButton = panel.findElement(By.xpath(".//button[normalize-space()='Add Filter (0/15)']"));

        // Footer buttons
        WebElement applyBtn = panel.findElement(By.xpath(".//button[normalize-space()='Apply']"));
        WebElement cancelBtn = panel.findElement(By.xpath(".//button[normalize-space()='Cancel']"));

        assertTrue(header.isDisplayed(), "Header 'FILTERS' not visible");
        assertTrue(clearAllBtn.isDisplayed(), "Clear All button missing");
        assertTrue(closeBtn.isDisplayed(), "Close button missing");
        assertTrue(addFilterButton.isDisplayed(), "Add Filter button missing");
        assertTrue(addFilterButton.getText().contains("0/15"), "Add Filter count incorrect");
        assertTrue(applyBtn.isDisplayed(), "Apply button missing");
        assertTrue(cancelBtn.isDisplayed(), "Cancel button missing");
        assertTrue(stereotypeField.isDisplayed(), "Stereotype field not available\n--->TestCase Fail<---");
        assertTrue(addFilterButton.isDisplayed(), "Add Filter Button not available\n--->TestCase Fail<---");
    }

    @Then("Validate tooltip should be displayed on {string} info icon")
    public void validateTooltipShouldBeDisplayedOnInfoIcon(@NonNull String field) {
        waitForAppReady();

        WebElement helpIcon = getDriver().findElement(By.xpath("//label/span[text()='" + field + "']/following-sibling::*//button"));
        mouseHover(helpIcon);
        WebElement filterByConditionsInfoIconTooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window"));
        System.out.println("Tooltip Text : " + filterByConditionsInfoIconTooltipText.getText());
        switch (field) {
            case "Filter by Property", "Filter by Conditions" ->
                    assertEquals(filterByConditionsInfoIconTooltipText.getText(), "Filter the elements further based on their properties and values.", "ToolTip Text not shown properly\n--->TextCase Fail");
            case "Display Result Based On" ->
                    assertEquals(filterByConditionsInfoIconTooltipText.getText(), "The output is shown based on the below selection", "ToolTip Text not shown properly\n--->TextCase Fail");
            case "Symbol" ->
                    assertEquals(filterByConditionsInfoIconTooltipText.getText(), "Choose a symbol associated with output", "ToolTip Text not shown properly\n--->TextCase Fail");
            case "Prefix/Suffix" ->
                    assertEquals(filterByConditionsInfoIconTooltipText.getText(), "Specify the position of symbol", "ToolTip Text not shown properly\n--->TextCase Fail");
            default -> assertEquals("Test", "Automation", "Undefined Filed \n Testcase Fail");
        }

    }

    @Then("Basic properties should contain following values {string}")
    public void basicPropertiesShouldContainFollowingValues(@NonNull String Values) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = new ArrayList<>(List.of(Values.split(",")));
        List<String> actual = new ArrayList<>();

        List<WebElement> basicProperties = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[normalize-space()='Basic Properties']//following-sibling::div"));
        assertEquals(basicProperties.size(), 2, "Properties Count is incorrect\n--->TestCase Fail<---");
        for (int i = 0; i < expected.size(); i++) {
            actual.add(basicProperties.get(i).getText().trim());
        }
        sort(expected);
        sort(actual);
        assertEquals(actual, expected);
    }

    @Then("Tagged values should list based on {string} stereotype")
    public void taggedValuesShouldListBasedOnStereotype(String stereotype) {

        waitForAppReady();

        List<String> actualTaggedValues = new ArrayList<>();

        List<WebElement> taggedValues = getDriver().findElements(
                By.xpath("//ng-dropdown-panel//div[@role='group'][1]//following-sibling::div")
        );

        for (WebElement taggedValue : taggedValues) {

            if ("group".equals(taggedValue.getAttribute("role"))) {
                break;
            }

            actualTaggedValues.add(taggedValue.getText().trim());
        }

        List<String> expectedTaggedValues = new ArrayList<>(
                TAGGED_VALUES.getOrDefault(stereotype, Collections.emptyList())
        );

        sort(expectedTaggedValues);
        sort(actualTaggedValues);

        assertEquals(actualTaggedValues, expectedTaggedValues,
                "Tagged values are not displayed properly for stereotype : "
                        + stereotype + "\n--->TestCase Fail<---"
        );
    }

    @Then("Dropdown search should be properly work")
    public void dropdownSearchShouldBeProperlyWork() {
        waitForAppReady();

        List<String> expectedTaggedValueNames = new ArrayList<>(
                TAGGED_VALUES.getOrDefault("ArchiMate_ApplicationCollaboration", Collections.emptyList()));
        List<String> matchedOptionCount = new ArrayList<>();
        for (String value : expectedTaggedValueNames) {
            matchedOptionCount.clear();
            WebElement filterPanel = getDriver().findElement(panelLocator);
            WebElement searchField = filterPanel.findElement(By.xpath(".//label[normalize-space()='PROPERTY']/following-sibling::ng-select//input"));
            searchField.sendKeys(value);
            System.out.println("Input value " + value);
            sleep();
            List<WebElement> listAfterSearch = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[@role='option']"));
            for (WebElement text : listAfterSearch) {
                if (text.getText().contains(value)) {
                    matchedOptionCount.add(text.getText());
                }
            }
            int dropdownOptionsCount = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[@role='option']")).size();
            assertEquals(dropdownOptionsCount, matchedOptionCount.size(), "Search result not shown properly\n--->TestCase Fail<---");
            searchField.clear();
        }
    }

    @Then("Selected property should be displayed in dropdown field {string}")
    public void selectedPropertyShouldBeDisplayedInDropdownField(String expectedText) {
        waitForCommonLoader();

        WebElement filterPanel = getDriver().findElement(panelLocator);
        String selectedValue = filterPanel.findElement(By.xpath(".//label[normalize-space()='PROPERTY']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]")).getText();
        assertEquals(selectedValue, expectedText, "selected property not shown\n--->TestCase Fail<---");
    }

    @Then("Condition dropdown should contain following {string}")
    public void conditionDropdownShouldContainFollowing(@NonNull String expectedValues) {

        List<String> expected = new ArrayList<>(List.of(expectedValues.split(",")));

        waitForCommonLoader();
        List<WebElement> matchTypes = getDriver().findElements(By.xpath("//ng-dropdown-panel//div[@role='option']"));
//        assertEquals(matchTypes.size(), 2, "Types Count is incorrect\n--->TestCase Fail<---");
        for (int i = 0; i < expected.size(); i++) {
            assertEquals(matchTypes.get(i).getText().trim().toLowerCase(), expected.get(i).toLowerCase(), "Match Type mismatch at index " + i + " ---> TestCase Fail <---");
        }
    }

    @Then("Selected condition should be displayed in dropdown field {string}")
    public void selectedConditionShouldBeDisplayedInDropdownField(String expectedText) {

        WebElement filterPanel = getDriver().findElement(panelLocator);
        String selectedValue = filterPanel.findElement(By.xpath(".//label[normalize-space()='CONDITION']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]")).getText();
        assertTrue(selectedValue.equalsIgnoreCase(expectedText), "selected Type not shown\n--->TestCase Fail<---");
    }

    @Then("Filter Value field should be as a text input field")
    public void filterValueFieldShouldBeAsATextInputField() {
        waitForAppReady();

        WebElement panel = waitUntilVisible(panelLocator);
        WebElement valueField = panel.findElement(By.xpath(".//label[normalize-space()='VALUE']/following-sibling::ng-select"));
        String classAttr = valueField.getAttribute("class");

        assert classAttr != null;
        assertTrue(classAttr.contains("ng-select-tag"), "Expected is Input but its Dropdown");
    }

    @Then("selected filter values {string} should be displayed as tags")
    public void selectedFilterValuesShouldBeDisplayedAsTags(String expectedTagValues) {

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement valueField = panel.findElement(By.xpath(".//label[normalize-space()='VALUE']/following-sibling::ng-select"));

        List<WebElement> taggedItems = valueField.findElements(By.cssSelector("span.ng-value-label"));
        List<WebElement> removeIcons = valueField.findElements(By.cssSelector("span.ng-value-icon"));

        List<String> actualValues = taggedItems.stream()
                .map(e -> e.getText().trim())
                .toList();

        List<String> expectedValues = Arrays.stream(expectedTagValues.split(","))
                .map(String::trim)
                .toList();

        assertEquals(actualValues, expectedValues,
                "Selected tag values are not displayed correctly\n--->TestCase Fail<---");
        assertEquals(removeIcons.size(), expectedValues.size(),
                "Remove icon count mismatch\n--->TestCase Fail<---");
    }

    @Then("Filter Value field should be as a dropdown field")
    public void filterValueFieldShouldBeAsADropdownField() {

        WebElement panel = waitUntilVisible(panelLocator);

        WebElement valueField = panel.findElement(By.xpath(".//label[normalize-space()='VALUE']/following-sibling::ng-select"));
        String classAttr = valueField.getAttribute("class");

        assert classAttr != null;
        assertFalse(classAttr.contains("ng-select-tag"), "Expected is Dropdown but its Input");
    }

    @Then("Value dropdown should contain following {string}")
    public void valueDropdownShouldContainFollowing(@NonNull String expectedValues) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = new ArrayList<>(List.of(expectedValues.split(",")));
        List<String> actualList = new ArrayList<>();
        getDriver().findElement(By.xpath("//label[normalize-space()='VALUE']//following-sibling::ng-select")).click();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//div[contains(@class,'ng-dropdown-panel')]//div[contains(@class,'ng-option')]"));
        for (WebElement taggedValue : dropdownList) {
            actualList.add(taggedValue.getText());
        }
        System.out.println("Actual - " + actualList);
        assertEquals(actualList, expected, "Togged values not displayed properly\n--->TestCase Fail<---");
    }

    @Then("Filter Value field should be removed after click remove icon")
    public void filterValueFieldShouldBeRemovedAfterClickRemoveIcon() {

        WebElement removeIcon = getDriver().findElement(By.xpath("//label[normalize-space()='VALUE']//following-sibling::ng-select//div[contains(@class,'ng-value')]/span[contains(@class,'g-value-icon')]"));
        removeIcon.click();
        sleep();
        List<WebElement> taggedItems = getDriver().findElements(By.xpath("//label[normalize-space()='VALUE']//following-sibling::ng-select//div[contains(@class,'ng-value')]//span[@class='ng-value-label']"));
        assertEquals(taggedItems.size(), 0, "Item not Removed \n--->TestCase Fail<---");
    }

    @Then("Filter block should be contains cancel icon")
    public void filterBlockShouldBeContainsCancelIcon() {
        waitForAppReady();
        WebElement panel = waitUntilVisible(panelLocator);
        WebElement cancelIcon = panel.findElement(By.xpath(".//button[@aria-label='Remove']/fa-icon"));
        assertTrue(cancelIcon.isDisplayed(), "Cancel icon not shown \n--->TestCase Fail<---");
    }

    @Then("Filter block should be closed")
    public void filterBlockShouldBeClosed() {
        waitForAppReady();

        WebElement panel = waitUntilVisible(panelLocator);
        panel.findElement(By.xpath(".//button[@aria-label='Remove']/fa-icon")).click();
        waitForCommonLoader();
        List<WebElement> filterBlocks = getDriver().findElements(By.xpath("//div[@class='filter-panel-rows']/div"));

        assertEquals(filterBlocks.size(), 0, "Filter Block is Not Closed \n--->TestCase Fail<---");
    }

    @Then("apply button should be enable in filters panel")
    public void applyButtonShouldBeEnableInFiltersPanel() {
        waitForAppReady();

        WebElement panel = waitUntilVisible(panelLocator);
        String aClass = panel.findElement(By.xpath(".//button[normalize-space()='Apply']")).getAttribute("class");
        assert aClass != null;
        assertFalse(aClass.contains("disabled"), "Apply Button is Disable\n--->TestCase Fail<---");
    }

    @Then("Filter panel should be Closed")
    public void filterPanelShouldBeClosed() {

        waitForAppReady();
        waitForCommonLoader();

        WebElement panel = getDriver().findElement(panelLocator);
        assertFalse(panel.isDisplayed(), "Filter Panel is still shown \n ---> TestCase Fail");
    }

    @Then("Selected filter should show property {string}, condition {string} and value {string}")
    public void selectedFilterShouldShowPropertyConditionAndValue(String expectedPropertyName, String expectedCondition, String expectedValue) {

        waitForCommonLoader();
        WebElement panel = waitUntilVisible(panelLocator);

        // Validate Property
        String actualPropertyName = panel.findElement(By.xpath(".//label[normalize-space()='PROPERTY']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]")).getText();
        assertEquals(actualPropertyName, expectedPropertyName, "Selected property not shown\n--->TestCase Fail<---");

        // Validate Condition
        String actualCondition = panel.findElement(By.xpath(".//label[normalize-space()='CONDITION']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]")).getText();
        assertEquals(actualCondition, expectedCondition, "Selected condition not shown\n--->TestCase Fail<---");

        // Is Empty does not have a VALUE field
        if ("Is Empty".equals(expectedCondition)) return;

        // Find VALUE field only once
        WebElement valueField = panel.findElement(By.xpath(".//div[contains(@class,'filter-row-field')][.//label[normalize-space()='VALUE']]"));


        // Identify VALUE type from the VALUE field DOM
        String valueType;
        String valueFieldHtml = valueField.getAttribute("innerHTML");
        if (valueFieldHtml.contains("type=\"number\"")) {
            valueType = "NUMBER";
        } else if (valueFieldHtml.contains("ngbdatepicker")) {
            valueType = "DATE";
        } else {
            valueType = "TEXT";
        }

        // Validate VALUE

        switch (valueType) {

            case "NUMBER":

                String actualNumber = valueField.findElement(By.xpath(".//input[@type='number']")).getAttribute("value");
                assertEquals(actualNumber, expectedValue, "Proper number value not shown\n--->TestCase Fail<---");
                break;

            case "DATE":

                String actualDate = valueField.findElement(By.xpath(".//input[@ngbdatepicker]")).getAttribute("value");
                assertEquals(actualDate, expectedValue, "Proper date value not shown\n--->TestCase Fail<---");
                break;

            case "TEXT":

                List<WebElement> valueItems = valueField.findElements(By.xpath(".//ng-select//span[contains(@class,'ng-value-label')]"));
                List<String> expectedValues = Arrays.stream(expectedValue.split(",")).map(String::trim).toList();
                List<String> actualValues = valueItems.stream()
                        .map(WebElement::getText)
                        .map(String::trim)
                        .toList();
                assertEquals(actualValues, expectedValues, "Selected values are not matching\n--->TestCase Fail<---");
                break;

            default:
                throw new IllegalStateException(
                        "Unknown filter value type: " + valueType
                );
        }
    }

    @Then("Multiple Date picker field should be shown")
    public void multipleDatePickerFieldShouldBeShown() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> datePickers = getDriver().findElements(By.xpath("//app-date-picker"));
        assertEquals(datePickers.size(), 2, "Date Picker not shown\n--->TestCase Fail<---");
    }

    @Then("Single Date picker field should be shown")
    public void singleDatePickerFieldShouldBeShown() {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> datePickers = getDriver().findElements(By.xpath("//app-date-picker"));
        assertEquals(datePickers.size(), 1, "Date Picker not shown\n--->TestCase Fail<---");
    }

    @Then("Dates before selected date should be disabled in To date picker")
    public void datesBeforeSelectedDateShouldBeDisabledInToDatePicker() {

        waitForAppReady();
        waitForCommonLoader();

        getDriver().findElement(By.xpath("(//app-date-picker)[1]")).click();//From date picker

        getDriver().findElement(By.xpath("//div[contains(@class,'day')]/div[text()='17']")).click();//From date picker

        getDriver().findElement(By.xpath("//input[@placeholder='To']")).click();//To date picker
        WebElement beforeDateLocator = getDriver().findElement(By.xpath("//div[contains(@class,'day')]/div[text()='16']"));//To date picker
        WebElement selectedDateLocator = getDriver().findElement(By.xpath("//div[contains(@class,'day')]/div[text()='17']"));//To date picker
        WebElement afterDateLocator = getDriver().findElement(By.xpath("//div[contains(@class,'day')]/div[text()='18']"));//To date picker

        assertTrue(Objects.requireNonNull(beforeDateLocator.getAttribute("class")).contains("muted"), "The date before Selected Date is enabled in To date picker\n--->TestCase Fail<---");
        assertFalse(Objects.requireNonNull(selectedDateLocator.getAttribute("class")).contains("muted"), "Selected Date is enabled in To date picker\n--->TestCase Fail<---");
        assertFalse(Objects.requireNonNull(afterDateLocator.getAttribute("class")).contains("muted"), "The date after Selected Date is disabled in To date picker\n--->TestCase Fail<---");
    }

    @Then("Applied filter chips should show label name")
    public void appliedFilterChipsShouldShowLabelName() {
        waitForAppReady();
        waitForCommonLoader();

        String labelName = getDriver().findElement(By.xpath("//app-dashboard-filter-chips//span[contains(@class,'label')]")).getText();
        assertEquals(labelName, "Applied Filters:", "Label Name not displayed\n--->TestCase Fail<---");
    }

    @Then("Applied filter chips should show stereotype {string}")
    public void appliedFilterChipsShouldShowStereotype(String selectedStereotype) {
        waitForAppReady();
        waitForCommonLoader();

        String labelName = getDriver().findElement(By.xpath("//app-dashboard-filter-chips//span[contains(@class,'stereotype')]")).getText().replace("\n", " ").trim();
        assertEquals(labelName, selectedStereotype, "Stereotype not shown\n--->TestCase Fail<---");
    }

    @Then("Applied filter chips should show filters {string}")
    public void appliedFilterChipsShouldShowFilters(String expected) {
        waitForAppReady();
        waitForCommonLoader();
        String filterValue = getDriver().findElement(By.xpath("//app-dashboard-filter-chips//span[contains(@class,'filter')]")).getText().replace("\n", " ").trim();
        System.out.println("Displayed filter Value Field Text : " + filterValue);
        assertEquals(filterValue.trim(), expected, "Filtered values not shown\n--->TestCase Fail<---");
    }

    @Then("Applied filter chips should be empty")
    public void appliedFilterChipsShouldBeEmpty() {
        waitForAppReady();
        waitForCommonLoader();
        List<WebElement> appliedValues = getDriver().findElements(By.xpath("//app-dashboard-filter-chips/*"));
        assertEquals(appliedValues.size(), 0, "Filter values is shown when filter by property assigned configuring chart \n--->TestCase Fail<---");
    }

    @Then("Filter block should not contain any selected values")
    public void filterBlockShouldNotContainAnySelectedValues() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement panel = waitUntilVisible(panelLocator);

        List<WebElement> selectedValue = panel.findElements(By.xpath(".//label[normalize-space()='PROPERTY']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]"));
        assertEquals(selectedValue.size(), 0, "Filter values not in default state\n--->TestCase Fail<---");

        List<WebElement> taggedItems = getDriver().findElements(By.xpath("//label[normalize-space()='VALUE']/following-sibling::ng-select//span[contains(@class,'ng-value-label')]"));
        assertEquals(taggedItems.size(), 0, "Filter values not in default state \n--->TestCase Fail<---");

    }

    @Then("Report table should contain following artifacts {string}")
    public void reportTableShouldContainFollowingArtifacts(@NonNull String expectedValue) {

        waitForAppReady();
        waitForCommonLoader();

        String[] expected = expectedValue.split(",");

        waitUntilVisible(By.xpath("//app-datatables-name/div/span//span"));

        List<WebElement> dateTableNames = getDriver().findElements(By.xpath("//app-datatables-name/div/span//span"));
        assertEquals(dateTableNames.size(), expected.length, "Report Table not shown properly\n--->TestCase Fail<---");

        String[] actual = new String[dateTableNames.size()];
        int i = 0;
        for (WebElement dateTableName : dateTableNames) {
            actual[i++] = dateTableName.getText();
        }
        Arrays.sort(expected);
        Arrays.sort(actual);

        assertTrue(Arrays.equals(expected, actual), "Report Table not shown properly\n--->TestCase Fail<---");
    }

    @Then("Widget should display no data message {string}")
    public void widgetShouldDisplayNoDataMessage(String expectedMessage) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> error = getDriver().findElements(By.xpath("//app-nodata"));
        assert !error.isEmpty();
        assertEquals(error.get(0).getText().trim(), expectedMessage);
    }

    @Then("Chart {string} should display no data message {string}")
    public void chartShouldDisplayNoDataMessage(String widgetTitle, String expectedMessage) {

        waitForAppReady();
        waitForCommonLoader();

        String xpath =
                "//span[normalize-space()='" + widgetTitle + "']" +
                        "/ancestor::div[contains(@class,'widget-header')]" +
                        "/following-sibling::div[contains(@class,'widget-content')]" +
                        "//app-nodata";

        String error = getDriver().findElement(By.xpath(xpath)).getText();
        assert !error.isEmpty();
        assertEquals(error.trim(), expectedMessage);
    }

    @Then("Message should be shown in Filters panel")
    public void messageShouldBeShownInFiltersPanel() {
        waitForAppReady();

        WebElement panel = waitUntilVisible(panelLocator);
        WebElement messageField = panel.findElement(By.xpath(".//i/following-sibling::span"));
        boolean expected = messageField.getText().trim().equals("Matches records where this property has no value.");
        assertTrue(expected, "Information message is not shown");
    }

    private static class HierarchyData {

        private final Map<Integer, Set<String>> nodesByLevel = new HashMap<>();

        private final Map<Integer, Map<String, List<String>>> childrenByLevel = new HashMap<>();
    }

    private HierarchyData buildHierarchy() {

        HierarchyData hierarchyData = new HierarchyData();

        List<WebElement> nodes = getDriver().findElements(By.xpath("//*[@data-test-name]"));

        /*
         * Stores the latest path at each level.
         * Level 1 -> Component4
         * Level 2 -> Component4>Collaboration1
         * Level 3 -> Component4>Collaboration1>ApplicationInteraction1
         */
        Map<Integer, String> currentPaths = new HashMap<>();

        for (WebElement node : nodes) {

            String name = node.getAttribute("data-test-name");

            String levelAttribute = node.getAttribute("data-test-level");

            String parent = node.getAttribute("data-test-parent");

            if (StringUtils.isBlank(name)) continue;

            assert levelAttribute != null;
            int level = Integer.parseInt(levelAttribute);

            name = name.trim();
            parent = StringUtils.defaultString(parent).trim();

            System.out.println("NODE -> Name: [" + name + "] | Level: [" + level + "] | Parent: [" + parent + "]");

            /*
             * Build the full path using the current DOM hierarchy.
             */
            String path;

            if (level == 1) {

                path = name;

            } else {

                String parentPath = currentPaths.get(level - 1);

                if (parentPath == null) {

                    throw new AssertionError(
                            "Unable to build hierarchy. " +
                                    "Parent path not found for node '" +
                                    name +
                                    "' at level " +
                                    level +
                                    ". Expected parent level: " +
                                    (level - 1)
                    );
                }

                path = parentPath + ">" + name;

                /*
                 * Store child against its FULL parent path.
                 */
                hierarchyData.childrenByLevel
                        .computeIfAbsent(
                                level,
                                key -> new HashMap<>())
                        .computeIfAbsent(
                                parentPath,
                                key -> new ArrayList<>())
                        .add(name);
            }

            /*
             * Store every node.
             * This allows us to validate leaf nodes
             */
            hierarchyData.nodesByLevel.computeIfAbsent(level, key -> new LinkedHashSet<>()).add(path);

            /*
             * Current path becomes the active path for this level.
             */
            currentPaths.put(level, path);

            /*
             * Remove deeper levels when moving back up.
             *
             * Example:
             *
             * We were at:
             * Component1>Collaboration1>Interaction1
             *
             * Then we encounter:
             * Component2 (level 1)
             *
             * Old level 2/3 paths must no longer be used.
             */
            currentPaths.keySet()
                    .removeIf(existingLevel ->
                            existingLevel > level);
        }

        return hierarchyData;
    }

    private void verifyHierarchy(String parentPath, int parentLevel, int childLevel, String children,
            HierarchyData hierarchyData) {

        parentPath = StringUtils.trim(parentPath);

        assertTrue(StringUtils.isNotBlank(parentPath), "Parent path should not be blank");

        assertTrue(childLevel > parentLevel,
                "Invalid hierarchy levels for parent '" + parentPath + "'. Parent Level: " + parentLevel
                        + ", Child Level: " + childLevel);

        /*
         * STEP 1: Validate that the parent itself exists
         */
        Set<String> actualNodes = hierarchyData.nodesByLevel.getOrDefault(parentLevel, Collections.emptySet());

        assertTrue(actualNodes.contains(parentPath),"Parent node '" + parentPath + "' was not found at level " +
                        parentLevel + ". Actual nodes at level " + parentLevel + ": " + actualNodes);

        /*
         * STEP 2: Get actual children
         */
        List<String> actualChildren =
                hierarchyData.childrenByLevel.getOrDefault(childLevel, Collections.emptyMap())
                        .getOrDefault(parentPath, Collections.emptyList());

        actualChildren = actualChildren.stream().map(String::trim).distinct().toList();

        /*
         * STEP 3: Convert expected children
         */
        List<String> expectedChildren = parseChildren(children);

        /*
         * DEBUG
         */
        System.out.println("Parent Path    : " + parentPath);
        System.out.println("Parent Level   : " + parentLevel);
        System.out.println("Child Level    : " + childLevel);
        System.out.println("Expected       : " + expectedChildren);
        System.out.println("Actual         : " + actualChildren);
        /*
         * STEP 4: Validate children
         */
        assertEqualsNoOrder(actualChildren.toArray(), expectedChildren.toArray(),
                "Child nodes mismatch for parent path: " + parentPath + " | Parent Level: " +
                        parentLevel + " | Child Level: " + childLevel + " | Expected: " +
                        expectedChildren + " | Actual: " + actualChildren);
    }

    private void verifyAllExpectedParentsAreCovered(DataTable table, HierarchyData hierarchyData) {

        /*
         * Build the set of parent paths provided in the DataTable.
         * Group them by parent level.
         */
        Map<Integer, Set<String>> expectedParentsByLevel = new HashMap<>();

        table.asMaps().forEach(row -> {

            String parentPath = StringUtils.trim(row.get("parentPath"));

            int parentLevel = Integer.parseInt(row.get("parentLevel"));

            expectedParentsByLevel.computeIfAbsent(parentLevel,
                            key -> new HashSet<>()).add(parentPath);
        });

        /*
         * Compare actual UI parents with DataTable parents.
         */
        hierarchyData.nodesByLevel.forEach(
                (level, actualNodes) -> {

                    /*
                     * We only need to validate levels that are
                     * represented as parentLevel in the DataTable.
                     */
                    if (!expectedParentsByLevel.containsKey(level)) return;

                    Set<String> expectedParents = expectedParentsByLevel.get(level);

                    /*
                     * Nodes present in UI but missing from DataTable.
                     */
                    Set<String> missingFromDataTable = new LinkedHashSet<>(actualNodes);

                    missingFromDataTable.removeAll(expectedParents);

                    /*
                     * Parent paths present in DataTable but
                     * not present in UI.
                     */
                    Set<String> unexpectedInDataTable = new LinkedHashSet<>(expectedParents);

                    unexpectedInDataTable.removeAll(actualNodes);

                    assertTrue(missingFromDataTable.isEmpty(),
                            "Hierarchy validation is incomplete. " +
                                    "The following UI nodes at level " +
                                    level +
                                    " are missing from the DataTable: " +
                                    missingFromDataTable
                    );

                    assertTrue(unexpectedInDataTable.isEmpty(),
                            "The following DataTable parent paths at level " +
                                    level + " were not found in the UI: " + unexpectedInDataTable);
                });
    }

    private List<String> parseChildren(String children) {

        if (StringUtils.isBlank(children)
                || "null".equalsIgnoreCase(children)
                || "N/A".equalsIgnoreCase(children)
                || "-".equals(children)) {

            return Collections.emptyList();
        }

        return Arrays.stream(children.split(","))
                .map(String::trim)
                .filter(StringUtils::isNotBlank)
                .distinct()
                .toList();
    }

    @Then("Nested chart render based on following")
    public void nestedChartRenderBasedOnFollowing(DataTable table) {

        waitForAppReady();
        waitForCommonLoader();

        waitUntilVisible(By.xpath("//*[@data-test='chart-label']"));

        HierarchyData hierarchyData = buildHierarchy();

        table.asMaps().forEach(row -> {

            String parentPath =
                    row.get("parentPath");

            int parentLevel = Integer.parseInt(row.get("parentLevel"));

            int childLevel = Integer.parseInt(row.get("childLevel"));

            String children = row.get("children");

            verifyHierarchy(parentPath, parentLevel, childLevel, children, hierarchyData);
        });

        verifyAllExpectedParentsAreCovered(table, hierarchyData);
    }
}