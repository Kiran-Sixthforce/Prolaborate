package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.apache.commons.validator.GenericValidator;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.WidgetConfigurationSteps;

import java.util.*;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;


public class RoadMapChartSettingsSteps extends BaseSteps  {


    @Then("Information on Hover toggle should be show state {string}")
    public void informationOnHoverToggleShouldBeShowStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartInfoOnHover = getDriver().findElement(By.id("chartInfoOnHover")).isSelected();
        System.out.println("chartInfoOnHover is Show state : " + chartInfoOnHover);
        assertTrue(chartInfoOnHover, "Testcase Fail");
        

    }

    @Then("Validate Information about road should not be displayed when hovering the road {string}")
    public void validateInformationAboutRoadShouldNotBeDisplayedWhenHoveringTheRoadRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        int toolTip = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]")).size();
        boolean informationOnHover = toolTip == 1;
        System.out.println("Information on hover shown : " + informationOnHover);
        assertFalse(informationOnHover, "Testcase Fail");
        

    }

    @Then("Validate Information about road should be displayed when hovering the road {string}")
    public void validateInformationAboutRoadShouldBeDisplayedWhenHoveringTheRoadRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        int toolTip = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]")).size();
        boolean informationOnHover = toolTip == 1;
        System.out.println("Information on hover shown : " + informationOnHover);
        assertTrue(informationOnHover, "Testcase Fail");
        


    }

    @Then("Validate display name of road should be displayed when hovering the road {string}")
    public void validateDisplayNameOfRoadShouldBeDisplayedWhenHoveringTheRoadRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        sleep();
        WebElement toolTip = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*/*[2]"));
        boolean displayName = toolTip.getText().equalsIgnoreCase("Module1");
        System.out.println("displayName is shown in Tooltip : " + displayName);
        assertTrue(displayName, "Testcase Fail");
        

    }

    @Then("Validate property value of road should be displayed when hovering the road {string}")
    public void validatePropertyValueOfRoadShouldBeDisplayedWhenHoveringTheRoadRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        WebElement toolTip = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[3][text()=' 1']"));
        boolean propertyValue = toolTip.isDisplayed();
        System.out.println("propertyValue is shown in Tooltip : " + propertyValue);
        assertTrue(propertyValue, "Testcase Fail");
        

    }

    @Then("Validate property value color of road should be displayed when hovering the road {string}")
    public void validatePropertyValueColorOfRoadShouldBeDisplayedWhenHoveringTheRoadRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        WebElement toolTip = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*/*[4]"));
        System.out.println("color " + toolTip.getCssValue("color"));
        boolean propertyValueColor = toolTip.getCssValue("color").equals("rgba(31, 119, 180, 1)");
        System.out.println("propertyValueColor is shown in Tooltip : " + propertyValueColor);
        assertTrue(propertyValueColor, "Testcase Fail");
        

    }

    @Then("Start date {string} and End date {string} should be displayed when hovering the road")
    public void startAndEndDateOfRoadShouldBeDisplayedWhenHoveringTheRoadRow(String expectedStartDate, String expectedEndDate) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement roadBar = getDriver().findElement(By.xpath("//*[@data-test='chart-label']"));

        mouseHover(roadBar);

        WebElement toolTip = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[3]"));

        String tooltipText = toolTip.getText();

        boolean datesDisplayed =
                tooltipText.contains("Start : " + expectedStartDate)
                        && tooltipText.contains("End  : " + expectedEndDate);

        System.out.println("Tooltip Text : " + tooltipText);

        assertTrue(datesDisplayed,
                "Expected Start Date: " + expectedStartDate
                        + ", Expected End Date: " + expectedEndDate
                        + " not found in tooltip.");
    }

    @Then("Validate color of road should be displayed based on selected color range {string}")
    public void validateColorOfRoadShouldBeDisplayedBasedOnSelectedColorRangeRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[@class='highcharts-series-group']//*[contains(@class, 'highcharts-tracker')]/*/*"));
        for (int i = 0; i < roads.size(); i++) {
            String rgbValueOfColor = roads.get(i).getCssValue("fill");
            String hexValueOfColor = Color.fromString(rgbValueOfColor).asHex();
            System.out.println("Color of road : " + hexValueOfColor);
            boolean colorOfRoad = hexValueOfColor.equals(WidgetConfigurationSteps.selectedColors.get(i));
            assertTrue(colorOfRoad, "Testcase Fail");
            

        }

    }

    @Then("Validate color of road should be displayed based on selected color range with specific color by data \\(specific color {string}) {string}")
    public void validateColorOfRoadShouldBeDisplayedBasedOnSelectedColorRangeWithSpecificColorByDataSpecificColorRow(String specificName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<Boolean> shown = new ArrayList<>();
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[@class='highcharts-series-group']//*[contains(@class, 'highcharts-tracker')]/*/*"));
        for (int i = 0; i < roads.size(); i++) {
            String rgbValueOfColor = roads.get(i).getCssValue("fill");
            String hexValueOfColor = Color.fromString(rgbValueOfColor).asHex();
            System.out.println("Color of road : " + hexValueOfColor);
            mouseHover(roads.get(i));
            WebElement roadName = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]"));//road name shown in tooltip when hover in road
            if (roadName.getText().equals(specificName)) {
                boolean colorOfRoad = hexValueOfColor.equals(WidgetConfigurationSteps.specificColor1);
                shown.add(colorOfRoad);
            } else {
                boolean colorOfRoad = hexValueOfColor.equals(WidgetConfigurationSteps.selectedColors.get(i));
                shown.add(colorOfRoad);
            }
        }
        boolean colorOfRoadShownProperly = !shown.contains(false);
        assertTrue(colorOfRoadShownProperly, "Testcase Fail");
        

    }

    @Then("Validate color of road should be displayed based on series Value {string}")
    public void validateColorOfRoadShouldBeDisplayedBasedOnSeriesValueRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<Boolean> shown = new ArrayList<>();
        List<String> legendNames = new ArrayList<>();
        List<String> colors = new ArrayList<>();
        List<WebElement> legends = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]"));
        for (int i = 0; i < legends.size() + legends.size(); i++) {
            int j = i + 1;
            if (j % 2 == 0) {
//                System.out.println(j);
                String color = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-legend-item')]/*)[" + j + "]")).getAttribute("fill");
                colors.add(color);
            } else {
                String legendName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-legend-item')]/*)[" + j + "]")).getText();
                legendNames.add(legendName);
            }
        }
        System.out.println("Legends Names : " + legendNames);
        System.out.println("colors Shown : " + colors);
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[@class='highcharts-series-group']//*[contains(@class, 'highcharts-tracker')]/*/*"));
        for (int i = 0; i < roads.size(); i++) {
            WebElement road = roads.get(i);
            scroll(By.xpath("(//*[@class='highcharts-series-group']//*[contains(@class, 'highcharts-tracker')]/*/*)[" + (i + 1) + "]"));
            sleep();
            mouseHover(getDriver().findElement(By.xpath("//span[text()='Chart Settings']")));
            sleep();
            String rgbValueOfColor = road.getCssValue("fill");
            String hexValueOfColor = Color.fromString(rgbValueOfColor).asHex();
            System.out.println("Color of road : " + hexValueOfColor);
            mouseHover(road);
            WebElement roadName = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]"));//road name shown in tooltip when hover in road
            String colorCodeValue = roadName.getText();
            System.out.println("Name of road : " + colorCodeValue);
            int j = legendNames.indexOf(colorCodeValue);//for index of color
