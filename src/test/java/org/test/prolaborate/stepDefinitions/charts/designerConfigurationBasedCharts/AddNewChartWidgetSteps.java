package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.LinkedHashMap;
import java.util.Map;

import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class AddNewChartWidgetSteps extends BaseSteps {


    @Then("Create chart widget window should be appeared")
    public void createChartWidgetWindowShouldBeAppeared() {
        sleep();
        boolean createChartWidget = getDriver().findElement(By.xpath("//h4[text()='Create Chart Widget']")).isDisplayed();
        assertTrue(createChartWidget, "-->TestCase Fail<--\nChart widget window not shown");
    }

    @Then("Validate user should not able to select multiple charts in widget")
    public void validateUserShouldNotAbleToSelectMultipleChartsInWidget() {
        sleep();

        WebElement roadMap = getDriver().findElement(By.xpath("//p[text()='Road Map']/parent::div"));//choose Road Map chart
        WebElement Bubble = getDriver().findElement(By.xpath("//p[text()='Bubble']/parent::div"));//choose Road Map chart

        roadMap.click();
        sleep();
        Bubble.click();

        String bubbleChart = Bubble.getAttribute("class");
        String roadMapChart = roadMap.getAttribute("class");

        boolean multipleCharts = bubbleChart.contains("selected") && !roadMapChart.contains("selected");
        assertTrue(multipleCharts, "-->TestCase Fail<--\nUser can select multiple charts");
    }

    @Then("Designer configuration section should be shown")
    public void designerConfigurationSectionShouldBeShown() {
        waitForAppReady();
        sleep();
        Map<String, By> sections = new LinkedHashMap<>();
        sections.put("Source Selection", By.cssSelector("app-chart-add-edit-form div.selected-source"));
        sections.put("Designer Configuration", By.cssSelector("app-chart-add-edit-form div.designer-configuration"));

        sections.forEach((name, locator) -> waitUntilVisible(locator));
    }
}