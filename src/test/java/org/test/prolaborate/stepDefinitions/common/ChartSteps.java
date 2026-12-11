package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.helpers.charts.ChartConfigurationHelper;
import prolaborate.utils.WaitUtils;

import java.util.Map;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.leftClick;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.*;

public class ChartSteps extends BaseSteps {

    public static String ChartType;

    @And("User choose {string} chart type")
    public void userSelectChartType(String chart) {
        ChartType = chart;
        createDashboardPage().chooseChartType(chart);
    }

    @And("User configures Level {int} filter with:")
    public void userConfiguresLevelFilterWith(int level, @NonNull DataTable table) {
        sleep();
        Map<String, String> inputMap = table.asMap(String.class, String.class);

        ChartConfigurationHelper helper = new ChartConfigurationHelper();

        switch (level) {
            case 1 -> helper.configureLevel1(inputMap, level);
            case 2, 3, 4, 5, 6, 7 -> helper.configureLevel2(inputMap, level);
            default -> throw new IllegalArgumentException("Invalid level: " + level);
        }

    }

    @And("User config single level {string} chart")
    public void userConfigSingleLevelChart(String Chart_Type, DataTable table) {

        ChartType = Chart_Type;
        Map<String, String> inputMap = table.asMap(String.class, String.class);

        ChartConfigurationHelper helper = new ChartConfigurationHelper();

        helper.configureSingleLevelChart(inputMap, ChartType, 0);

    }

    @And("^(Enter|Update) the query level \"([^\"]*)\"")
    public void enterTheQueryLevel(String action, String level, String query) {
        waitForAppReady();

        boolean isCreateConnectorProperty =
                getDriver().getTitle().contains("Create Connector Property");

        By textArea = By.xpath("//div[contains(@class,'query-form')]" +
                "[.//p[normalize-space()='Query | Level " + level + "']]" +
                (isCreateConnectorProperty ? "//textarea[1]" : "//textarea[@placeholder='Enter Query here']")
        );

        WebElement element = waitUntilVisible(textArea);
        if ("Update".equals(action)) {
            element.clear();
        }
        element.sendKeys(query);
    }

    @And("^(Enter|Update) the Report widget (Query|Subreport)")
    public void enterTheReportWidgetQuery(String action, String placeholder, String query) {
        waitForAppReady();

        String textAreaPlaceholder = switch (placeholder) {
            case "Query" -> "Enter Query here";
            case "Subreport" -> "Enter Result Query here";
            default -> throw new IllegalArgumentException("Invalid placeholder: " + placeholder);
        };

        By textArea = By.xpath(
                "//p[normalize-space()='Query']/ancestor::div[contains(@class,'border border-CE mb-3')]//textarea[@placeholder='"
                        + textAreaPlaceholder + "']");
        WebElement element = waitUntilVisible(textArea);
        if ("Update".equals(action)) {
            element.clear();
        }
        element.sendKeys(query);
    }

    @And("enter the link condition for level {string}")
    public void enterTheLinkConditionForLevel(String level, String query) {
        waitForAppReady();
        waitUntilVisible(By.xpath("//p[normalize-space()='Query | Level " + level + "']/ancestor::div[contains(@class,'border border-CE mb-3')]//textarea[@aria-label='Enter a Condition to link previous level - (Optional)']")).sendKeys(query);
    }

    @And("Click level {string} element {string}")
    public void clickLevelElement(String level, String elementName) {
        waitUntilVisible(By.xpath("//*[@data-test-level='" + level + "' and @data-test='chart-label' and @data-test-name='" + elementName + "']")).click();
    }

    @And("User click inner Dashboard of dashboard")
    public void userClickInnerDashboardOfDashboard() {
        waitForAppReady();
        waitForCommonLoader();

        waitUntilVisible(By.xpath("//app-navigate-dashboard-widget//div[contains(@class,'widget-preview border')]")).click();
    }
}
