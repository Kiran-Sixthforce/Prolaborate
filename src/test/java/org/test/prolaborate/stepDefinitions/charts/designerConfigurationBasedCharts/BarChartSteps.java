package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class BarChartSteps extends BaseSteps {


    private List<String> getBarChartXAxis() {

        By labels = By.xpath(
                "//*[contains(@class,'highcharts-label highcharts-data-label')]"
        );

        return getDriver().findElements(labels).stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .sorted()
                .toList();
    }

    private List<String> getBarChartYAxis() {

        By labels = By.xpath(
                "//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*"
        );

        return getDriver().findElements(labels).stream()
                .map(WebElement::getText)
                .map(String::trim)
                .sorted()
                .toList();
    }

    @Then("bar chart should display following values:")
    public void barChartShouldDisplayFollowingValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedYAxis = expected.stream()
                .map(row -> row.get("YAxis"))
                .sorted()
                .toList();

        List<String> expectedXAxis = expected.stream()
                .map(row -> row.get("XAxis"))
                .sorted()
                .toList();

        List<String> actualYAxis = getBarChartYAxis();
        List<String> actualXAxis = getBarChartXAxis();

        assertEquals(actualYAxis, expectedYAxis,
                "Y axis values mismatch");

        assertEquals(actualXAxis, expectedXAxis,
                "X axis values mismatch");
    }

    @Then("bar chart should display following Y axis values:")
    public void barChartShouldDisplayFollowingYAxisValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedYAxis = expected.stream()
                .map(row -> row.get("YAxis"))
                .sorted()
                .toList();

        List<String> actualYAxis = getBarChartYAxis();

        assertEquals(actualYAxis, expectedYAxis,
                "Y axis values mismatch");

    }

    //tag15
    @Then("Y-Axis field validation message should be shown when click next without specify {string}")
    public void yAxisFieldValidationMessageShouldBeShownWhenClickNextWithoutSpecifyRow(String testCase) {
        sleep();
        System.out.println(testCase);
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
        assertEquals(actualMessage, expectedMessage, "validation message not shown properly\nTestcase Fail");
    }

}
