package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class FilterByPropertySteps extends BaseSteps  {

    @Then("Condition drop-down field should be shown IN default {string}")
    public void conditionDropDownFieldShouldBeShownINDefaultRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String conditionType = getDriver().findElement(By.xpath("//label[text()='Condition (on how this works)']/parent::div//div//span[2]")).getText();
        assertEquals(conditionType, "IN", "Testcase Fail");
        
        

    }

    @Then("Validate The condition field enabled only after chose filter property value {string}")
    public void validateTheConditionFieldEnabledOnlyAfterChoseFilterPropertyValueRow(String testCase) {
        sleep();
        System.out.println(testCase);

        WebElement ConditionField = getDriver().findElement(By.xpath("//label[text()='Condition (on how this works)']/following-sibling::div"));
        WebElement FilterValueField = getDriver().findElement(By.xpath("//label[text()='Filter Value(s)']/following-sibling::div"));

        String beforeConditionField = ConditionField.getAttribute("class");
        String beforeFilterValueField = FilterValueField.getAttribute("class");

        assert beforeConditionField != null;
        assert beforeFilterValueField != null;
        boolean beforeChoseProperty = beforeConditionField.contains("disable") && beforeFilterValueField.contains("disable");

        getDriver().findElement(By.xpath("//label/span[text()='Filter by Property']//following::span[@class='ng-arrow-wrapper'][2]")).click();//filter by property value drop-down
        getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='Name']")).click();//select from drop-down

        String afterConditionField = ConditionField.getAttribute("class");
        String afterFilterValueField = FilterValueField.getAttribute("class");

        assert afterConditionField != null;
        assert afterFilterValueField != null;
        boolean afterChoseProperty = afterConditionField.contains("disable") && afterFilterValueField.contains("disable");
        boolean conditionField = beforeChoseProperty && !afterChoseProperty;
        assertTrue(conditionField, "Testcase Fail");
        
        
    }

    @Then("Bar chart should be displayed based on Filter by property multiple IN condition {string}")
    public void barChartShouldBeDisplayedBasedOnFilterByPropertyMultipleINConditionRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedYAxisLabelNames = new ArrayList<>(Arrays.asList("Module1", "ProlTask2"));
        List<String> actualYAxisLabelNames = new ArrayList<>();
        List<WebElement> yAxisLabelNames = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*"));
        for (WebElement yAxisLabelName : yAxisLabelNames) {
            actualYAxisLabelNames.add(yAxisLabelName.getText());
        }
        System.out.println("ActualYAxisLabelNames: " + actualYAxisLabelNames);
        System.out.println("ExpectedYAxisLabelNames: " + expectedYAxisLabelNames);
        assertEquals(actualYAxisLabelNames, expectedYAxisLabelNames, "Testcase Fail");
        
        
    }

    @Then("Bar chart should be displayed based on Filter by property multiple NOT IN condition {string}")
    public void barChartShouldBeDisplayedBasedOnFilterByPropertyMultipleNOTINConditionRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedYAxisLabelNames = new ArrayList<>(Collections.singletonList("ProlTask1"));
        List<String> actualYAxisLabelNames = new ArrayList<>();
        List<WebElement> yAxisLabelNames = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*"));
        for (WebElement yAxisLabelName : yAxisLabelNames) {
            actualYAxisLabelNames.add(yAxisLabelName.getText());
        }
        System.out.println("ActualYAxisLabelNames: " + actualYAxisLabelNames);
        System.out.println("ExpectedYAxisLabelNames: " + expectedYAxisLabelNames);
        assertEquals(actualYAxisLabelNames, expectedYAxisLabelNames, "Testcase Fail");
        
        
    }

    @Then("Bar chart should be displayed based on Filter by property filter value with special character {string}")
    public void barChartShouldBeDisplayedBasedOnFilterByPropertyFilterValueWithSpecialCharacterRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedYAxisLabelNames = new ArrayList<>(Collections.singletonList("Applications - By Vendor"));
        List<String> actualYAxisLabelNames = new ArrayList<>();
        List<WebElement> yAxisLabelNames = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*"));
        for (WebElement yAxisLabelName : yAxisLabelNames) {
            actualYAxisLabelNames.add(yAxisLabelName.getText());
        }
        System.out.println("ActualYAxisLabelNames: " + actualYAxisLabelNames);
        System.out.println("ExpectedYAxisLabelNames: " + expectedYAxisLabelNames);
        assertEquals(actualYAxisLabelNames, expectedYAxisLabelNames, "Testcase Fail");
        
        
    }
}


