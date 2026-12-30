package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.apache.commons.validator.GenericValidator;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Point;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.WidgetConfigurationSteps;
import org.testng.asserts.SoftAssert;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.stream.Collectors;

import static org.test.prolaborate.stepDefinitions.common.LifecycleConfigurationSteps.expectedLifeCycleConfigPropertiesMap;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class LifeCycleRoadMapSteps extends BaseSteps {

    SoftAssert softAssert = new SoftAssert();

    private static final String STEREOTYPE = "//div[@class='designer-type-stereotype-filters']";
    private static final String SELECTED = "(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])";
    private static final String FILTER_VALUE = "(//div[contains(@class,'filter-value')]/div//span)[2]";

    private String textOf(String xpath) {
        return getDriver().findElement(By.xpath(xpath)).getText().trim();
    }

    private int countOf(String xpath) {
        return getDriver().findElements(By.xpath(xpath)).size();
    }

    @Then("User should see lifecycle roadmap in under the chart type")
    public void userShouldSeeLifecycleRoadmapInUnderTheChartType() {
        waitForCommonLoader();

        By chartTypes = By.xpath("//label[text()='Choose Chart Type']/following::div[1]/div");
        boolean isLifecycleRoadmapAvailable = getDriver()
                .findElements(chartTypes)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .anyMatch("Lifecycle Road Map"::equals);
        assertTrue(isLifecycleRoadmapAvailable, "Lifecycle Road Map not available");
    }

    @Then("Lifecycle road map should be in selected state {string}")
    public void lifecycleRoadMapShouldBeInSelectedState(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String aClass = getDriver().findElement(By.xpath("//p[text()='Lifecycle Road Map']//parent::div")).getAttribute("class");
        assert aClass != null;
        assertTrue(aClass.contains("selected"), "Lifecycle Road Map is not in selected state");
    }

    @Then("^Report configuration choose a report dropDown should be (shown|hidden)$")
    public void reportConfigurationChooseAReportDropDownShouldBe(String state) {
        sleep();
        By chooseReportLabel = By.xpath("//label[contains(normalize-space(), 'How do you want to build')]");

        switch (state) {
            case "shown" -> waitUntilVisible(chooseReportLabel);
            case "hidden" -> waitForInvisibility(chooseReportLabel);
        }
    }

    @Then("Repository browser should be shown under source selection {string}")
    public void repositoryBrowserShouldBeShownUnderSourceSelection(String testCase) {
        sleep();
        System.out.println(testCase);
        String repositoryBrowser = textOf("//p-treenode");//repository browser under source selection
        assertTrue(repositoryBrowser.contains("Enterprise Architecture Model"), "Repository Browser source section Not shown");
    }

    @Then("Level one artifacts only should be selected for {string}")
    public void levelOneArtifactsOnlyShouldBeSelectedFor(String artifactName) {
        waitForCommonLoader();

        WebElement parent = getDriver().findElement(By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        int parentLevel = Integer.parseInt(Objects.requireNonNull(parent.getAttribute("aria-level")));

        // parent
        assertEquals(parent.getAttribute("aria-checked"), "true", "Parent should be selected");

        List<WebElement> allNodes = parent.findElements(By.xpath(".//li"));

        for (WebElement node : allNodes) {

            int nodeLevel = Integer.parseInt(Objects.requireNonNull(node.getAttribute("aria-level")));
            int relativeLevel = nodeLevel - parentLevel;

            String status = node.getAttribute("aria-checked");

            String iconClass = node.findElement(By.xpath(".//span[contains(@class,'p-tree-node-icon')]")).getAttribute("class");

            assert iconClass != null;
            boolean isPackage = iconClass.contains("Package");

            String nodeName = node.getAttribute("aria-label");

            String type = isPackage ? "Package" : "Element/Diagram";

            System.out.printf(
                    "%-35s %-5d %-7s %-20s%n",
                    nodeName,
                    relativeLevel,
                    status,
                    type
            );

            boolean shouldBeSelected = !isPackage && relativeLevel == 1;
            assertEquals(status, String.valueOf(shouldBeSelected),
                    shouldBeSelected
                            ? "Level 1 element should be selected"
                            : relativeLevel == 1
                            ? "Level 1 package should NOT be selected"
                            : "Level 2+ should NOT be selected");

        }
    }

    @Then("^All level artifacts should be (selected|unselected) for \"([^\"]*)\"$")
    public void allLevelArtifactsShouldBeFor(String expectedState, String artifactName) {
        waitForCommonLoader();

        WebElement parent = getDriver().findElement(
                By.xpath("//li[@role='treeitem' and @aria-label='" + artifactName + "']"));

        boolean expectedChecked = expectedState.equalsIgnoreCase("Selected");

        String parentStatus = parent.getAttribute("aria-checked");

        // parent
        assertEquals(parentStatus, String.valueOf(expectedChecked), "Parent should be selected");

        List<WebElement> allNodes = parent.findElements(By.xpath(".//li"));

        for (WebElement node : allNodes) {

            String nodeName = node.getAttribute("aria-label");
            String status = node.getAttribute("aria-checked");

            assertEquals(status, String.valueOf(expectedChecked), "Artifact: " + nodeName +
                    " | Expected: " + expectedState +
                    " | Actual: " +
                    (Boolean.parseBoolean(status) ? "Selected" : "Unselected"));

        }
    }

    @Then("^Designer Configuration fields? should be in (disabled|enable) state$")
    public void verifyDesignerConfigurationState(String state) {
        sleep();

        String classValue = getDriver()
                .findElement(By.xpath("//div[@class='designer-configuration']/div[2]"))
                .getAttribute("class");
        assertNotNull(classValue, "Designer Configuration has no class attribute");

        boolean expectedDisabled = state.equals("disabled");
        assertEquals(classValue.contains("disable"), expectedDisabled,
                "Designer Configuration is not in " + state + " state");
    }

    @Then("Designer Configuration Stereotype dropdown field should have selected items")
    public void verifySelectedStereotypes(DataTable table) {
        sleep();
        List<String> expected = table.asList();

        String xpath = "//div[@class='designer-type-stereotype-filters']"
                + "//div[contains(@class,'align-items-center')]"
                + "[.//span[contains(normalize-space(),'Stereotype')]]"
                + "/following-sibling::app-select"
                + "//span[contains(@class,'select-option-label')]";

        List<String> actual = getDriver().findElements(By.xpath(xpath)).stream()
                .map(element -> element.getText().trim())
                .collect(Collectors.toList());

        assertEquals(actual, expected, "Selected stereotypes do not match");
    }

    @Then("^The Condition field and values field should be (enabled|disable) state \"([^\"]*)\"$")
    public void theConditionFieldAndValuesFieldShouldBeEnabledState(String action, String testCase) {
        sleep();
        System.out.println(testCase);
        String conditionField = getDriver().findElement(By.xpath("//label[text()='Condition (on how this works)']/following-sibling::div")).getAttribute("class");
        String filterValueField = getDriver().findElement(By.xpath("//label[text()='Filter Value(s)']/following-sibling::div")).getAttribute("class");
        assert conditionField != null;
        assert filterValueField != null;
        boolean fieldsDisabled = conditionField.contains("disable") && filterValueField.contains("disable");

        assertEquals(fieldsDisabled,
                !action.equals("enabled"),
                action.equals("enabled")
                        ? "Fields are Disabled\nTestcase Fail"
                        : "Fields are Enabled\nTestcase Fail");
    }

    @Then("Validation message should be shown in stereotype dropdown field {string}")
    public void validationMessageShouldBeShownInStereotypeDropdownField(String testCase) {
        sleep();
        System.out.println(testCase);
        String ValidationMessage = textOf("//div[@class='designer-type-stereotype-filters']//p[1]");
        assertTrue(ValidationMessage.contains("Please select the Stereotype"), "Error message is not shown");
    }

    @Then("Color of lifeCycle road map should shown based on lifeCycle configuration")
    public void colorOfLifeCycleRoadMapShouldShownBasedOnLifeCycleConfiguration() {
        waitForAppReady();
        waitForWidgetsLoaded();

        By chartBarPart = By.xpath("//*[@data-test='chart-node' " +
                "and not(ancestor::*[contains(@class,'highcharts-navigator-series')])]");

        List<WebElement> chartBarParts = getDriver().findElements(chartBarPart);
        for (WebElement part : chartBarParts) {

            String actualColor = Color.fromString(part.findElement(
                    By.xpath("./*[name()='path']")).getCssValue("fill")).asHex();

            String labelName = part.getDomAttribute("data-test-name");
            assertEquals(actualColor, expectedLifeCycleConfigPropertiesMap.get(labelName));
        }
    }

    @Then("End life bar should shown in last tag value in Lifecycle road map {string}")
    public void endLifeBarShouldShownInLastTagValueInLifecycleRoadMap(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        List<String> actualElementName = new ArrayList<>();
        List<WebElement> elementsName = getDriver().findElements(By.xpath("//*[@data-test='chart-label']"));
        for (WebElement elementName : elementsName) {
            actualElementName.add(elementName.getAttribute("data-test-name"));
        }
        System.out.println(actualElementName);
        String lastBar = actualElementName.get(4);
        assertEquals(lastBar, "End of Life");
    }

    @Then("^Chart legend should be (shown|hidden) with values \"([^\"]*)\"$")
    public void chartLegendShouldBeWithValues(String state, String expectedValues) {

        waitForAppReady();
        waitForChartFullyLoaded();

        By legendItems = By.xpath(
                "//*[contains(@class,'highcharts-legend-item')]/*[local-name()='text']");


        List<String> actualLegend = getDriver().findElements(legendItems)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();

        if (state.equalsIgnoreCase("hidden")) {

            assertTrue(actualLegend.isEmpty(), "Expected legend to be hidden, but found: " + actualLegend);

        } else {

            List<String> expectedLegend = expectedValues.isBlank()
                    ? Collections.emptyList()
                    : Arrays.stream(expectedValues.split(","))
                    .map(String::trim)
                    .toList();

            assertEquals(actualLegend, expectedLegend, "Chart legend mismatch");
        }
    }

    @Then("Information should shown in rendering chart when hover the road bar {string}")
    public void informationShouldShownInRenderingChartWhenHoverTheRoadBar(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        String toolTip = textOf("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]");
        assertEquals(toolTip, "Plan");
    }

    @Then("Information should not shown in rendering chart when hover the road bar")
    public void informationShouldNotShownInRenderingChartWhenHoverTheRoadBar() {
        waitForAppReady();
        waitForCommonLoader();
        WebElement roadBar = getDriver().findElement(By.xpath("(//*[@data-test='chart-label'])[1]"));//road bar
        mouseHover(roadBar);
        List<WebElement> toolTips = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]"));

        assertTrue(
                toolTips.isEmpty(),
                "Tooltip information should not be displayed when hovering over the road bar");
    }

    @Then("Legends position should be {string} in the lifecycle road map chart")
    public void legendsPositionShouldBeInLifecycleRoadMapChart(String expectedPosition) {

        waitForAppReady();
        waitForChartFullyLoaded();

        WebElement legend = getDriver().findElement(
                By.xpath("//*[starts-with(@class,'highcharts-legend highcharts')]"));

        Point point = legend.getLocation();

        int xCord = point.getX();
        int yCord = point.getY();

        System.out.println("Legend X position: " + xCord + "| Legend Y position: " + yCord);

        switch (expectedPosition.toLowerCase()) {
            case "bottom" -> assertTrue(yCord > 300,"Legend is not positioned at the bottom");
            case "right" -> assertTrue(yCord > 170 && xCord > 1300,"Legend is not positioned at the right");
            default -> throw new IllegalArgumentException("Unsupported legend position: " + expectedPosition);
        }
    }

    @Then("Font style should be {string} in chart")
    public void fontStyleShouldBeInChart(String expectedFontFamily) {
        waitForAppReady();
        waitForChartFullyLoaded();
        WebElement page = getDriver().findElement(By.xpath("//app-highchart-page//app-highchart"));
        List<WebElement> textElements = page.findElements(By.xpath(
                ".//*[not(self::script or self::style) and normalize-space(text()) != '']"
        ));
        for (WebElement el : textElements) {
            String fontFamily = el.getCssValue("font-family").replaceAll("^\"|\"$", "");
            assertEquals(fontFamily, expectedFontFamily);
        }
    }

    @Then("Font size should be shown based on entered in font size field {string}")
    public void fontSizeShouldBeShownBasedOnEnteredInFontSizeField(String expectedFontSize) {
        waitForAppReady();
        waitForChartFullyLoaded();

        List<WebElement> roadLabelTextInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]//*[text()]"));
        for (WebElement text : roadLabelTextInChart) {
            String actualFontSize = text.getCssValue("font-size");
            assertEquals(actualFontSize, expectedFontSize);
        }
    }

    @Then("Text color should be {string} in chart")
    public void textColorShouldBeInChart(String expectedColor) {
        waitForCommonLoader();
        List<WebElement> roadLabelTextInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]//*[text()]"));
        for (WebElement label : roadLabelTextInChart) {
            String color = Color.fromString(label.getCssValue("fill")).asHex();
            assertEquals(color, expectedColor);
        }
    }

    @Then("Lifecycle road map bar height should {string}")
    public void lifecycleRoadMapBarHeightShould(String expectedHeight) {
        waitForAppReady();
        waitForWidgetsLoaded();
        JavascriptExecutor js = (JavascriptExecutor) getDriver();

        List<WebElement> bars = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-series') and not(contains(@class,'navigator'))and @opacity='1']//*[name()='path']"));

        for (WebElement bar : bars) {

            if (!bar.isDisplayed()) continue;

            Number heightValue = (Number) js.executeScript("return arguments[0].getBBox().height;", bar);

            assert heightValue != null;
            String height = String.valueOf(heightValue.doubleValue());

            System.out.println("Bar height: " + height);
            assertEquals(height, expectedHeight);
        }
    }

    @Then("Space between items field should be shown in Lifecycle Rod Map Settings")
    public void spaceBetweenItemsFieldShouldBeShownInLifecycleRodMapSettings() {
        sleep();

        boolean spacebetweenItems = getDriver().findElement(By.xpath("//span[text()='Space between items']/parent::label//following-sibling::app-inputtwowaybind//input")).isDisplayed();
        assertTrue(spacebetweenItems);

    }

    @Then("{string} help icon should show tooltip {string}")
    public void verifyHelpIconTooltip(String fieldLabel, String expectedText) {
        sleep();

        String iconXpath = String.format(
                "//span[text()='%s']/following-sibling::app-helpicon//button", fieldLabel);
        mouseHover(getDriver().findElement(By.xpath(iconXpath)));

        String tooltipText = waitUntilVisible(
                By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();

        System.out.println(tooltipText);
        assertEquals(tooltipText, expectedText, "Incorrect tooltip for " + fieldLabel);
    }

    @Then("Timeline should be shown in lifecycle road map chart {string}")
    public void timelineShouldBeShownInLifecycleRoadMapChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//*[text()='01-Jul-23']")).isDisplayed(), "TestCase Fail");//validating the timeline  shown
    }

    @Then("Timeline should not be shown in lifecycle road map chart {string}")
    public void timelineShouldNotBeShownInLifecycleRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean timeline = getDriver().findElements(By.xpath("//*[text()='01-Jul-23']")).isEmpty();
        assertTrue(timeline, "TestCase Fail");//validating the timeline  shown
    }

    @Then("Start date and End date option should be shown in lifecycle road map time line chart chart settings {string}")
    public void startDateAndEndDateOptionShouldBeShownInLifecycleRoadMapTimeLineChartChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        softAssert.assertTrue(getDriver().findElement(By.xpath("//label[text()='Start Date']/following-sibling::app-date-picker")).isDisplayed(), "TestCase Fail");//validating the start date field
        softAssert.assertTrue(getDriver().findElement(By.xpath("//label[text()='End Date']/following-sibling::app-date-picker")).isDisplayed(), "TestCase Fail");//validating the end date field
        softAssert.assertAll();
    }

    @Then("Start date field should be selectable in timeline chart settings {string}")
    public void startDateFieldShouldBeSelectableInTimelineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement startDate = getDriver().findElement(By.xpath("(//div[@class='position-relative date-picker']/div/div/div[2])[1]"));
        startDate.click();
        assertTrue(getDriver().findElement(By.xpath("//ngb-datepicker-month")).isDisplayed(), "TestCase Fail");
        System.out.println("Date picker calendar is opened");
        getDriver().findElement(By.xpath("//div[contains(@class,'today')]")).click();
        Date date = new Date();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        String selectedDate = formatter.format(date);
        System.out.println("Start Date " + selectedDate);
        assertTrue(getDriver().findElement(By.xpath("//input[@placeholder='Start Date']")).getAttribute("value").contains(selectedDate), "TestCase Fail"); //start date field shown date
    }

    @Then("End date field should be selectable in timeline chart settings {string}")
    public void endDateFieldShouldBeSelectableInTimelineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement endDate = getDriver().findElement(By.xpath("(//div[@class='position-relative date-picker']/div/div/div[2])[2]"));
        endDate.click();
        assertTrue(getDriver().findElement(By.xpath("//ngb-datepicker-month")).isDisplayed(), "TestCase Fail");
        System.out.println("Date picker calendar is opened");
        getDriver().findElement(By.xpath("//div[contains(@class,'today')]")).click();
        Date date = new Date();
        SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy");
        String selectedDate = formatter.format(date);
        System.out.println("End Date " + selectedDate);
        assertTrue(getDriver().findElement(By.xpath("//input[@placeholder='End Date']")).getAttribute("value").contains(selectedDate), "TestCase Fail"); //start date field shown date
    }

    @Then("Lifecycle road map should be shown based on start date and end date range {string}")
    public void lifecycleRoadMapShouldBeShownBasedOnStartDateAndEndDateRange(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        List<WebElement> dateLabels = getDriver().findElements(By.xpath("//*[@data-test='advanced-road-map-xaxis-label-1']"));

        List<String> visibleDates = dateLabels.stream()
                .filter(WebElement::isDisplayed)
                .map(e -> e.getAttribute("data-test-label"))
                .filter(Objects::nonNull)
                .filter(date -> !date.isBlank())
                .toList();

        assertFalse(visibleDates.isEmpty(), "No visible date labels found");

        String actualStartDate = visibleDates.get(0);
        String actualEndDate = visibleDates.get(visibleDates.size() - 1);

        assertEquals(actualStartDate, "Wednesday, July 5",
                "Start date is incorrect");

        assertEquals(actualEndDate, "Thursday, July 6",
                "End date is incorrect");
    }

    @Then("{string} dropdown field should show chosen {string}")
    public void dropdownFieldShouldShowChosen(String dropdownField, String expected) {
        sleep();
        String displayDateFormat = getDriver().findElement(By.xpath(
                "//label[text()='"+dropdownField+"']/following-sibling::app-select/ng-select")).getText();
        assertEquals(displayDateFormat,expected, "Chosen value not Displayed");
    }

    @Then("Timeline of lifecycle road map chart should shown based on display date format {string} {string}")
    public void timelineOfLifecycleRoadMapChartShouldShownBasedOnDisplayDateFormat(String expectedDateFormat, String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        String dateShown = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels highcharts-xaxis')][1]/*[text()])[1]")).getText();
        System.out.println("dateShown: " + dateShown);
        assertTrue(GenericValidator.isDate(dateShown, expectedDateFormat, true), "TestCase Fail");//date format validate in chart timeline
    }

    @Then("Separators should be shown in lifecycle road map chart {string}")
    public void separatorsShouldBeShownInLifecycleRoadMapChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        assertFalse(getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*[@stroke-width='1']")).isEmpty(), "TestCase Fail"); //chartTimeline separators shown
    }

    @Then("Separators should not be shown in lifecycle road map chart {string}")
    public void separatorsShouldNotBeShownInLifecycleRoadMapChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*[@stroke-width='1']")).size(), 0, "TestCase Fail"); //chartTimeline separators not shown
    }

    @Then("Width field should be shown in Lifecycle Rod Map timeline Settings {string}")
    public void widthFieldShouldBeShownInLifecycleRodMapTimelineSettings(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//span[text()='Width']/parent::label//following-sibling::app-inputtwowaybind//input")).isDisplayed(), "TestCase Fail");
    }

    @Then("Validate the value of the width editable {string}")
    public void validateTheValueOfTheWidthEditable(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement widthField = getDriver().findElement(By.xpath("//span[text()='Width']/parent::label//following-sibling::app-inputtwowaybind//input"));
        widthField.clear();
        widthField.sendKeys("2");
        assertEquals(widthField.getAttribute("value"), "2", "TestCase Fail");//validate width size
    }

    @Then("Width of the separators size should be as per the settings {string} {string}")
    public void widthOfTheSeparatorsSizeShouldBeAsPerTheSettings(String width, String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        String widthOfSeparator = getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-grid highcharts-xaxis')][1]/*[2]")).getAttribute("stroke-width");
        assertEquals(widthOfSeparator, width, "TestCase Fail");//width in chart
    }

    @Then("Separators color option should be shown in timeline settings {string}")
    public void separatorsColorOptionShouldBeShownInTimelineSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean colorField = getDriver().findElement(By.xpath("//label[text()='Separators']/parent::div/following-sibling::div[2]/label[text()='Color']")).isDisplayed();
        System.out.println("Title of color field shown - " + colorField);
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Color']/following-sibling::div/app-colorpicker")).isDisplayed(), "TestCase Fail");//color field
    }

    @Then("Validate color field should be chosen-able color {string}")
    public void validateColorFieldShouldBeChosenAbleColor(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//button[@class='color-pick-btn']")).click();//color picker button
        WebElement color = getDriver().findElement(By.xpath("//div[contains(@class,'preset-colors')]/div[4]"));
        String choseColor = Color.fromString(color.getCssValue("background-color")).asHex();
        color.click();
        String background = getDriver().findElement(By.xpath("//input[@class='color-pick']")).getCssValue("background-color");
        System.out.println(background);
        String colorShown = Color.fromString(background).asHex();//color shown field
        assertEquals(colorShown, choseColor, "TestCase Fail");//width in chart
    }

    @Then("Separator color should be shown as per the chosen {string}")
    public void separatorColorShouldBeShownAsPerTheChosen(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        String colorShownInChart = Color.fromString(getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-grid highcharts-xaxis')][1]/*[2]")).getCssValue("stroke")).asHex();
        assertEquals(colorShownInChart, WidgetConfigurationSteps.separatorColor, "TestCase Fail");//width in chart
    }

    @Then("Milestones option should be shown in chart settings {string}")
    public void milestonesOptionShouldBeShownInChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.linkText("Milestones")).isDisplayed(), "TestCase Fail");//validate milestone option visibility
    }

    @Then("Enter data and date field should be displayed {string}")
    public void enterDataAndDateFieldShouldBeDisplayed(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean enterDataField = getDriver().findElement(By.xpath("//input[@placeholder='Enter data...']")).isDisplayed();//enter data field
        boolean dateField = getDriver().findElement(By.xpath("//input[@placeholder='Date']")).isDisplayed();//date field
        boolean fields = enterDataField && dateField;
        assertTrue(fields, "TestCase Fail");//validate milestone details fields
    }

    @Then("Validate enter data and date field should be writeable and chosen-able {string}")
    public void validateEnterDataAndDateFieldShouldBeWriteableAndChosenAble(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//input[@placeholder='Enter data...']")).sendKeys("test");//enter data field
        getDriver().findElement(By.xpath("//input[@placeholder='Date']")).click();//select date field
        Select yearSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select year']"))); // year select
        yearSelect.selectByVisibleText("2023");
        Select monthSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select month']"))); // month select
        monthSelect.selectByVisibleText("Jul");
        getDriver().findElement(By.xpath("//div[contains(@aria-label,'Jul')]/div[text()='6']")).click();
        String enterDataFieldValue = getDriver().findElement(By.xpath("//input[@placeholder='Enter data...']")).getAttribute("value");
        String dateFieldValue = getDriver().findElement(By.xpath("//input[@placeholder='Date']")).getAttribute("value");
        softAssert.assertEquals(enterDataFieldValue, "test", "Enter data field value not shown properly");
        softAssert.assertTrue(dateFieldValue.contains("06/07/2023"), "TestCase Fail");//validate milestone details fields
        softAssert.assertAll();
    }

    @Then("Milestone should be shown in opened chart {string}")
    public void milestoneShouldBeShownInOpenedChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//span[text()='test']")).isDisplayed(), "TestCase Fail");//validate milestone
    }

    @Then("Validate user should be able to remove milestone {string}")
    public void validateUserShouldBeAbleToRemoveMilestone(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//app-button-clear[@class='ms-auto']//button[1]")).click();//remove icon
        assertTrue(getDriver().findElement(By.xpath("//div[text()='Not configured yet!']")).isDisplayed(), "TestCase Fail");//validate milestone details fields
    }

    @Then("Milestone should be removed from the chart")
    public void milestoneShouldBeRemovedFromTheChart() {
        waitForAppReady();
        waitForChartFullyLoaded();
        assertTrue(getDriver().findElements(By.xpath("//span[text()='test']")).isEmpty(), "TestCase Fail");//validate milestone
    }

    @Then("Milestones color option should be shown in milestone settings {string}")
    public void milestonesColorOptionShouldBeShownInMilestoneSettings(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        boolean colorField = getDriver().findElement(By.tagName("app-colorpicker")).isDisplayed();
        System.out.println("Title of color field shown - " + colorField);
        assertTrue(getDriver().findElement(By.tagName("app-colorpicker")).isDisplayed(), "TestCase Fail");//color field
    }

    @Then("Set Placeholder Values window all fields should not editable {string}")
    public void setPlaceholderValuesWindowAllFieldsShouldNotEditable(String testCase) {
        sleep();
        System.out.println(testCase);
        List<Boolean> placeholderValuesInputField = new ArrayList<>();
        List<WebElement> placeholderValues = getDriver().findElements(By.xpath("//ngb-modal-window[2]//input"));
        for (WebElement placeholderValue : placeholderValues) {
            placeholderValuesInputField.add(placeholderValue.isEnabled());
        }
        System.out.println("placeholder Values Input Field State : " + placeholderValuesInputField);
        assertFalse(placeholderValuesInputField.contains(false), "TestCase Fail");
    }

    @Then("LifeCycle road map should shown properly in maximize {string}")
    public void lifecycleRoadMapShouldShownProperlyInMaximize(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        List<String> expectedTaggedValue = new ArrayList<>();
        List<String> actualTaggedValue = new ArrayList<>();
        expectedTaggedValue.add("Plan");
        expectedTaggedValue.add("Go Live");
        expectedTaggedValue.add("Active");
        expectedTaggedValue.add("Sunset");
        expectedTaggedValue.add("End of Life");
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//*[@data-test='chart-label']"));
        for (WebElement taggedValue : taggedValues) {
            actualTaggedValue.add(taggedValue.getAttribute("data-test-name"));
        }
        System.out.println(actualTaggedValue);
        assertEquals(actualTaggedValue, expectedTaggedValue, "TestCase Fail");//tagged values  in chart
    }

    @Then("Chart settings options should shown properly in maximize view {string}")
    public void chartSettingsOptionsShouldShownProperlyInMaximizeView(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedChartSettingsOptions = new ArrayList<>();
        List<String> optionsShown = new ArrayList<>();
        expectedChartSettingsOptions.add("Hide Legend");
        expectedChartSettingsOptions.add("Modify View");
        expectedChartSettingsOptions.add("Show More Options");
        List<WebElement> options = getDriver().findElements(By.xpath("//div[contains(@class,'dashboard-chart-settings')]//a"));
        for (WebElement option : options) {
            optionsShown.add(option.getText());
        }
        System.out.println(optionsShown);
        assertEquals(optionsShown, expectedChartSettingsOptions, "TestCase Fail");//chart settings options  in chart validate
    }

    @Then("Chart Settings page should be shown {string}")
    public void chartSettingsPageShouldBeShown(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//h3[text()='Chart Settings']")).isDisplayed(), "TestCase Fail");//chart settings page shown validate
    }

    @Then("Burger icon should be displayed in the chart window {string}")
    public void burgerIconShouldBeDisplayedInTheChartWindow(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("//*[@class='highcharts-exporting-group']")).size(), 1, "TestCase Fail");//burger icon shown validate
        assertTrue(getDriver().findElement(By.xpath("//*[@class='highcharts-exporting-group']")).isDisplayed(), "TestCase Fail");//burger icon shown validate
    }

    @Then("Burger menu options should be shown in the chart window {string}")
    public void burgerMenuOptionsShouldBeShownInTheChartWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedBurgerOptions = new ArrayList<>();
        List<String> optionsShown = new ArrayList<>();
        expectedBurgerOptions.add("View in full screen");
        expectedBurgerOptions.add("Print chart");
        expectedBurgerOptions.add("Download as PNG");
        expectedBurgerOptions.add("Download as JPEG");
        expectedBurgerOptions.add("Download as SVG");
        expectedBurgerOptions.add("Download as PDF");
        List<WebElement> options = getDriver().findElements(By.xpath("//div[@class='highcharts-contextmenu']/ul/li"));
        for (WebElement option : options) {
            optionsShown.add(option.getText());
        }
        System.out.println(optionsShown);
        assertEquals(optionsShown, expectedBurgerOptions, "TestCase Fail");//burger options  in chart
    }

    @Then("Burger icon should not be displayed in the chart window {string}")
    public void burgerIconShouldNotBeDisplayedInTheChartWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("//*[@class='highcharts-exporting-group']")).size(), 0, "TestCase Fail");//burger icon shown validate
    }

    @Then("General settings date format assigned elements only should be displayed in the chart {string}")
    public void generalSettingsDateFormatAssignedElementsOnlyShouldBeDisplayedInTheChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        List<String> expectedTaggedValues = new ArrayList<>();
        expectedTaggedValues.add("Sunset");
        expectedTaggedValues.add("End of Life");
        List<String> taggedValuesShown = new ArrayList<>();
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-data-label')]/*"));
        for (WebElement stereoType : taggedValues) {
            taggedValuesShown.add(stereoType.getText());
        }
        assertEquals(taggedValuesShown, expectedTaggedValues, "TestCase Fail");//tagged values in chart
    }

    @Then("Stereotype field shown selected stereotype in Lifecycle Road Map designer configuration {string}")
    public void stereotypeFieldShownSelectedStereotypeInLifecycleRoadMapDesignerConfigurationStereotype(String stereotype) {
        sleep();

        String stereotypeValue = getDriver().findElement(By.xpath("//span[text()=' <#stereotype#> * ']/parent::div/following-sibling::div//input")).getAttribute("value");//get value from stereotype field
        assert stereotypeValue != null;
        assertTrue(stereotypeValue.equalsIgnoreCase(stereotype), "TestCase Fail");//validating text value
    }

    @Then("Long tagged value should be shown properly in chart {string}")
    public void longTaggedValueShouldBeShownProperlyInChart(String testCase) {
        waitForAppReady();
        waitForChartFullyLoaded();
        System.out.println(testCase);
        List<String> expectedTaggedValues = new ArrayList<>();
        expectedTaggedValues.add("Active Legend Ellipsis");
        expectedTaggedValues.add("Active Legend Ellipsis");
        expectedTaggedValues.add("Go Live");
        expectedTaggedValues.add("Go Live");
        List<String> taggedValuesShown = new ArrayList<>();
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-data-label')]/*"));
        for (WebElement stereoType : taggedValues) {
            taggedValuesShown.add(stereoType.getText());
        }
        assertEquals(taggedValuesShown, expectedTaggedValues, "TestCase Fail");//tagged values in chart
    }

    @Then("Designer configuration tab should contains specify stereotype and filter by property fields only {string}")
    public void designerConfigurationTabShouldContainsSpecifyStereotypeAndFilterByPropertyFieldsOnly(String testCase) {
        sleep();
        System.out.println(testCase);
        int fieldsCount = getDriver().findElements(By.xpath("//app-designer-configuration//app-advroadmap-chart-form/div/div")).size();
        System.out.println("fieldsCount: " + fieldsCount);
        assertEquals(fieldsCount, 4, "TestCase Fail");
        assertTrue(getDriver().findElement(By.xpath("//app-designer-configuration//app-advroadmap-chart-form/div/div//label/span[text()='Stereotype*']")).isDisplayed(), "TestCase Fail");
        assertTrue(getDriver().findElement(By.xpath("//app-designer-configuration//app-advroadmap-chart-form/div/div//label/span[text()='Filter by Property']")).isDisplayed(), "TestCase Fail");
        assertTrue(getDriver().findElement(By.xpath("//app-designer-configuration//app-advroadmap-chart-form/div/div//label/span[text()='Group Roadmap Items By']")).isDisplayed(), "TestCase Fail");
        assertTrue(getDriver().findElement(By.xpath("//app-designer-configuration//app-advroadmap-chart-form/div/div//label/span[text()='Dependency Mapping']")).isDisplayed(), "TestCase Fail");
    }

    @Then("Source selection should be undo the changes {string}")
    public void sourceSelectionShouldBeUndoTheChanges(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualElements = new ArrayList<>();
        List<String> expectedElements = new ArrayList<>();
        expectedElements.add("BusinessActor2");
        List<WebElement> artifacts = getDriver().findElements(By.xpath("//p-treenode/li[@role='treeitem']"));
        for (WebElement artifact : artifacts) {
            String checkBox = artifact.getAttribute("aria-checked");
            assert checkBox != null;
            if (checkBox.equals("true")) {
                String selectedElementName = artifact.getText();
                actualElements.add(selectedElementName);
            }
        }
        System.out.println("Selected elements: " + actualElements);
        System.out.println("Expected elements: " + expectedElements);
        assertEquals(actualElements, expectedElements, "TestCase Fail");
    }

    @Then("Designer Configuration values should be retained")
    public void verifyConfigurationRetained() {
        sleep();

        SoftAssert softly = new SoftAssert();
        softly.assertEquals(textOf(SELECTED + "[1]"), "Basic Properties", "Property Type");
        softly.assertEquals(textOf(SELECTED + "[2]"), "Name", "Property Name");
        softly.assertEquals(textOf(SELECTED + "[3]"), "IN", "Condition");
        softly.assertEquals(textOf(FILTER_VALUE), "test", "Filter Value");
        softly.assertAll();
    }

    @Then("Designer Configuration values should be cleared")
    public void verifyConfigurationCleared() {
        sleep();

        SoftAssert softly = new SoftAssert();
        softly.assertEquals(countOf(STEREOTYPE + "//span[contains(@class,'value-label')]"), 0, "Stereotype not cleared");
        softly.assertEquals(countOf(SELECTED), 0, "Property filter dropdowns not cleared");
        softly.assertEquals(countOf(FILTER_VALUE), 0, "Filter Value not cleared");
        softly.assertAll();
    }

    @Then("Filter by property condition drop down should be displayed default value {string}")
    public void filterByPropertyConditionDropDownShouldBeDisplayedDefaultValue(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement condition = getDriver().findElement(By.xpath("//label[text()='Condition (on how this works)']/following-sibling::div/app-select/ng-select/div/div"));
        System.out.println("Default value of condition is - " + condition.getText());
        assertEquals(condition.getText(), "IN", "TestCase Fail");
    }

    @Then("Selected condition should be shown in condition field {string}")
    public void selectedConditionShouldBeShownInConditionField(String testCase) {
        sleep();
        System.out.println(testCase);
        String propertyCondition = getDriver().findElement(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[3]")).getText();
        System.out.println("Property Condition : " + propertyCondition);
        assertEquals(propertyCondition, "NOT IN", "TestCase Fail");
    }

    @Then("^(Height|Space between items|Width|Font Size) input field shown default value$")
    public void verifyInputFieldDefaultValue(String fieldLabel) {
        sleep();

        Map<String, String> defaultValues = Map.of(
                "Height", "20",
                "Space between items", "10",
                "Width", "1",
                "Font Size", "12");

        String xpath = String.format(
                "//label[normalize-space()='%s']/following-sibling::app-inputtwowaybind//input",
                fieldLabel);
        String actualValue = getDriver().findElement(By.xpath(xpath)).getAttribute("value");

        System.out.println("Default " + fieldLabel + ": " + actualValue);
        assertEquals(actualValue, defaultValues.get(fieldLabel),
                "Incorrect default value for " + fieldLabel);
    }

    @Then("Default color of {string} in color picker field")
    public void DefaultColorOfInColorPickerField(String fieldName) {
        sleep();
        System.out.println("Default color of " + fieldName);
        String expectedColor = "";
        switch (fieldName) {
            case "Separators" -> expectedColor = "rgba(204, 214, 235, 1)";
            case "Font text" -> expectedColor = "rgba(255, 255, 255, 1)";
        }
        String widthColor = getDriver().findElement(By.xpath("//div[@class='color-pick-wrap']/input")).getCssValue("background-color");
        System.out.println("Default Width color: " + widthColor);
        assertEquals(widthColor, expectedColor, "TestCase Fail");
    }

    @Then("Start date and end date field should be in empty {string}")
    public void startDateAndEndDateFieldShouldBeInEmpty(String testCase) {
        sleep();
        System.out.println(testCase);
        String startDate = getDriver().findElement(By.xpath("//input[@placeholder='Start Date']")).getAttribute("value");
        String endDate = getDriver().findElement(By.xpath("//input[@placeholder='End Date']")).getAttribute("value");
        System.out.println("End Date: " + endDate);
        System.out.println("Start Date: " + startDate);
        assert startDate != null;
        assert endDate != null;
        boolean dateFields = startDate.isEmpty() && endDate.isEmpty();
        assertTrue(dateFields, "TestCase Fail");
    }
}