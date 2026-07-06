package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class AddNewChartWidgetSteps extends BaseSteps  {

    
    @Then("Create chart widget window should be appeared {string}")
    public void createChartWidgetWindowShouldBeAppearedRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean createChartWidget = getDriver().findElement(By.xpath("//h4[text()='Create Chart Widget']")).isDisplayed();
        assertTrue(createChartWidget,"-->TestCase Fail<--\nChart widget window not shown");
    }
    
    @Then("Validate add widget button should be disable state until select the widget {string}")
    public void validateAddWidgetButtonShouldBeDisableStateUntilSelectTheWidgetRow(String testCase) {
        sleep();
        System.out.println(testCase);
        By xpath = By.xpath("//span[text()='Add Widget']/parent::button");

        String beforeSelectWidget = getDriver().findElement(xpath).getAttribute("class");//add widget button
        System.out.println("Before Select Widget add widget button is enabled : " + beforeSelectWidget);
        assert beforeSelectWidget != null;
        assertTrue(beforeSelectWidget.contains("disabled"),"-->TestCase Fail<--\nAdd widget button is not disabled");

        getDriver().findElement(By.xpath("//h4[text()=' Charts ']")).click();//select widget

        String afterSelectWidget = getDriver().findElement(xpath).getAttribute("class");//add widget button
        System.out.println("After Select Widget add widget button is enabled : " + afterSelectWidget);
        assert afterSelectWidget != null;
        assertFalse(afterSelectWidget.contains("disabled"),"-->TestCase Fail<--\nAdd widget button is properly enabled");
    }

    //tag4
    @Then("Validate user should not able to select multiple charts in widget {string}")
    public void validateUserShouldNotAbleToSelectMultipleChartsInWidgetRow(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement roadMap = getDriver().findElement(By.xpath("//p[text()='Road Map']/parent::div"));//choose Road Map chart
        WebElement Bubble = getDriver().findElement(By.xpath("//p[text()='Bubble']/parent::div"));//choose Road Map chart

        roadMap.click();
        sleep();
        Bubble.click();

        String bubbleChart = Bubble.getAttribute("class");
        String roadMapChart = roadMap.getAttribute("class");

        boolean multipleCharts = bubbleChart.contains("selected") && !roadMapChart.contains("selected");
        assertTrue(multipleCharts,"-->TestCase Fail<--\nUser can select multiple charts");
    }

    //tag5
    @Then("Designer configuration window should be shown {string}")
    public void designerConfigurationWindowShouldBeShownRow(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean designerConfiguration = getDriver().findElement(By.xpath("//h3[contains(text(),'Designer Configuration')]")).isDisplayed();
        assertTrue(designerConfiguration,"-->TestCase Fail<--\nDesigner configuration window not displayed");
    }

    //tag6
    @Then("Validate skip to query button should be appeared after select chart type {string}")
    public void validateSkipToQueryButtonShouldBeAppearedAfterSelectChartTypeRow(String testCase) {
        sleep();
        System.out.println(testCase);

        int skipToQueryButton = getDriver().findElements(By.xpath("//span[text()='Skip to Query']/parent::button")).size();
        System.out.println("Before select chart type skip to query button is shown : " + skipToQueryButton);
        assertEquals(skipToQueryButton, 0, "-->TestCase Fail<--\nSkip to Query Button is not hidden properly");

        getDriver().findElement(By.xpath("//p[text()='Bubble']/parent::div")).click();//select chart type

        sleep();
        skipToQueryButton = getDriver().findElements(By.xpath("//span[text()='Skip to Query']/parent::button")).size();
        System.out.println("After select chart type skip to query button is shown : " + skipToQueryButton);

        assertEquals(skipToQueryButton, 1, "-->TestCase Fail<--\nSkip to Query Button is not appeared");
    }
}