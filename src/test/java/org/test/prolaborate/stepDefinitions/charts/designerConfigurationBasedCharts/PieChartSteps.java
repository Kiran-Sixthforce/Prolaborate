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
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class PieChartSteps extends BaseSteps {

    @Then("Pie chart should be displayed based on edited query of designer configuration \\(row {int}) {string}")
    public void pieChartShouldBeDisplayedBasedOnEditedQueryOfDesignerConfigurationRow(int row, String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedPieName = new ArrayList<>(List.of("Module1"));
        List<String> actualPieName = new ArrayList<>();
        List<WebElement> pies = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-series highcharts-series')]//*[@stroke-linejoin='round']"));
        for (WebElement pie : pies) {
            mouseHover(pie);
            WebElement pieName = getDriver().findElement(By.xpath("//*[starts-with(@class,'highcharts-label highcharts-tooltip')]/*/*[1]"));//pie name shown in tooltip when hover in pie
            actualPieName.add(pieName.getText());
        }
        System.out.println("Actual Pie Names: " + actualPieName);
        System.out.println("Expected Pie Names: " + expectedPieName);
        assertEquals(actualPieName, expectedPieName, "Testcase Fail");
        
    }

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

    @Then("Chart Build Chart Based On field validation message should be shown when click next without specify {string}")
    public void chartBuildChartBasedOnFieldValidationMessageShouldBeShownWhenClickNextWithoutSpecifyRow(String testCase) {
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
        assertEquals(actualMessage, expectedMessage, "Testcase Fail");
        

    }

}
