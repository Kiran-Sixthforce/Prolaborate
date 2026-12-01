package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static java.util.Collections.sort;
import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class PieChartSteps extends BaseSteps {

    @Then("Chart legends should be displayed based on chosen in Build Chart based on {string} {string}")
    public void chartLegendsShouldBeDisplayedBasedOnChosenInBuildChartBasedOnRow(String expectedValue, String testCase) {
        sleep();
        System.out.println(testCase);
        waitForAppReady();
        waitForCommonLoader();
        String[] expected = expectedValue.split(",");
        expected = Arrays.copyOf(expected, expected.length + 1);
        expected[expected.length - 1] = "All";
        List<String> expectedLegend = new ArrayList<>(Arrays.asList(expected));
        List<String> actualLegend = new ArrayList<>();
        List<WebElement> legends = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-legend-item')]/*[1]"));
        for (WebElement legend : legends) {
            actualLegend.add(legend.getText().trim());
        }
        sort(actualLegend);
        sort(expectedLegend);
        System.out.println("Actual Legend Names: " + actualLegend);
        System.out.println("Expected Legend Names: " + expectedLegend);
        assertEquals(actualLegend, expectedLegend, "Testcase Fail");
        
    }
}
