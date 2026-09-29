package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.*;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class ColumnChartSteps extends BaseSteps  {

    private List<String> getBarChartXAxis() {

        By labels = By.xpath(
                "//*[contains(@class,'highcharts-axis-labels highcharts-xaxis')]/*"
        );

        return getDriver().findElements(labels).stream()
                .map(WebElement::getText)
                .map(String::trim)
                .sorted()
                .toList();
    }

    private List<String> getBarChartYAxis() {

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

    @Then("column chart should display following values:")
    public void columnChartShouldDisplayFollowingValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedXAxis = expected.stream()
                .map(row -> row.get("XAxis"))
                .sorted()
                .toList();

        List<String> expectedYAxis = expected.stream()
                .map(row -> row.get("YAxis"))
                .sorted()
                .toList();

        List<String> actualXAxis = getBarChartXAxis();
        List<String> actualYAxis = getBarChartYAxis();

        assertEquals(actualXAxis, expectedXAxis,
                "X axis values mismatch");

        assertEquals(actualYAxis, expectedYAxis,
                "Y axis values mismatch");

    }

    @Then("column chart should display following X axis values:")
    public void columnChartShouldDisplayFollowingYAxisValues(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> expected = table.asMaps();

        List<String> expectedXAxis = expected.stream()
                .map(row -> row.get("XAxis"))
                .sorted()
                .toList();

        List<String> actualXAxis = getBarChartXAxis();

        assertEquals(actualXAxis, expectedXAxis,
                "X axis values mismatch");

    }

    @Then("Detailed report should display data for {string}")
    public void detailedReportShouldDisplayDataFor(String expectedElementName) {
        waitForAppReady();
        waitForCommonLoader();
        //For check

        System.out.println("Current URL: " + getDriver().getCurrentUrl());
        System.out.println("Page Title: " + getDriver().getTitle());

        System.out.println("app-mdg-table count: " +
                getDriver().findElements(
                        By.xpath("//app-mdg-table-view")).size());

        System.out.println("table count: " +
                getDriver().findElements(
                        By.xpath("//app-mdg-table-view//table")).size());

        WebElement table = waitUntilVisible(
                By.xpath("//app-mdg-table-view//table"));

        assertTrue(table.isDisplayed(),
                "Detailed report table is not displayed");

        WebElement firstCell = waitUntilVisible(
                By.xpath("//app-mdg-table-view//table//tbody/tr[1]/td[1]"));

        String actualElementName = firstCell.getText().trim();

        System.out.println("Expected Element : " + expectedElementName);
        System.out.println("Actual Element   : " + actualElementName);

        assertEquals(actualElementName,
                expectedElementName,
                "Incorrect report data displayed");
    }
}
