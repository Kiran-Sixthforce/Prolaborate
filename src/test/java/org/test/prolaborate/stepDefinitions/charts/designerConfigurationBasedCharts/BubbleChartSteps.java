package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class BubbleChartSteps extends BaseSteps {

    private final By bubbles =
            By.xpath("//div[starts-with(@class,'highcharts-data-labels')]//i");

    private List<String> getBubbleLabels() {

        waitForChartFullyLoaded();

        List<String> labels = new ArrayList<>();

        List<WebElement> bubbleElements =
                getDriver().findElements(bubbles);

        for (WebElement bubble : bubbleElements) {

            labels.add(
                    bubble.getText()
                            .trim()
            );
        }

        Collections.sort(labels);

        return labels;
    }

    private List<String> getBubbleTooltipLabels() {

        waitForChartFullyLoaded();

        List<String> labels = new ArrayList<>();

        List<WebElement> bubbleElements =
                getDriver().findElements(bubbles);

        for (WebElement bubble : bubbleElements) {

            mouseHover(bubble);

            WebElement label = waitUntilVisible(
                    By.xpath(
                            "//*[contains(@class,'highcharts-tooltip')]//h4"
                    )
            );

            labels.add(
                    label.getText()
                            .replaceAll("[^\\x00-\\x7F]", "")
                            .trim()
            );
        }

        Collections.sort(labels);

        return labels;
    }

    private List<String> getBubbleTooltipValues(int rowIndex) {

        waitForChartFullyLoaded();

        List<String> values = new ArrayList<>();

        List<WebElement> bubbleElements =
                getDriver().findElements(bubbles);

        for (WebElement bubble : bubbleElements) {

            mouseHover(bubble);

            WebElement value = waitUntilVisible(
                    By.xpath(
                            "//div[contains(@class,'highcharts-tooltip')]//table/tbody/tr[" +
                                    rowIndex +
                                    "]/td"
                    )
            );

            values.add(value.getText().trim());
        }

        Collections.sort(values);

        return values;
    }

    private List<String> getBubbleXAxis() {
        return getBubbleTooltipValues(2);
    }

    private List<String> getBubbleYAxis() {
        return getBubbleTooltipValues(3);
    }

    private List<String> getBubbleCountValues() {
        return getBubbleTooltipValues(4);
    }

    @Then("bubble chart should display following values:")
    public void bubbleChartShouldDisplayFollowingValues(DataTable table) {

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedLabels = expected.stream()
                .map(row -> row.get("Label"))
                .sorted()
                .toList();

        List<String> expectedXAxis = expected.stream()
                .map(row -> row.get("XAxis"))
                .sorted()
                .toList();

        List<String> expectedYAxis = expected.stream()
                .map(row -> row.get("YAxis"))
                .sorted()
                .toList();

        List<String> actualLabels = getBubbleTooltipLabels();
        List<String> actualXAxis = getBubbleXAxis();
        List<String> actualYAxis = getBubbleYAxis();

        assertEquals(actualLabels, expectedLabels,
                "Bubble labels mismatch");

        assertEquals(actualXAxis, expectedXAxis,
                "Bubble X axis mismatch");

        assertEquals(actualYAxis, expectedYAxis,
                "Bubble Y axis mismatch");
    }

    @Then("bubble chart should display labels:")
    public void bubbleChartShouldDisplayLabels(DataTable table) {

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedLabels = expected.stream()
                .map(row -> row.get("Label"))
                .sorted()
                .toList();

        List<String> actualLabels = getBubbleLabels();

        assertEquals(actualLabels, expectedLabels,
                "Bubble labels mismatch");

    }

    @Then("X-Axis and Y-Axis field validation message should be shown when click next without specify")
    public void xAxisAndYAxisFieldValidationMessageShouldBeShownWhenClickNextWithoutSpecifyRow() {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expectedMessage = new ArrayList<>();
        expectedMessage.add("Please choose the required information or fill mandatory fields highlighted in red and then click");
        expectedMessage.add("Next");
        expectedMessage.add("to continue.");

        List<String> actualMessage = new ArrayList<>();
        List<WebElement> validationMessage = getDriver().findElements(By.xpath("//span[contains(@class,'text-danger text')]//*"));
        for (WebElement message : validationMessage) {
            actualMessage.add(message.getText());
        }
        System.out.println("actualMessage: " + actualMessage);
        System.out.println("expectedMessage: " + expectedMessage);
        assertEquals(actualMessage, expectedMessage, "Testcase Fail");
    }

    @Then("bubble chart should display following count values:")
    public void verifyBubbleCountValues(DataTable table) {

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedLabels = expected.stream()
                .map(row -> row.get("Count"))
                .sorted()
                .toList();

        List<String> actualLabels = getBubbleLabels();

        assertEquals(actualLabels, expectedLabels,
                "Bubble count values mismatch");
    }

    @Then("Proper message should be shown for the maximum limit reached {string}")
    public void properMessageShouldBeShownForTheMaximumLimitReachedRow(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        String msgShown = getDriver().findElement(By.xpath("//div[contains(@class,'chart-bubble')]")).getText().trim();
        String msg = "The result count exceeds maximum allowed limit - 800 , Please modify the configuration to reduce the result set to the allowed limit.";
        assertEquals(msgShown, msg, "Testcase Fail");


    }


}
