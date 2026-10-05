package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.apache.commons.validator.GenericValidator;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.*;
import org.openqa.selenium.Point;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.Select;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.WidgetConfigurationSteps;
import org.testng.asserts.SoftAssert;
import prolaborate.utils.FileUtil;
import prolaborate.utils.WaitUtils;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.List;

import static java.util.Collections.sort;
import static org.test.prolaborate.stepDefinitions.common.LifecycleConfigurationSteps.expectedLifeCycleConfigPropertiesMap;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class LifeCycleRoadMapSteps extends BaseSteps {

    SoftAssert softAssert = new SoftAssert();

    @Then("User should see lifecycle roadmap in under the chart type {string}")
    public void user_should_see_lifecycle_roadmap_in_under_the_chart_type_(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> chartTypesShown = new ArrayList<>();
        List<WebElement> chartTypes = getDriver().findElements(By.xpath("//label[text()='Choose Chart Type']/following::div[1]/div"));
        for (WebElement chartType : chartTypes) {
            chartTypesShown.add(chartType.getText());
        }
        assertTrue(chartTypesShown.contains("Lifecycle Road Map"), "LifeCycle Road Map not available\nTestCase Fail");
    }

    @Then("Lifecycle road map should be in selected state {string}")
    public void lifecycleRoadMapShouldBeInSelectedState(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String aClass = getDriver().findElement(By.xpath("//p[text()='Lifecycle Road Map']//parent::div")).getAttribute("class");
        assert aClass != null;
        assertTrue(aClass.contains("selected"),
                "Lifecycle Road Map is not in selected state"
        );
    }

    @Then("Designer configuration page should be shown {string}")
    public void designerConfigurationPageShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean designerConfiguration = getDriver().findElement(By.xpath("//div[contains(@class,'container-fluid')]")).isDisplayed();
        assertTrue(designerConfiguration,
                "Designer Configuration Session not Displayed"
        );
    }

    @Then("Report configuration choose a report dropDown should be shown")
    public void reportConfigurationChooseAReportDropDownShouldBeShown() {
        sleep();
        List<WebElement> elements = getDriver().findElements(
                By.xpath("//label[contains(text(),'How do you want to build')]")
        );

        assertFalse(elements.isEmpty(), "Configure section is hidden");
        assertTrue(elements.get(0).isDisplayed(), "Configure section is hidden");
    }

    @Then("Report configuration choose a report dropDown should be hidden {string}")
    public void reportConfigurationChooseAReportDropDownShouldBeHidden(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> elements = getDriver().findElements(
                By.xpath("//label[contains(text(),'How do you want to build')]")
        );

        assertTrue(elements.isEmpty(), "Configure section is still visible but it should be hidden");
    }

    @Then("Repository browser should be shown under source selection {string}")
    public void repositoryBrowserShouldBeShownUnderSourceSelection(String testCase) {
        sleep();
        System.out.println(testCase);
        String repositoryBrowser = getDriver().findElement(By.xpath("//p-treenode")).getText();//repository browser under source selection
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

    @Then("Selected item should be shown in selected source field {string} {string}")
    public void selectedItemShouldBeShownInSelectedSourceFieldSelectedItem(@NonNull String selectedItem, String testCase) {
        sleep();
        System.out.println(testCase);

        List<String> expected = new ArrayList<>(List.of(selectedItem.split(",")));
        List<String> actual = new ArrayList<>();
        List<WebElement> selectedSources = getDriver().findElements(By.xpath("//label[text()='Selected Source']/following-sibling::div/div"));
        for (WebElement selectedSource : selectedSources) {
            actual.add(selectedSource.getText().trim());
        }
        sort(expected);
        sort(actual);
        assertEquals(actual, expected, "Artifacts not listed based on select in selected source\nTestcase Fail");
        System.out.println("Artifacts listed based on select in selected source\nTestcase Pass");

    }

    @Then("Designer Configuration field should be in disabled state {string}")
    public void designerConfigurationFieldShouldBeInDisabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        String aClass = getDriver().findElement(By.xpath("//div[@class='designer-configuration']/div[2]")).getAttribute("class");//designer configuration field class value
        assert aClass != null;
        assertTrue(aClass.contains("disable"), "Designer Configuration is Enabled");

    }

    @Then("Designer Configuration fields should be in enable state {string}")
    public void designerConfigurationFieldsShouldBeInEnableState(String testCase) {
        sleep();
        System.out.println(testCase);
        String aClass = getDriver().findElement(By.xpath("//div[@class='designer-configuration']/div[2]")).getAttribute("class");//designer configuration field class value
        assert aClass != null;
        assertFalse(aClass.contains("disable"), "Designer Configuration is Disable");
    }

    @Then("Fully qualified name toggle button should be shown {string}")
    public void fullyQualifiedNameToggleButtonShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement stereotypeFqNameToggle = getDriver().findElement(By.id("stereotypeFqName"));
        assertTrue(stereotypeFqNameToggle.isDisplayed());
    }

    @Then("Stereotype dropdown filed should be shown {string}")
    public void stereotypeDropdownFiledShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement stereotypeField = getDriver().findElement(By.xpath("//app-advroadmap-chart-form//div//div//span[text()='Stereotype*']"));
        assertTrue(stereotypeField.isDisplayed());
    }

    @Then("Stereotype dropdown should be open {string}")
    public void stereotypeDropdownShouldBeOpen(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement dropdownPanel = getDriver().findElement(By.tagName("ng-dropdown-panel"));
        assertTrue(dropdownPanel.isDisplayed());
    }

    private List<String> getDropdownValues() {

        WaitUtils.waitUntilVisible(By.xpath("//ng-dropdown-panel//span"));

        List<WebElement> elements = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        return elements.stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();
    }

    private void validateDropdownValues(List<String> expectedValues) {

        List<String> actualValues = new ArrayList<>(getDropdownValues());

        sort(actualValues);
        sort(expectedValues);

        assertEquals(actualValues, expectedValues,
                "Dropdown values are not matching");
    }

    @Then("{string} dropdown should list")
    public void dropdownShouldList(String dropdownName, @NonNull DataTable table) {
        sleep();
        System.out.println("DropDown : " + dropdownName);
        List<String> expectedValues = new ArrayList<>(table.asList());
        validateDropdownValues(expectedValues);
    }

    @Then("Selected stereotype should be shown in specify stereotype field {string} {string}")
    public void selectedStereotypeShouldBeShownInSpecifyStereotypeField(String stereoType, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement stereoTypeField = getDriver().findElement(By.xpath("(//ng-select)[1]//span[text()='" + stereoType + "']"));
        assertTrue(stereoTypeField.isDisplayed());
    }

    @Then("Filter by property dropdown filed should be shown {string}")
    public void filterByPropertyDropdownFiledShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean filterByProperty = getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][1]")).isDisplayed();
        assertTrue(filterByProperty, "Filter By Property is not displayed");
    }

    @Then("Dropdown should shown {string}")
    public void dropdownShouldShown(String expectedValues) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = Arrays.stream(expectedValues.split(","))
                .map(String::trim)
                .sorted()
                .toList();

        By dropdownList = By.xpath("//ng-dropdown-panel//*[@role='option']");

        List<WebElement> values = getDriver().findElements(dropdownList);

        List<String> actual = values.stream()
                .map(e -> e.getText().trim())
                .sorted()
                .toList();

        assertEquals(actual, expected, "Dropdown values mismatch");
    }

    @Then("Dropdown should contain {string}")
    public void dropdownShouldContain(String expectedValues) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = Arrays.stream(expectedValues.split(","))
                .map(String::trim)
                .toList();

        By dropdownList = By.xpath("//ng-dropdown-panel//*[@role='option']");

        List<String> actual = getDriver().findElements(dropdownList)
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        assertTrue(
                actual.containsAll(expected),
                "Dropdown values not found. Expected: "
                        + expected + " Actual: " + actual
        );
    }

    @Then("Dropdown should not contain {string}")
    public void dropdownShouldNotContain(String unexpectedValues) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> unexpected = Arrays.stream(unexpectedValues.split(","))
                .map(String::trim)
                .toList();

        By dropdownList = By.xpath("//ng-dropdown-panel//*[@role='option'] | //a[contains(@data-test,'-action-')]");

        List<String> actual = getDriver().findElements(dropdownList)
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        for (String value : unexpected) {
            assertFalse(
                    actual.contains(value),
                    "Dropdown should not contain '" + value + "'. Actual values: " + actual
            );
        }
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

    @Then("Validation message should be shown in modal window footer {string}")
    public void validationMessageShouldBeShownInModalWindowFooter(String testCase) {
        sleep();
        System.out.println(testCase);
        String ValidationMessage = getDriver().findElement(By.xpath("//div[contains(@class,'modal-footer')]")).getText();
        int queryConfiguration = getDriver().findElements(By.xpath("//h3[text()='Query Configuration']")).size();
        boolean msg = ValidationMessage.contains("Please choose the required information or fill mandatory fields highlighted in red and then click ");
        assertTrue(msg,"Error message is not shown");
        assertEquals(queryConfiguration, 0, "Query page redirected");
    }

    @Then("Validation message should be shown in stereotype dropdown field {string}")
    public void validationMessageShouldBeShownInStereotypeDropdownField(String testCase) {
        sleep();
        System.out.println(testCase);
        String ValidationMessage = getDriver().findElement(By.xpath("//div[@class='designer-type-stereotype-filters']//p[1]")).getText();
        assertTrue(ValidationMessage.contains("Please select the Stereotype"),"Error message is not shown");
    }

    @Then("Selected stereotype based lifecycle road map chart should displayed {string}")
    public void selectedStereotypeBasedLifecycleRoadMapChartShouldDisplayed(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chart = getDriver().findElement(By.xpath("//*[@class='highcharts-series-group']")).isDisplayed();
        assertTrue(chart,"Chart is not Displayed");
    }

    @Then("Color of lifeCycle road map should shown based on lifeCycle configuration {string}")
    public void colorOfLifeCycleRoadMapShouldShownBasedOnLifeCycleConfiguration(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> barParts = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-series') and not(contains(@class,'navigator'))and @opacity='1']//*[name()='path']"));
        for (WebElement barPart : barParts) {
            String actualBarPartColor = String.valueOf(Color.fromString(barPart.getAttribute("fill")).asHex());
            mouseHover(barPart);
            String lifeCycleName = getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-label highcharts-tooltip')]/*/*[1]")).getText();
            assertEquals(actualBarPartColor, expectedLifeCycleConfigPropertiesMap.get(lifeCycleName));
        }
    }

    @Then("End life bar should shown in last tag value in Lifecycle road map {string}")
    public void endLifeBarShouldShownInLastTagValueInLifecycleRoadMap(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualElementName = new ArrayList<>();
        List<WebElement> elementsName = getDriver().findElements(By.xpath("//*[@data-test='chart-label']"));
        for (WebElement elementName : elementsName) {
            actualElementName.add(elementName.getAttribute("data-test-name"));
        }
        System.out.println(actualElementName);
        String lastBar = actualElementName.get(4);
        assertEquals(lastBar,"End of Life");
    }

    @Then("Query field should be disable state {string}")
    public void queryFieldShouldBeDisableState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean queryField = getDriver().findElement(By.xpath("//textarea[@placeholder='Enter Query here']")).isEnabled();
        assertFalse(queryField);
    }

    @Then("Legend toggle option should be shown in chart settings page {string}")
    public void legendToggleOptionShouldBeShownInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartLegend = getDriver().findElement(By.id("chartLegend")).isSelected();
        assertTrue(chartLegend);
    }

    @Then("Legend should shown in rendering chart {string}")
    public void legendShouldShownInRenderingChart(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedLegendNames = new ArrayList<>();
        expectedLegendNames.add("Plan");
        expectedLegendNames.add("Go Live");
        expectedLegendNames.add("Active");
        expectedLegendNames.add("Sunset");
        expectedLegendNames.add("End of Life");
        List<String> actualLegendNames = new ArrayList<>();
        List<WebElement> elementsName = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[text()] "));
        for (WebElement elementName : elementsName) {
            actualLegendNames.add(elementName.getText());
        }
        assertEquals(actualLegendNames,expectedLegendNames);
    }

    @Then("Legend should not shown in rendering chart {string}")
    public void legendShouldNotShownInRenderingChart(String testCase) {
        sleep();
        System.out.println(testCase);
        int legend = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[text()] ")).size();
        assertEquals(legend,0);
    }

    @Then("Information on Hover toggle option should be shown in chart settings page {string}")
    public void informationOnHoverToggleOptionShouldBeShownInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartInfoOnHover = getDriver().findElement(By.id("chartInfoOnHover")).isSelected();
        assertTrue(chartInfoOnHover);
    }

    @Then("Information should shown in rendering chart when hover the road bar {string}")
    public void informationShouldShownInRenderingChartWhenHoverTheRoadBar(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementsName = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-label highcharts')]/*[text()])[1]"));//road bar
        mouseHover(elementsName);
        WebElement toolTip = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]"));
        assertEquals(toolTip.getText(),"Plan");
    }

    @Then("Information should not shown in rendering chart when hover the road bar")
    public void informationShouldNotShownInRenderingChartWhenHoverTheRoadBar() {
        waitForAppReady();
        waitForCommonLoader();
        WebElement roadBar = getDriver().findElement(By.xpath("(//*[@data-test='chart-label'])[1]"));//road bar
        mouseHover(roadBar);
        List<WebElement> toolTips = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]"));

        assertTrue(
                toolTips.isEmpty() ,
                "Tooltip information should not be displayed when hovering over the road bar");
    }

    @Then("Legend ellipsis toggle option should be shown in chart settings page {string}")
    public void legendEllipsisToggleOptionShouldBeShownInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartLegendEllipsis = getDriver().findElement(By.id("chartLegendEllipsis")).isSelected();
        assertTrue(chartLegendEllipsis);
    }

    @Then("Legend should shown legend ellipsis format in rendering chart when Legend ellipsis toggle is enable {string}")
    public void legendShouldShownLegendEllipsisFormatInRenderingChartWhenLegendEllipsisToggleIsEnable(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement legend = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-legend-item highcharts')])[1]"));
        assertEquals(legend.getText(), "Active Legend Elli...");

    }

    @Then("Legends Position option should be shown in chart settings page {string}")
    public void legendsPositionOptionShouldBeShownInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean legendPosition = getDriver().findElement(By.xpath("//label[text()='Legend Position']/following::app-select/ng-select")).isDisplayed();
        assertTrue(legendPosition);
    }

    @Then("Legends Position option field should be shown Bottom in chart settings page {string}")
    public void legendsPositionOptionFieldShouldBeShownBottomInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        String legendPosition = getDriver().findElement(By.xpath("//label[text()='Legend Position']/following::app-select/ng-select//span[text()][2]")).getText();
        System.out.println(legendPosition);
        assertEquals(legendPosition,"Bottom");
    }

    @Then("Legends Position option field should be shown Right in chart settings page {string}")
    public void legendsPositionOptionFieldShouldBeShownRightInChartSettingsPage(String testCase) {
        sleep();
        System.out.println(testCase);
        String legendPosition = getDriver().findElement(By.xpath("//label[text()='Legend Position']/following::app-select/ng-select//span[text()][2]")).getText();
        System.out.println(legendPosition);
        assertEquals(legendPosition,"Right");
    }

    @Then("Legends Position should be in bottom of the lifecycle road map chart {string}")
    public void legendsPositionShouldBeInBottomOfTheLifecycleRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement element = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-legend highcharts')]"));
        //Used points class to get x and y coordinates of element.
        Point point = element.getLocation();
        int xCord = point.getX();
        System.out.println("Position of the webelement from left side is " + xCord + " pixels");
        int yCord = point.getY();
        System.out.println("Position of the webelement from top side is " + yCord + " pixels");
        assertTrue(yCord>300);
    }

    @Then("Legends Position should be in right of the lifecycle road map chart {string}")
    public void legendsPositionShouldBeInRightOfTheLifecycleRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement element = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-legend highcharts')]"));
        //Used points class to get x and y coordinates of element.
        Point point = element.getLocation();
        int xCord = point.getX();
        System.out.println("Position of the webelement from left side is " + xCord + " pixels");
        int yCord = point.getY();
        System.out.println("Position of the webelement from top side is " + yCord + " pixels");
        assertTrue(yCord > 170 && xCord > 1300);
    }

    @Then("Font Family option field should be shown in Lifecycle Rod Map Settings {string}")
    public void fontFamilyOptionFieldShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean fontFamily = getDriver().findElement(By.xpath("//label[text()='Font Family']/following::app-select/ng-select")).isDisplayed();
        assertTrue(fontFamily);
    }

    @Then("Font style should be {string} in chart")
    public void fontStyleShouldBeInChart(String expectedFontFamily) {
        waitForCommonLoader();
        WebElement page = getDriver().findElement(By.tagName("app-highchart-page"));
        List<WebElement> textElements = page.findElements(By.xpath(
                ".//*[not(self::script or self::style) and normalize-space(text()) != '']"
        ));
        for (WebElement el : textElements) {
            String fontFamily = el.getCssValue("font-family").replaceAll("^\"|\"$", "");
            assertEquals(fontFamily, expectedFontFamily);
        }
    }

    @Then("Font Size option field should be shown in Lifecycle Rod Map Settings {string}")
    public void fontSizeOptionFieldShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean fontSize = getDriver().findElement(By.xpath("//label[text()='Font Size']/following-sibling::app-inputtwowaybind//input")).isDisplayed();
        assertTrue(fontSize);
    }

    @Then("Font size should be shown based on entered in font size field {string} {string}")
    public void fontSizeShouldBeShownBasedOnEnteredInFontSizeField(String expectedFontSize, String testCase) {
        sleep();
        System.out.println(testCase);

        List<WebElement> roadLabelTextInChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]//*[text()]"));
        for (WebElement text : roadLabelTextInChart) {
            String actualFontSize = text.getCssValue("font-size");
            assertEquals(actualFontSize,expectedFontSize);
        }
    }

    @Then("Text color option field should be shown in Lifecycle Rod Map Settings {string}")
    public void textColorOptionFieldShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean textColorPicker = getDriver().findElement(By.xpath("//app-colorpicker")).isDisplayed();
        assertTrue(textColorPicker);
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

    //tag45
    @Then("Height field should be shown in Lifecycle Rod Map Settings {string}")
    public void heightFieldShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean heightField = getDriver().findElement(By.xpath("//span[text()='Height']/parent::label//following-sibling::app-inputtwowaybind//input")).isDisplayed();
        assertTrue(heightField);
    }

    @Then("Proper text should shown on the mouse hovering height help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringHeightHelpIcon(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement helpIcon = getDriver().findElement(By.xpath("//span[text()='Height']//following-sibling::app-helpicon/*/*"));
        mouseHover(helpIcon);
        String tooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();
        System.out.println(tooltipText);
        assertEquals(tooltipText,"Height of Roadmap items. Range: 0-100 px");
    }

    @Then("Lifecycle road map bar height should {string}")
    public void lifecycleRoadMapBarHeightShould(String expectedHeight) {
        sleep();
        JavascriptExecutor js = (JavascriptExecutor) getDriver();

        List<WebElement> bars = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-series') and not(contains(@class,'navigator'))and @opacity='1']//*[name()='path']"));

        for (WebElement bar : bars) {

            if (!bar.isDisplayed()) continue;

            Number heightValue = (Number) js.executeScript(
                    "return arguments[0].getBBox().height;", bar
            );

            assert heightValue != null;
            double height = heightValue.doubleValue();

            System.out.println("Bar height: " + height);
            assertEquals(height, expectedHeight);
        }
    }

    @Then("Space between items field should be shown in Lifecycle Rod Map Settings {string}")
    public void spaceBetweenItemsFieldShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean spacebetweenItems = getDriver().findElement(By.xpath("//span[text()='Space between items']/parent::label//following-sibling::app-inputtwowaybind//input")).isDisplayed();
        assertTrue(spacebetweenItems);

    }

    @Then("Proper text should shown on the mouse hovering Space between items help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringSpaceBetweenItemsHelpIcon(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement helpIcon = getDriver().findElement(By.xpath("//span[text()='Space between items']//following-sibling::app-helpicon/*/*"));
        mouseHover(helpIcon);
        String tooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();
        System.out.println(tooltipText);
        assertEquals(tooltipText,("Space between each Roadmap item. Range: 0-100 px"));
    }

    @Then("Click through-capability toggle button should be shown in Lifecycle Rod Map Settings {string}")
    public void clickThroughCapabilityToggleButtonShouldBeShownInLifecycleRodMapSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartClickThroughCapability = getDriver().findElement(By.xpath("//span[text()='Click through-capability']/parent::label//following-sibling::div/app-switch/div/input[@id='chartClickThroughCapability']")).isDisplayed();
        System.out.println(chartClickThroughCapability);
        assertTrue(chartClickThroughCapability, "TestCase Fail");//validating toggle button visible

    }

    @Then("Proper text should shown on the mouse hovering Click through-capability help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringClickThroughCapabilityHelpIcon(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement helpIcon = getDriver().findElement(By.xpath("//span[text()='Click through-capability']//following-sibling::app-helpicon/*/*"));
        mouseHover(helpIcon);
        String tooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();
        System.out.println(tooltipText);
        assertEquals(tooltipText, "If enabled, properties window is opened when clicked on a Roadmap item", "TestCase Fail");//validating

    }

    @Then("Lifecycle road map bar should be clickable and shown property window after click {string}")
    public void lifecycleRoadMapBarShouldBeClickableAndShownPropertyWindowAfterClick(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement elementBar = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-data-labels')]//*[text()])[1]"));
        elementBar.click();
        String propertyWindow = getDriver().findElement(By.xpath("//div[contains(@class,'property-window ')]")).getAttribute("class");
        System.out.println(propertyWindow);
        assert propertyWindow != null;
        assertTrue(propertyWindow.contains("window-open"), "TestCase Fail");//validating

    }

    @Then("Lifecycle road map bar should not be clickable and not shown property window after click")
    public void lifecycleRoadMapBarShouldNotBeClickableAndNotShownPropertyWindowAfterClick() {
        waitForAppReady();
        waitForCommonLoader();
        WebElement elementBar = getDriver().findElement(By.xpath("(//*[@data-test='chart-label'])[1]"));
        elementBar.click();
        boolean isOpen = !getDriver().findElements(By.cssSelector("app-property-window")).isEmpty();
        assertFalse(isOpen);
    }

    @Then("TimeLine toggle button should be shown {string}")
    public void timelineToggleButtonShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Timeline']")).isDisplayed(), "TestCase Fail");//validating the timeline option shown
   }

    @Then("TimeLine toggle button should be able to enable and disable {string}")
    public void timelineToggleButtonShouldBeAbleToEnableAndDisable(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement chartTimeline = getDriver().findElement(By.id("chartTimeline"));
        chartTimeline.click();
        softAssert.assertFalse(chartTimeline.isSelected(), "chartTimeline is not disabled");
        chartTimeline.click();
        softAssert.assertTrue(chartTimeline.isSelected(), "TestCase Fail"); //chartTimeline toggle state validate
        softAssert.assertAll();
    }

    @Then("Timeline should be shown in lifecycle road map chart {string}")
    public void timelineShouldBeShownInLifecycleRoadMapChart(String testCase) {
        sleep();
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
        waitForCommonLoader();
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

        assertEquals(actualStartDate, "Sunday, July 2",
                "Start date is incorrect");

        assertEquals(actualEndDate, "Thursday, July 6",
                "End date is incorrect");
   }

    @Then("Date format option should be shown in lifecycle road map time line chart settings {string}")
    public void dateFormatOptionShouldBeShownInLifecycleRoadMapTimeLineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).isDisplayed(), "TestCase Fail");//validating the display date format field
   }

    @Then("Date format field should be selectable in timeline chart settings {string}")
    public void dateFormatFieldShouldBeSelectableInTimelineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).click();//display dropdown open
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).isDisplayed(), "TestCase Fail");//validating the display date format dropdown open
        getDriver().findElement(By.xpath("//span[text()='dd-MM-yy']")).click();
        String displayDateFormat = getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).getText();
        assertTrue(displayDateFormat.contains("dd-MM-yy"), "TestCase Fail");//validating the display date format field
   }

    @Then("Timeline of lifecycle road map chart should shown based on display date format {string} {string}")
    public void timelineOfLifecycleRoadMapChartShouldShownBasedOnDisplayDateFormat(String expectedDateFormat, String testCase) {
        sleep();
        System.out.println(testCase);
        String dateShown = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-axis-labels highcharts-xaxis')][1]/*[text()])[1]")).getText();
        System.out.println("dateShown: " + dateShown);
        assertTrue(GenericValidator.isDate(dateShown, expectedDateFormat, true), "TestCase Fail");//date format validate in chart timeline
   }

    @Then("position option should be shown in lifecycle road map time line chart settings {string}")
    public void positionOptionShouldBeShownInLifecycleRoadMapTimeLineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).isDisplayed(), "TestCase Fail");//validating the timeline position
   }

    @Then("position dropdown should shown bottom and top in list {string}")
    public void positionDropdownShouldShownBottomAndTopInList(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).click();//drop down of position open
        List<String> actualPositions = new ArrayList<>();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement position : dropdownList) {
            actualPositions.add(position.getText());
        }
        getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).click();//drop down of position close
        List<String> expectedPositions = new ArrayList<>();
        expectedPositions.add("Top");
        expectedPositions.add("Bottom");
        assertEquals(expectedPositions, actualPositions, "TestCase Fail");//validating the  position drop down
   }

    @Then("Validate the position should be selectable from dropdown {string}")
    public void validateThePositionShouldBeSelectableFromDropdown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement positionDropdown = getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select"));
        positionDropdown.click();
        getDriver().findElement(By.xpath("//span[text()='Bottom']")).click();
        softAssert.assertTrue(getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).getText().equals("Bottom"), "Position field not selectable");
        positionDropdown.click();
        getDriver().findElement(By.xpath("//span[text()='Top']")).click();
        softAssert.assertEquals(getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).getText(), "Top", "TestCase Fail"); //position field validate
        softAssert.assertAll();
   }

    @Then("Separators option should be shown in lifecycle road map time line chart settings {string}")
    public void separatorsOptionShouldBeShownInLifecycleRoadMapTimeLineChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//label[text()='Separators']/following-sibling::div[1]/app-switch/div/input")).isDisplayed(), "TestCase Fail");//validating separators toggle button shown
   }

    @Then("Separators toggle button should be able to enable and disable {string}")
    public void separatorsToggleButtonShouldBeAbleToEnableAndDisable(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement separators = getDriver().findElement(By.id("chartTimeline"));
        separators.click();
        softAssert.assertFalse(separators.isSelected(), "separators is not disabled");
        separators.click();
        softAssert.assertTrue(separators.isSelected(), "TestCase Fail"); //Separators toggle state validate
        softAssert.assertAll();
   }

    @Then("Separators should be shown in lifecycle road map chart {string}")
    public void separatorsShouldBeShownInLifecycleRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        assertFalse(getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*[@stroke-width='1']")).isEmpty(), "TestCase Fail"); //chartTimeline separators shown
 }

    @Then("Separators should not be shown in lifecycle road map chart {string}")
    public void separatorsShouldNotBeShownInLifecycleRoadMapChart(String testCase) {
        sleep();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("(//*[starts-with(@class,'highcharts-grid highcharts')])[1]/*[@stroke-width='1']")).size(), 0, "TestCase Fail"); //chartTimeline separators not shown
   }

    @Then("Width field should be shown in Lifecycle Rod Map timeline Settings {string}")
    public void widthFieldShouldBeShownInLifecycleRodMapTimelineSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//span[text()='Width']/parent::label//following-sibling::app-inputtwowaybind//input")).isDisplayed(), "TestCase Fail");
   }

    @Then("Proper text should shown on the mouse hovering Width help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringWidthHelpIcon(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement helpIcon = getDriver().findElement(By.xpath("//span[text()='Width']//following-sibling::app-helpicon/*/*"));
        mouseHover(helpIcon);
        String tooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();
        System.out.println(tooltipText);
        assertEquals(tooltipText, "Range: 0-1 px", "TestCase Fail");
   }

    @Then("Validate the value of the width editable {string}")
    public void validateTheValueOfTheWidthEditable(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement widthField = getDriver().findElement(By.xpath("//span[text()='Width']/parent::label//following-sibling::app-inputtwowaybind//input"));
        widthField.clear();
        widthField.sendKeys("2");
        assertEquals(widthField.getAttribute("value"), "2", "TestCase Fail");//validate width size
   }

    @Then("Width of the separators size should be as per the settings {string} {string}")
    public void widthOfTheSeparatorsSizeShouldBeAsPerTheSettings(String width, String testCase) {
        sleep();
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
        sleep();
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

    @Then("Proper text should shown on the mouse hovering Milestones help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringMilestonesHelpIcon(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement helpIcon = getDriver().findElement(By.xpath("//span[text()='Milestones']//following-sibling::app-helpicon/*/*"));//help icon
        mouseHover(helpIcon);
        String tooltipText = getDriver().findElement(By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")).getText();//tooltip message
        System.out.println("TooltipText : " + tooltipText);
        assertEquals(tooltipText, "Add important milestones to your Roadmap", "TestCase Fail");
   }

    @Then("Add option should be shown in milestones  {string}")
    public void addOptionShouldBeShownInMilestones(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//button/span[text()='ADD']")).isDisplayed(), "TestCase Fail");//validate milestone option visibility
   }

    @Then("Add button should be in enabled state {string}")
    public void addButtonShouldBeInEnabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        String addButton = getDriver().findElement(By.xpath("//span[text()='ADD']/parent::button")).getAttribute("class");
        assertFalse(addButton.contains("disabled"), "TestCase Fail");//validate milestone add button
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
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//span[text()='test']")).isDisplayed(), "TestCase Fail");//validate milestone
   }

    @Then("Validate user should be able to remove milestone {string}")
    public void validateUserShouldBeAbleToRemoveMilestone(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//app-button-clear[@class='ms-auto']//button[1]")).click();//remove icon
        assertTrue(getDriver().findElement(By.xpath("//div[text()='Not configured yet!']")).isDisplayed(), "TestCase Fail");//validate milestone details fields
   }

    @Then("Milestone should be removed from the chart")
    public void milestoneShouldBeRemovedFromTheChart() {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(getDriver().findElements(By.xpath("//span[text()='test']")).isEmpty(), "TestCase Fail");//validate milestone
   }

    @Then("Milestones color option should be shown in milestone settings {string}")
    public void milestonesColorOptionShouldBeShownInMilestoneSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean colorField = getDriver().findElement(By.tagName("app-colorpicker")).isDisplayed();
        System.out.println("Title of color field shown - " + colorField);
        assertTrue(getDriver().findElement(By.tagName("app-colorpicker")).isDisplayed(), "TestCase Fail");//color field
   }

    @Then("Refresh chart preview button should be shown in chart settings {string}")
    public void refreshChartPreviewButtonShouldBeShownInChartSettings(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean refreshChartPreview = getDriver().findElement(By.xpath("//span[text()='Refresh Chart Preview']")).isDisplayed();
        System.out.println("Refresh Chart Preview button shown - " + refreshChartPreview);
        assertTrue(getDriver().findElement(By.xpath("//span[text()='Refresh Chart Preview']")).isDisplayed(), "TestCase Fail");//Refresh Chart Preview button
   }

    @Then("Previous button should be appeared")
    public void previousButtonShouldBeAppeared() {
        sleep();
        assertTrue(getDriver().findElement(By.xpath("//span[text()='Prev']/parent::button")).isDisplayed(), "TestCase Fail");//previous button
   }

    @Then("Previous page should be navigated when click previous button {string}")
    public void previousPageShouldBeNavigatedWhenClickPreviousButton(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//h3[text()=' Designer Configuration ']")).isDisplayed(), "TestCase Fail");//previous button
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
        sleep();
        System.out.println(testCase);
        List<String> expectedTaggedValue = new ArrayList<>();
        List<String> actualTaggedValue = new ArrayList<>();
        expectedTaggedValue.add("Plan");
        expectedTaggedValue.add("Go Live");
        expectedTaggedValue.add("Active");
        expectedTaggedValue.add("Sunset");
        expectedTaggedValue.add("End of Life");
        List<WebElement> taggedValues = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-data-label')]/*"));
        for (WebElement taggedValue : taggedValues) {
            actualTaggedValue.add(taggedValue.getText());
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

    @Then("Legend should be hidden from the chart in maximize widget window {string}")
    public void legendShouldBeHiddenFromTheChartInMaximizeWidgetWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        int legend = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[text()] ")).size();
        System.out.println(legend);
        assertEquals(legend, 0, "TestCase Fail");//legend validate
   }

    @Then("Legend should be shown in the chart in maximize widget window {string}")
    public void legendShouldBeShownInTheChartInMaximizeWidgetWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        int legend = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[text()] ")).size();
        System.out.println(legend);
        assertEquals(legend, 5, "TestCase Fail");//legend validate
   }

    @Then("Chart Settings page should be shown {string}")
    public void chartSettingsPageShouldBeShown(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//h3[text()='Chart Settings']")).isDisplayed(), "TestCase Fail");//chart settings page shown validate
   }

    @Then("Legend should not shown in chart preview {string}")
    public void legendShouldNotShownInChartPreview(String testCase) {
        sleep();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("//ngb-modal-window//*[@class='highcharts-legend-box']")).size(), 0, "TestCase Fail");//chart preview page shown validate
   }

    @Then("Changes are revoked in rendering chart {string}")
    public void changesAreRevokedInRenderingChart(String testCase) {
        sleep();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]")).size(), 5, "TestCase Fail");//chart page shown validate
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

    @Then("Validate downloaded files should be shown in local {string}")
    public void validateDownloadedFilesShouldBeShownInLocal(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean pngFormat = FileUtil.isFileDownloaded("chart.png", 60);
        System.out.println("PNG Format: " + pngFormat);
        boolean jpegFormat = FileUtil.isFileDownloaded("chart.jpeg", 60);
        System.out.println("JPEG Format: " + jpegFormat);
        boolean pdfFormat = FileUtil.isFileDownloaded("chart.pdf", 60);
        System.out.println("PDF Format: " + pdfFormat);
        boolean svgFormat = FileUtil.isFileDownloaded("chart.svg", 60);
        System.out.println("SVG Format: " + svgFormat);
        boolean fileDownloaded = pngFormat && jpegFormat && pdfFormat && svgFormat;
        assertTrue(fileDownloaded, "TestCase Fail");//burger icon shown validate
 }

    @Then("Burger icon should not be displayed in the chart window {string}")
    public void burgerIconShouldNotBeDisplayedInTheChartWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        assertEquals(getDriver().findElements(By.xpath("//*[@class='highcharts-exporting-group']")).size(), 0, "TestCase Fail");//burger icon shown validate
   }

    @Then("General settings date format assigned elements only should be displayed in the chart {string}")
    public void generalSettingsDateFormatAssignedElementsOnlyShouldBeDisplayedInTheChart(String testCase) {
        sleep();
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

    @Then("Stereotype field shown selected stereotype in Lifecycle Road Map designer configuration {string} {string}")
    public void stereotypeFieldShownSelectedStereotypeInLifecycleRoadMapDesignerConfigurationStereotype(String stereotype, String testCase) {
        sleep();
        System.out.println(testCase);
        String stereotypeValue = getDriver().findElement(By.xpath("//span[text()=' <#stereotype#> * ']/parent::div/following-sibling::div//input")).getAttribute("value");//get value from stereotype field
        assert stereotypeValue != null;
        assertTrue(stereotypeValue.equalsIgnoreCase(stereotype), "TestCase Fail");//validating text value
   }

    @Then("Long tagged value should be shown properly in chart {string}")
    public void longTaggedValueShouldBeShownProperlyInChart(String testCase) {
        sleep();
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

    @Then("Legend toggle button should be in off state {string}")
    public void legendToggleButtonShouldBeInOffState(String testCase) {
        sleep();
        System.out.println(testCase);
        assertFalse(getDriver().findElement(By.id("chartLegend")).isSelected(), "TestCase Fail");//validating text value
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

    @Then("Retained reset popup window should be displayed in the window {string}")
    public void retainedResetPopupWindowShouldBeDisplayedInTheWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//app-confirmdialog")).isDisplayed(), "TestCase Fail");//popup window shown
   }

    @Then("Description for retain and reset shown in the popup window {string}")
    public void descriptionForRetainAndResetShownInThePopupWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        String resetDescription = "Use Reset if the new selection has a different kind of data. The current configuration will be lost and data in dropdowns will be refreshed.";
        String retainDescription = "Use Retain if the data is the same. The configuration will stay the same but the data in dropdowns will not be refreshed.";
        assertTrue(getDriver().findElement(By.xpath("(//app-confirmdialog//p)[1]")).getText().contains(resetDescription), "TestCase Fail");//popup window reset text
        assertTrue(getDriver().findElement(By.xpath("(//app-confirmdialog//p)[1]")).getText().contains(retainDescription), "TestCase Fail");//popup window retain text
   }

    @Then("Retain and reset button should be in enabled state {string}")
    public void retainAndResetButtonShouldBeInEnabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        String retainButton = getDriver().findElement(By.xpath("//span[text()='Retain']/parent::button")).getAttribute("class");
        String resetButton = getDriver().findElement(By.xpath("//span[text()='Reset']/parent::button")).getAttribute("class");
        assert retainButton != null;
        assertFalse(retainButton.contains("disable"), "TestCase Fail");//retain button validate for enable state
        assert resetButton != null;
        assertFalse(resetButton.contains("disable"), "TestCase Fail");//reset button validate for enable state
   }

    @Then("Close button should be shown in retain and reset popup window {string}")
    public void closeButtonShouldBeShownInRetainAndResetPopupWindow(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.xpath("//h4[text()='Designer Configuration']//following-sibling::button")).isDisplayed(), "TestCase Fail");//popup window close button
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

    @Then("Source selection should be add new selected item and designer configuration should be retain the first selected values {string}")
    public void sourceSelectionShouldBeAddNewSelectedItemAndDesignerConfigurationShouldBeRetainTheFirstSelectedValues(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualElements = new ArrayList<>();
        List<String> expectedElements = new ArrayList<>();
        expectedElements.add("BusinessActor2");
        expectedElements.add("BusinessRole1");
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
        String stereotypeShown = getDriver().findElement(By.xpath("//div[@class='designer-type-stereotype-filters']/div/app-select")).getText();
        String propertyType = getDriver().findElement(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[1]")).getText();
        String propertyName = getDriver().findElement(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[2]")).getText();
        String propertyCondition = getDriver().findElement(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[3]")).getText();
        String filterValueOfProperty = getDriver().findElement(By.xpath("(//div[contains(@class,'filter-value')]/div//span)[2]")).getText();
        System.out.println("StereoType : " + stereotypeShown);
        System.out.println("Property Type : " + propertyType);
        System.out.println("Property Name : " + propertyName);
        System.out.println("Property Condition : " + propertyCondition);
        System.out.println("FilterValue Of Property : " + filterValueOfProperty);
        boolean designerConfigurationValues = stereotypeShown.equals("BusinessActor") && propertyType.equals("Basic Properties") && propertyName.equals("Name") && propertyCondition.equals("IN") && filterValueOfProperty.equals("test");
        assertEquals(actualElements, expectedElements, "TestCase Fail");
        assertTrue(designerConfigurationValues, "TestCase Fail");
 }

    @Then("Source selection should be add new selected item and designer configuration should be cleared {string}")
    public void sourceSelectionShouldBeAddNewSelectedItemAndDesignerConfigurationShouldBeCleared(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualElements = new ArrayList<>();
        List<String> expectedElements = new ArrayList<>();
        expectedElements.add("BusinessActor2");
        expectedElements.add("BusinessRole1");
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
        String stereotypeShown = getDriver().findElement(By.xpath("//div[@class='designer-type-stereotype-filters']/div/app-select")).getText();
        int propertyType = getDriver().findElements(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[1]")).size();
        int propertyName = getDriver().findElements(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[2]")).size();
        int propertyCondition = getDriver().findElements(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[3]")).size();
        int filterValueOfProperty = getDriver().findElements(By.xpath("(//div[contains(@class,'filter-value')]/div//span)[2]")).size();
        System.out.println("StereoType : " + stereotypeShown);
        System.out.println("Property Type : " + propertyType);
        System.out.println("Property Name : " + propertyName);
        System.out.println("Property Condition : " + propertyCondition);
        System.out.println("FilterValue Of Property : " + filterValueOfProperty);
        boolean designerConfigurationValues = stereotypeShown.equals("BusinessActor") && propertyType == 0 && propertyName == 0 && propertyCondition == 0 && filterValueOfProperty == 0;
        assertEquals(actualElements, expectedElements, "TestCase Fail");
        assertFalse(designerConfigurationValues, "TestCase Fail");
 }

    @Then("Filter by property condition drop down should be displayed default value {string}")
    public void filterByPropertyConditionDropDownShouldBeDisplayedDefaultValue(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement condition = getDriver().findElement(By.xpath("//label[text()='Condition (on how this works)']/following-sibling::div/app-select/ng-select/div/div"));
        System.out.println("Default value of condition is - " + condition.getText());
        assertEquals(condition.getText(), "IN", "TestCase Fail");
   }

    @Then("Filter by property condition drop down should be open {string}")
    public void filterByPropertyConditionDropDownShouldBeOpen(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.tagName("ng-dropdown-panel")).isDisplayed(), "TestCase Fail");
   }

    @Then("Filter by property condition drop down should be shown all conditions {string}")
    public void filterByPropertyConditionDropDownShouldBeShownAllConditions(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualElements = new ArrayList<>();
        List<String> expectedConditions = new ArrayList<>();
        expectedConditions.add("IN");
        expectedConditions.add("NOT IN");
        List<WebElement> conditionShown = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement condition : conditionShown) {
            actualElements.add(condition.getText());
        }
        System.out.println("Actual list : -> " + actualElements);
        System.out.println("Expected list : -> " + expectedConditions);
        assertEquals(actualElements, expectedConditions, "Conditions not listed\nTestcase Fail");
        System.out.println("Conditions not listed\nTestCase Pass");
    }

    @Then("Selected condition should be shown in condition field {string}")
    public void selectedConditionShouldBeShownInConditionField(String testCase) {
        sleep();
        System.out.println(testCase);
        String propertyCondition = getDriver().findElement(By.xpath("(//div[contains(@class,'filterby')]//span[contains(@class,'value-label')])[3]")).getText();
        System.out.println("Property Condition : " + propertyCondition);
        assertEquals(propertyCondition, "NOT IN", "TestCase Fail");
    }

    @Then("Filter value field should be accepts input values {string}")
    public void filterValueFieldShouldBeAcceptsInputValues(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//input[@placeholder='Enter values']")).sendKeys("test", Keys.ENTER);//filter value
        List<WebElement> filterValuesEntered = getDriver().findElements(By.xpath("//span[contains(@class,'tag-item rounded')]/child::span[1]"));
        for (WebElement filterValue : filterValuesEntered) {
            String filterValueShown = filterValue.getText();
            System.out.println("FilterValue Of Property : " + filterValueShown);
            assertEquals(filterValueShown, "test", "TestCase Fail");
        }
    }

    @Then("Filter value field should be accepts multiple input values {string}")
    public void filterValueFieldShouldBeAcceptsMultipleInputValues(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//input[@placeholder='Enter values']")).sendKeys("test" + Keys.ENTER);//filter value
        getDriver().findElement(By.xpath("//input[@placeholder='Enter values']")).sendKeys("auto" + Keys.ENTER);//filter value
        List<String> actualText = new ArrayList<>();
        List<String> expectedText = new ArrayList<>();
        expectedText.add("test");
        expectedText.add("auto");
        List<WebElement> filterValuesEntered = getDriver().findElements(By.xpath("//span[contains(@class,'tag-item rounded')]/child::span[1]"));
        for (WebElement filterValue : filterValuesEntered) {
            String filterValueShown = filterValue.getText();
            System.out.println("FilterValue Of Property : " + filterValueShown);
            actualText.add(filterValueShown);
        }
        System.out.println("Actual Filter Value Of Property : " + actualText);
        System.out.println("Expected FilterValue Of Property : " + expectedText);
        assertEquals(actualText, expectedText, "Filter field not accept multiple inputs\nTestcase Fail");
        System.out.println("Filter field accept multiple inputs\nTestcase Pass");
    }

    @Then("Legend toggle default enabled state {string}")
    public void legendToggleDefaultEnabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartLegend = getDriver().findElement(By.id("chartLegend")).isSelected();
        assertTrue(chartLegend, "TestCase Fail");
    }

    @Then("Information on Hover toggle default enabled state {string}")
    public void informationOnHoverToggleDefaultEnabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartLegend = getDriver().findElement(By.id("chartInfoOnHover")).isSelected();
        assertTrue(chartLegend, "TestCase Fail");
    }

    @Then("Legend Ellipsis toggle default enabled state {string}")
    public void legendEllipsisToggleDefaultEnabledState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartLegend = getDriver().findElement(By.id("chartLegendEllipsis")).isSelected();
        assertTrue(chartLegend, "TestCase Fail");
    }

    @Then("Legend position dropdown field shown default position {string}")
    public void legendPositionDropdownFieldShownDefaultPosition(String testCase) {
        sleep();
        System.out.println(testCase);
        String legendPosition = getDriver().findElement(By.xpath("//label[text()='Legend Position']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default position: " + legendPosition);
        assertEquals(legendPosition, "Right", "TestCase Fail");
    }

    @Then("Legend position dropdown should be open {string}")
    public void legendPositionDropdownShouldBeOpen(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.tagName("ng-dropdown-panel")).isDisplayed(), "TestCase Fail");
    }

    @Then("Legend position dropdown should shown all positions option {string}")
    public void legendPositionDropdownShouldShownAllPositionsOption(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualPositionOptions = new ArrayList<>();
        List<String> expectedPositionOptions = new ArrayList<>();
        expectedPositionOptions.add("Bottom");
        expectedPositionOptions.add("Right");
        List<WebElement> conditionShown = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement condition : conditionShown) {
            actualPositionOptions.add(condition.getText());
        }
        System.out.println("Actual list : -> " + actualPositionOptions);
        System.out.println("Expected list : -> " + expectedPositionOptions);
        assertEquals(actualPositionOptions, expectedPositionOptions, "TestCase Fail");
    }

    @Then("Selected legend position should be shown in legend position dropdown field {string}")
    public void selectedLegendPositionShouldBeShownInLegendPositionDropdownField(String testCase) {
        sleep();
        System.out.println(testCase);
        String legendPosition = getDriver().findElement(By.xpath("//label[text()='Legend Position']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default position: " + legendPosition);
        assertEquals(legendPosition, "Bottom", "TestCase Fail");
    }

    @Then("Font Family field should shown default font family {string}")
    public void fontFamilyFieldShouldShownDefaultFontFamily(String testCase) {
        sleep();
        System.out.println(testCase);
        String fontFamily = getDriver().findElement(By.xpath("//label[text()='Font Family']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default fontFamily: " + fontFamily);
        assertEquals(fontFamily, "Helvetica", "TestCase Fail");
    }

    @Then("Font Size field should shown default font size {string}")
    public void fontSizeFieldShouldShownDefaultFontSize(String testCase) {
        sleep();
        System.out.println(testCase);
        String fontSize = getDriver().findElement(By.xpath("//label[text()='Font Size']/following-sibling::app-inputtwowaybind//input")).getAttribute("value");
        System.out.println("Default fontSize: " + fontSize);
        assertEquals(fontSize, "12", "TestCase Fail");
 }

    @Then("Height input field shown default value of height of roadmap items {string}")
    public void heightInputFieldShownDefaultValueOfHeightOfRoadmapItems(String testCase) {
        sleep();
        System.out.println(testCase);
        String roadMapItemHeight = getDriver().findElement(By.xpath("//span[text()='Height']/parent::label/following-sibling::app-inputtwowaybind//input")).getAttribute("value");
        System.out.println("Default roadMapItemHeight: " + roadMapItemHeight);
        assertEquals(roadMapItemHeight, "20", "TestCase Fail");
    }

    @Then("Space between items input field shown default value of Space between the roadmap items {string}")
    public void spaceBetweenItemsInputFieldShownDefaultValueOfSpaceBetweenTheRoadmapItems(String testCase) {
        sleep();
        System.out.println(testCase);
        String spaceBetweenItems = getDriver().findElement(By.xpath("//span[text()='Space between items']/parent::label/following-sibling::app-inputtwowaybind//input")).getAttribute("value");
        System.out.println("Default spaceBetweenItems: " + spaceBetweenItems);
        assertEquals(spaceBetweenItems, "10", "TestCase Fail");
    }

    @Then("Click through-capability toggle button should be in yes state {string}")
    public void clickThroughCapabilityToggleButtonShouldBeInYesState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartClickThroughCapability = getDriver().findElement(By.id("chartClickThroughCapability")).isSelected();
        System.out.println("Default chartClickThroughCapability in yes state: " + chartClickThroughCapability);
        assertTrue(chartClickThroughCapability, "TestCase Fail");
    }

    @Then("Timeline toggle button should be in yes state {string}")
    public void timelineToggleButtonShouldBeInYesState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartTimeline = getDriver().findElement(By.id("chartTimeline")).isSelected();
        System.out.println("Default chartTimeline in yes state: " + chartTimeline);
        assertTrue(chartTimeline, "TestCase Fail");
    }

    @Then("Separators toggle button should be in yes state {string}")
    public void separatorsToggleButtonShouldBeInYesState(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean chartSeparators = getDriver().findElement(By.id("chartSeparators")).isSelected();
        System.out.println("Default chartSeparators in yes state: " + chartSeparators);
        assertTrue(chartSeparators, "TestCase Fail");
    }

    @Then("Width input field shown default value of width of separators {string}")
    public void widthInputFieldShownDefaultValueOfWidthOfSeparators(String testCase) {
        sleep();
        System.out.println(testCase);
        String widthOfSeparators = getDriver().findElement(By.xpath("//span[text()='Width']/parent::label/following-sibling::app-inputtwowaybind//input")).getAttribute("value");
        System.out.println("Default widthOfSeparators: " + widthOfSeparators);
        assertEquals(widthOfSeparators, "1", "TestCase Fail");
    }

    @Then("Default color of {string} in color picker field")
    public void DefaultColorOfInColorPickerField(String fieldName) {
        sleep();
        System.out.println("Default color of "+fieldName);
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

    @Then("Display date format drop down field should be shown default value {string}")
    public void displayDateFormatDropDownFieldShouldBeShownDefaultValue(String testCase) {
        sleep();
        System.out.println(testCase);
        String displayDateFormat = getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default displayDateFormat: " + displayDateFormat);
        assertEquals(displayDateFormat, "dd-MMM-yy", "TestCase Fail");
    }

    @Then("Display date format drop down should be open {string}")
    public void displayDateFormatDropDownShouldBeOpen(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.tagName("ng-dropdown-panel")).isDisplayed(), "TestCase Fail");
    }

    @Then("Display date format drop down should be shown all date formats {string}")
    public void displayDateFormatDropDownShouldBeShownAllDateFormats(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualDateFormats = new ArrayList<>();
        List<String> expectedDateFormate = new ArrayList<>();
        expectedDateFormate.add("dd-MM-yy");
        expectedDateFormate.add("dd-MM-yyyy");
        expectedDateFormate.add("dd-MMM-yy");
        expectedDateFormate.add("yyyy-MM-dd");
        expectedDateFormate.add("dd/MM/yy");
        expectedDateFormate.add("dd/MM/yyyy");
        expectedDateFormate.add("M/d/yyyy");
        expectedDateFormate.add("M/d/yy");
        expectedDateFormate.add("MM/dd/yy");
        expectedDateFormate.add("MM/dd/yyyy");
        expectedDateFormate.add("yy/MM/dd");
        List<WebElement> conditionShown = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement condition : conditionShown) {
            actualDateFormats.add(condition.getText());
        }
        System.out.println("Actual list : -> " + actualDateFormats);
        System.out.println("Expected list : -> " + expectedDateFormate);
        assertEquals(actualDateFormats, expectedDateFormate, "TestCase Fail");
 }

    @Then("Display date format drop down field should shown selected \\(date format choosed {string}) {string}")
    public void displayDateFormatDropDownFieldShouldShownSelectedDateFormatChoosed(String expectedDateFormat, String testCase) {
        sleep();
        System.out.println(testCase);
        String dateFormat = getDriver().findElement(By.xpath("//label[text()='Display Date Format']/following-sibling::app-select/ng-select")).getText();
        System.out.println("dateFormat shown : " + dateFormat);
        assertEquals(dateFormat, expectedDateFormat, "TestCase Fail");
 }

    @Then("Display date Position field should be shown default value {string}")
    public void displayDatePositionFieldShouldBeShownDefaultValue(String testCase) {
        sleep();
        System.out.println(testCase);
        String displayDatePosition = getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default displayDateFormat: " + displayDatePosition);
        assertEquals(displayDatePosition, "Top", "TestCase Fail");
 }

    @Then("Display date position drop down should be open {string}")
    public void displayDatePositionDropDownShouldBeOpen(String testCase) {
        sleep();
        System.out.println(testCase);
        assertTrue(getDriver().findElement(By.tagName("ng-dropdown-panel")).isDisplayed(), "TestCase Fail");
 }

    @Then("Display date position drop down should be shown all date positions {string}")
    public void displayDatePositionDropDownShouldBeShownAllDatePositions(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> actualPositions = new ArrayList<>();
        List<String> expectedPositions = new ArrayList<>();
        expectedPositions.add("Top");
        expectedPositions.add("Bottom");
        List<WebElement> positionShown = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement condition : positionShown) {
            actualPositions.add(condition.getText());
        }
        System.out.println("Actual list : -> " + actualPositions);
        System.out.println("Expected list : -> " + expectedPositions);
        assertEquals(actualPositions, expectedPositions, "TestCase Fail");
 }

    @Then("Position drop down field should shown chose one \\(date position chose {string}) {string}")
    public void positionDropDownFieldShouldShownChoseOneDatePositionChose(String expectedPosition, String testCase) {
        sleep();
        System.out.println(testCase);
        String displayDatePosition = getDriver().findElement(By.xpath("//label[text()='Position']/following-sibling::app-select/ng-select")).getText();
        System.out.println("Default displayDateFormat: " + displayDatePosition);
        assertEquals(displayDatePosition, expectedPosition, "TestCase Fail");
   }
}