//            System.out.println(j);
            boolean colorOfRoad = colors.get(j).equals(hexValueOfColor);
            shown.add(colorOfRoad);
        }
        System.out.println(shown);
        boolean colorOfRoadShownProperly = !shown.contains(false);
        assertTrue(colorOfRoadShownProperly, "Testcase Fail");
        

    }

    @Then("Font style of texts in chart should be in selected font family {string} {string}")
    public void fontStyleOfTextsInChartShouldBeInSelectedFontFamilyRow(String fontFamily, String testCase) {
        sleep();
        System.out.println(testCase);
        Set<String> fontFamilyExpected = new HashSet<>();
        fontFamilyExpected.add(fontFamily);
        List<String> fontFamilyShown = new ArrayList<>();
        List<WebElement> allTextInChart = getDriver().findElements(By.xpath("//highcharts-chart//*[text()]"));
        for (WebElement text : allTextInChart) {
            if (!text.getText().trim().isEmpty()) {
                System.out.println(text.getText() + " - " + text.getCssValue("font-family").replaceAll("^\"|\"$", ""));
                fontFamilyShown.add(text.getCssValue("font-family").replaceAll("^\"|\"$", ""));
            }

        }
        System.out.println("Font family: " + fontFamilyShown);
        Set<String> fontFamilyOfText = new LinkedHashSet<>(fontFamilyShown);
        System.out.println("Font family: " + fontFamilyOfText);
        boolean textStyle = fontFamilyExpected.equals(fontFamilyOfText);
        System.out.println("Font style shown properly : " + textStyle);
        assertTrue(textStyle, "Testcase Fail");
        

    }

    @Then("Font size of texts in chart should be in entered font size {string}  {string}")
    public void fontSizeOfTextsInChartShouldBeInEnteredFontSizeRow(String fontSize, String testCase) {
        sleep();
        System.out.println(testCase);
        Set<String> fontSizeExpected = new HashSet<>();
        fontSizeExpected.add(fontSize);
        List<String> fontSizeShown = new ArrayList<>();
        List<WebElement> roadLabelTextInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]//*[text()]"));
        for (WebElement text : roadLabelTextInChart) {
            fontSizeShown.add(text.getCssValue("font-size"));
        }
        System.out.println("Font size: " + fontSizeShown);
        Set<String> fontSizeOfText = new LinkedHashSet<>(fontSizeShown);
        System.out.println("Font size: " + fontSizeOfText);
        boolean textSize = fontSizeExpected.equals(fontSizeOfText);
        System.out.println("Font size shown properly : " + textSize);
        assertTrue(textSize, "Testcase Fail");
        

    }

    @Then("Text color of texts in chart should be in selected color {string}  {string}")
    public void textColorOfTextsInChartShouldBeInSelectedColorRow(String textColorSelected, String testCase) {
        sleep();
        System.out.println(testCase);
        Set<String> textColorExpected = new HashSet<>();
        textColorExpected.add(textColorSelected);
        List<String> textColorShown = new ArrayList<>();
        List<WebElement> roadLabelTextInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]//*[text()]"));
        for (WebElement backgroundColor : roadLabelTextInChart) {
            textColorShown.add(Color.fromString(backgroundColor.getCssValue("fill")).asHex());
        }
        System.out.println("Text color: " + textColorShown);
        Set<String> colorOfText = new LinkedHashSet<>(textColorShown);
        System.out.println("Text color: " + colorOfText);
        boolean textColor = textColorExpected.equals(colorOfText);
        System.out.println("Text Color shown properly : " + textColor);
        assertTrue(textColor, "Testcase Fail");
        

    }

    @Then("Height of roads in chart should be in entered height {string}  {string}")
    public void heightOfRoadsInChartShouldBeInEnteredHeightRow(String height, String testCase) {
        sleep();
        System.out.println(testCase);
        Set<String> heightExpected = new HashSet<>();
        heightExpected.add(height);
        List<String> heightActual = new ArrayList<>();
        List<WebElement> roadHeightInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-series highcharts')]/*/*"));
        for (WebElement heightInChart : roadHeightInChart) {
            heightActual.add(heightInChart.getAttribute("height"));
        }
        System.out.println("Height: " + heightActual);
        Set<String> heightOfBar = new LinkedHashSet<>(heightActual);
        System.out.println("Height: " + heightOfBar);
        boolean roadHeight = heightExpected.equals(heightOfBar);
        System.out.println("Height shown properly : " + roadHeight);
        assertTrue(roadHeight, "Testcase Fail");
        


    }

    @Then("Click through capability toggle button should be in ON state {string}")
    public void clickThroughCapabilityToggleButtonShouldBeInONStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartClickThroughCapability = getDriver().findElement(By.id("chartClickThroughCapability")).isSelected();
        System.out.println("chartClickThroughCapability toggle is ON : " + chartClickThroughCapability);
        assertTrue(chartClickThroughCapability, "Testcase Fail");
        

    }

    @Then("Road map bar should be clickable and shown property window after click {string}")
    public void roadMapBarShouldBeClickableAndShownPropertyWindowAfterClickRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementBar = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-data-labels')]/*[1])"));
        elementBar.click();
        String propertyWindow = getDriver().findElement(By.xpath("//div[contains(@class,'property-window ')]")).getAttribute("class");
        assert propertyWindow != null;
        boolean propertyWindowShown = propertyWindow.contains("window-open");
        System.out.println("Property window shown :" + propertyWindowShown);
        assertTrue(propertyWindowShown, "Testcase Fail");//validating

    }

    @Then("Road map bar should not be clickable and not shown property window after click {string}")
    public void roadMapBarShouldNotBeClickableAndNotShownPropertyWindowAfterClickRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementBar = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
        elementBar.click();
        String propertyWindow = getDriver().findElement(By.xpath("//div[contains(@class,'property-window ')]")).getAttribute("class");
        assert propertyWindow != null;
        boolean propertyWindowShown = propertyWindow.contains("window-open");
        System.out.println("Property window shown :" + propertyWindowShown);
        assertFalse(propertyWindowShown, "Testcase Fail");//validating

    }

    @Then("Road map bar of group item should not be clickable {string}")
    public void roadMapBarOfGroupItemShouldNotBeClickableRow(String testCase)  {
        sleep();
        System.out.println(testCase);
        WebElement elementBar = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
        elementBar.click();
        String propertyWindow = getDriver().findElement(By.xpath("//div[contains(@class,'property-window ')]")).getAttribute("class");
        assert propertyWindow != null;
        boolean propertyWindowShown = propertyWindow.contains("window-open");
        System.out.println("Property window shown :" + propertyWindowShown);
        assertFalse(propertyWindowShown, "Testcase Fail");//validating

    }

    @Then("Road map bar of groups should be expanded state  {string}")
    public void roadMapBarOfGroupsShouldBeExpandedStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedRoadName = new ArrayList<>(Arrays.asList("Module", "Module1", "ProlTask", "ProlTask1", "ProlTask2"));
        List<String> actualRoadName = new ArrayList<>();
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-treegrid-node-level')]"));
        for (WebElement road : roads) {
            actualRoadName.add(road.getText());
        }
        System.out.println("Actual Road Names: " + actualRoadName);
        System.out.println("Expected Road Names: " + expectedRoadName);
        assertEquals(actualRoadName, expectedRoadName, "Testcase Fail");
        

    }

    @Then("Road map bar of groups should be collapsed state {string}")
    public void roadMapBarOfGroupsShouldBeCollapsedStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedRoadName = new ArrayList<>(Arrays.asList("Module", "ProlTask"));
        List<String> actualRoadName = new ArrayList<>();
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-treegrid-node-level')]"));
        for (WebElement road : roads) {
            actualRoadName.add(road.getText());
        }
        System.out.println("Actual Road Names: " + actualRoadName);
        System.out.println("Expected Road Names: " + expectedRoadName);
        assertEquals(actualRoadName, expectedRoadName, "Testcase Fail");
        


    }

    @Then("Timeline toggle should be in show state {string}")
    public void timelineToggleShouldBeInShowStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartTimeline = getDriver().findElement(By.id("chartTimeline")).isSelected();
        System.out.println("chartTimeline toggle is ON : " + chartTimeline);
        assertTrue(chartTimeline, "Testcase Fail");
        

    }

    @Then("Time of chart should not be shown in road map chart {string}")
    public void timeOfChartShouldNotBeShownInRoadMapChartRow(String testCase) {
        sleep();
        System.out.println(testCase);
        int chartTimeline = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-axis-labels')]//*[text()='02-Aug-22']")).size();
        System.out.println("chartTimeline is not shown : " + chartTimeline);
        assertEquals(chartTimeline, 0, "Testcase Fail");
        

    }

    @Then("Specify start date of chart should be shown in road map chart {string} {string}")
    public void specifyStartDateOfChartShouldBeShownInRoadMapChartRow(String date, String testCase) {
        sleep();
        System.out.println(testCase);
        String chartTimelineStartDate = getDriver().findElement(By.xpath("//*[@data-test='road-map-xaxis-labels-0']/*[1]")).getAttribute("textContent");
        System.out.println("chartTimeline start date  : " + chartTimelineStartDate);
        assertEquals(chartTimelineStartDate, date, "Testcase Fail");
        

    }

    @Then("Specify end date of chart should be shown in road map chart {string} {string}")
    public void specifyEndDateOfChartShouldBeShownInRoadMapChartRow(String date, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualTimeline = new ArrayList<>();
        List<WebElement> timelineDates = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels')])[1]//*"));
        for (WebElement timelineDate : timelineDates) {
            if (timelineDate.isDisplayed() && !timelineDate.getText().trim().isEmpty()) {
                String chartTimelineStartDate = timelineDate.getText().trim();
                System.out.println("chartTimeline start date  : " + chartTimelineStartDate);
                actualTimeline.add(chartTimelineStartDate);
            }
        }
        assertEquals(actualTimeline.get(actualTimeline.size()-1), date, "Testcase Fail");
        
    }

    @Then("Timeline of chart should be shown in road map chart as year wise {string}")
    public void timelineOfChartShouldBeShownInRoadMapChartAsYearWiseRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualTimeline = new ArrayList<>();
        List<WebElement> timelineDates = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels')])[1]//*"));
        for (WebElement timelineDate : timelineDates) {
            if (timelineDate.isDisplayed() && !timelineDate.getText().trim().isEmpty()) {
                String chartTimelineStartDate = timelineDate.getText().trim();
                System.out.println("chartTimeline start date  : " + chartTimelineStartDate);
                actualTimeline.add(chartTimelineStartDate);
            }
        }
        assertFalse(actualTimeline.isEmpty());
        for (String formate : actualTimeline){
            boolean dateFormat = GenericValidator.isDate(formate, "yyyy", true);
            assertTrue(dateFormat, "Testcase Fail");
            
        }
    }

    @Then("Timeline of chart should be shown in road map chart as week wise {string}")
    public void timelineOfChartShouldBeShownInRoadMapChartAsWeekWiseRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualTimeline = new ArrayList<>();
        List<WebElement> timelineDates = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels')])[1]//*"));
        for (WebElement timelineDate : timelineDates) {
            if (timelineDate.isDisplayed() && !timelineDate.getText().trim().isEmpty()) {
                String chartTimelineStartDate = timelineDate.getText().trim();
                System.out.println("chartTimeline start date  : " + chartTimelineStartDate);
                actualTimeline.add(chartTimelineStartDate);
            }
        }
        assertFalse(actualTimeline.isEmpty());
        for (String formate : actualTimeline){
            boolean dateFormat = formate.contains("Week");
            assertTrue(dateFormat, "Testcase Fail");
            
        }

    }

    @Then("Timeline of chart should be shown in road map chart as date wise {string}")
    public void timelineOfChartShouldBeShownInRoadMapChartAsDateWiseRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualTimeline = new ArrayList<>();
        List<WebElement> timelineDates = getDriver().findElements(By.xpath("//*[@data-test='road-map-xaxis-labels-0']/*"));
        for (WebElement timelineDate : timelineDates) {
            if (timelineDate.isDisplayed() && !timelineDate.getText().trim().isEmpty()) {
                String chartTimelineStartDate = timelineDate.getText().trim();
                System.out.println("chartTimeline date  : " + chartTimelineStartDate);
                actualTimeline.add(chartTimelineStartDate);
            }
        }
        assertFalse(actualTimeline.isEmpty());
        for (String formate : actualTimeline){
            boolean dateFormat = GenericValidator.isDate(formate, "dd-MMM-yy", true);
            assertTrue(dateFormat, "Testcase Fail");
            
        }
    }

    @Then("Timeline of chart should be shown in road map chart as month wise {string}")
    public void timelineOfChartShouldBeShownInRoadMapChartAsMonthWiseRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String chartTimelineDate = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels')])[1]//*[3]")).getAttribute("textContent");
        System.out.println("chartTimeline date  : " + chartTimelineDate);
        boolean dateFormat = GenericValidator.isDate(chartTimelineDate, "MMM", true);
        assertTrue(dateFormat, "Testcase Fail");
        

    }

    @Then("Timeline date format of chart should be shown in as per the chosen {string} {string}")
    public void timelineDateFormatOfChartShouldBeShownInAsPerTheChosenRow(String selectedDateFormat, String testCase) {
        sleep();
        System.out.println(testCase);
        String chartTimelineDate = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels')])[1]//*[3]")).getAttribute("textContent");
        System.out.println("chartTimeline date  : " + chartTimelineDate);
        boolean dateFormat = GenericValidator.isDate(chartTimelineDate, selectedDateFormat, true);
        assertTrue(dateFormat, "Testcase Fail");
        

    }

    @Then("Timeline position of chart should be top by default in settings {string}")
    public void timelinePositionOfChartShouldBeTopByDefaultInSettingsRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String timelinePositionField = getDriver().findElement(By.xpath("//label[text()='Position']//following::span[2]")).getText();
        System.out.println("Timeline by default Position is->" + timelinePositionField);
        boolean timelinePosition = timelinePositionField.equalsIgnoreCase("Top");
        assertTrue(timelinePosition, "Testcase Fail");
        

    }

    @Then("Separators toggle should be in Yes state {string}")
    public void separatorsToggleShouldBeInYesStateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean separatorsToggle = getDriver().findElement(By.id("chartSeparators")).isSelected();
        System.out.println("Separators toggle is Yes state -> " + separatorsToggle);
        assertTrue(separatorsToggle, "Testcase Fail");
        

    }

    @Then("Separators should not be shown in road map chart {string}")
    public void separatorsShouldNotBeShownInRoadMapChartRow(String testCase) {
        sleep();
        System.out.println(testCase);
        int chartSeparators = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*[@stroke-width='1']")).size();
        System.out.println("chartSeparators in charts->" + chartSeparators);
        boolean separators = chartSeparators == 0;
        assertTrue(separators, "Testcase Fail");
        

    }

    @Then("Separators should be shown in road map chart when reduced width {string} {string}")
    public void separatorsShouldBeShownInRoadMapChartWhenReducedWidthRow(String width, String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> chartSeparators = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*"));
        for (WebElement chartSeparator : chartSeparators){
            String cssValue = chartSeparator.getCssValue("stroke-width");
            assertEquals(cssValue, width+"px");
        }
        

    }

    @Then("Separators should be shown in road map chart when increase width {string} {string}")
    public void separatorsShouldBeShownInRoadMapChartWhenIncreaseWidthRow(String width, String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> chartSeparators = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*"));
        for (WebElement chartSeparator : chartSeparators){
            String cssValue = chartSeparator.getCssValue("stroke-width");
            assertEquals(cssValue, width+"px");
        }
        

    }

    @Then("Separator color should be shown as per the chosen in road map chart {string}")
    public void separatorColorShouldBeShownAsPerTheChosenInRoadMapChartRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> chartSeparators = getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*"));
        assertFalse(chartSeparators.isEmpty());
        for (WebElement chartSeparator : chartSeparators){
            String cssValue = Color.fromString(chartSeparator.getCssValue("stroke")).asHex();
            assertEquals(cssValue, WidgetConfigurationSteps.separatorColor);
        }
        

    }

    @Then("Milestone should be shown in road map chart with milestone name {string} {string}")
    public void milestoneShouldBeShownInRoadMapChartWithMilestoneNameRow(String expectedMilestoneName, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedMilestoneNames = new ArrayList<>(Collections.singletonList(expectedMilestoneName));
        List<String> actualMilestoneNames = new ArrayList<>();
        List<WebElement> milestones = getDriver().findElements(By.xpath("//highcharts-chart//span/span"));
        for (WebElement milestone : milestones) {
            actualMilestoneNames.add(milestone.getText());
        }
        System.out.println("Milestone names: " + actualMilestoneNames);
        assertEquals(actualMilestoneNames, expectedMilestoneNames, "Testcase Fail");//milestone in chart
        

    }

    @Then("Milestone should not be shown in road map chart {string}")
    public void milestoneShouldNotBeShownInRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> milestoneName = getDriver().findElements(By.xpath("//highcharts-chart//span/span"));
        boolean milestoneDisplayed = milestoneName.isEmpty();
        assertTrue(milestoneDisplayed, "Testcase Fail");//milestone in chart
        


    }

    @Then("Milestone should be shown in road map chart with color {string} {string}")
    public void milestoneShouldBeShownInRoadMapChartWithColorRow(String expectedMilestoneColor, String testCase) {
        sleep();
        System.out.println(testCase);
        String milestoneColor = getDriver().findElement(By.xpath("//highcharts-chart//span/span")).getCssValue("background-color");
        String milestoneColorHex = Color.fromString(milestoneColor).asHex();
        System.out.println("Milestone Color Hex: " + milestoneColorHex);
        assertEquals(milestoneColorHex, expectedMilestoneColor, "Testcase Fail");//milestone in chart
        

    }

    @Then("Multiple Milestone should be shown in road map chart with milestone name {string} {string} {string}")
    public void multipleMilestoneShouldBeShownInRoadMapChartWithMilestoneNameRow(String milestoneName1, String milestoneName2, String testCase)  {
        sleep();
        System.out.println(testCase);
        List<String> expectedMilestoneNames = new ArrayList<>(Arrays.asList(milestoneName1, milestoneName2));
        List<String> actualMilestoneNames = new ArrayList<>();
        List<WebElement> milestones = getDriver().findElements(By.xpath("//highcharts-chart//span/span"));
        for (WebElement milestone : milestones) {
            actualMilestoneNames.add(milestone.getText());
        }
        System.out.println("Milestone names: " + actualMilestoneNames);
        assertEquals(actualMilestoneNames, expectedMilestoneNames, "Testcase Fail");//milestone in chart
        

    }

}
