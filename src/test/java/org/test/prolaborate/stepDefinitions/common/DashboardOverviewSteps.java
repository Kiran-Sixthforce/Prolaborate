package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.util.List;

import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.*;
import static prolaborate.utils.WaitUtils.*;

public class DashboardOverviewSteps extends BaseSteps {

    private WebElement getWidgetAction(String widgetTitle, String action) {

        String title = "//div[contains(@class,'widget-header') and normalize-space()='"
                + widgetTitle + "']";

        mouseHover(waitUntilVisible(By.xpath(title)));
        String base = title + "//preceding-sibling::span";

        return switch (action.toLowerCase()) {

            case "refresh" -> getDriver().findElement(By.xpath(base + "//button[@aria-label='Refresh']"));

            case "share" -> getDriver().findElement(By.xpath(base + "//button[@aria-label='Share']"));

            case "discussions" -> getDriver().findElement(By.xpath(base + "//button[@aria-label='Discussions']"));

            case "chart settings" -> getDriver().findElement(By.xpath(base + "//a[contains(@class,'chart-settings')]"));

            case "maximize", "minimize" ->
                    getDriver().findElement(By.xpath(base + "//button[contains(@class,'minmax')]"));

            case "view" -> getDriver().findElement(By.xpath(base + "//app-button[2]/a"));

            default -> throw new IllegalArgumentException("Invalid widget action: " + action);
        };
    }

    @And("User click chart")
    public void userClickChart() {
        waitForCommonLoader();
        WebElement element = getDriver().findElement(By.xpath("(//*[starts-with(@class,'highcharts-data-labels')]/*)[1]"));
        mouseHover(element);
        leftClick(element);
    }

    @And("User click {string} on the {string} widget toolbar")
    public void userClicksActionOnWidget(String action, String widgetTitle) {
        waitForAppReady();
        waitForWidgetsLoaded();

        WebElement actionButton = getWidgetAction(widgetTitle, action);
        actionButton.click();
        waitForAppReady();
    }

    private String extractChartLabel(WebElement element) {

        String innerHtml = element.getAttribute("innerHTML");

        return innerHtml
                .replaceAll("</tspan>", " ")
                .replaceAll("<.*?>", "")
                .replaceAll("[\\u00A0\\u200B\\u200C\\u200D]", "")
                .trim();
    }

    private void clickBarOrColumnChartElement(String elementName) {

        List<WebElement> chartLabels = getDriver().findElements(
                By.xpath("//*[contains(@class,'highcharts-xaxis-labels')]/*"));

        List<WebElement> chartBars = getDriver().findElements(
                By.xpath("//*[contains(@class,'highcharts-data-label')]/*[string-length(normalize-space(.)) > 0]"));

        for (int i = 0; i < chartLabels.size(); i++) {

            String label = extractChartLabel(chartLabels.get(i));

            if (label.equalsIgnoreCase(elementName)) {

                mouseHover(chartBars.get(i));

               chartBars.get(i).click();
                return;
            }
        }

        throw new AssertionError(
                "Element '" + elementName + "' not found in Bar/Column chart");
    }

    private void clickBubbleChartElement(String elementName) {

        List<WebElement> chartElements = getDriver().findElements(
                By.xpath("//*[@data-test='chart-node']"));

        for (WebElement element : chartElements) {

            mouseHover(element);

            WebElement tooltip = WaitUtils.waitUntilVisible(
                    By.xpath("//*[contains(@class,'highcharts-tooltip')]//h4"));

            String tooltipText = tooltip.getText()
                    .replace("●", "")
                    .trim();
            System.out.println("Expected : " + elementName);
            System.out.println("Actual   : " + tooltipText);

            if (tooltipText.equalsIgnoreCase(elementName)) {

                // Use JavascriptExecutor to bypass the overlapping tooltip
                JavascriptExecutor js = (JavascriptExecutor) getDriver();

                try {
                    js.executeScript("arguments[0].click();", element);
                } catch (Exception e) {
                    // Fallback for strict SVG elements that don't respond to standard JS clicks
                    js.executeScript("arguments[0].dispatchEvent(new MouseEvent('click', {bubbles: true, cancelable: true, view: window}));", element);
                }

                return;
            }
        }

        throw new AssertionError(
                "Element '" + elementName + "' not found in Bubble chart");
    }

    private void clickLifecycleRoadMapElement(String elementName) {
        waitForChartFullyLoaded();
        List<WebElement> chartElements = getDriver().findElements(
                By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));

        List<WebElement> chartLabels = getDriver().findElements(
                By.xpath("//*[contains(@class,'highcharts-yaxis-labels')]/*"));

        for (int i = 0; i < chartLabels.size(); i++) {

            if (chartLabels.get(i).getText().trim()
                    .equalsIgnoreCase(elementName)) {

                chartElements.get(i).click();
                return;
            }
        }

        throw new AssertionError(
                "Element '" + elementName + "' not found in Lifecycle Road Map");
    }

    private void clickNestedPieChartElement(String elementName) {
        waitUntilVisible(By.xpath("//h3[contains(normalize-space(),'testdashboard') or contains(normalize-space(),'Detailed Reports')]"));

        List<WebElement> chartElements = getDriver().findElements(
                By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));

        for (WebElement element : chartElements) {

            if (element.getText().trim().equalsIgnoreCase(elementName)) {

                mouseHover(element);

                element.click();

                return;
            }
        }

        throw new AssertionError(
                "Element '" + elementName + "' not found in Nested Pie chart");
    }

    private void clickGenericChartElement(String elementName) {

        List<WebElement> chartElements = getDriver().findElements(
                By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));

        for (WebElement element : chartElements) {

            mouseHover(element);

            WebElement tooltip = waitUntilVisible(
                    By.xpath("//*[contains(@class,'highcharts-tooltip')]/*/*[1]"));

            String tooltipText = tooltip.getText().trim();

            if (tooltipText.equalsIgnoreCase(elementName)) {

                element.click();
                return;
            }
        }

        throw new AssertionError("Element '" + elementName + "' not found in chart");
    }

    @When("User clicks {string} in {string} chart")
    public void userClicksElementInChart(String elementName, String chartType) {

        waitForAppReady();
        waitForChartFullyLoaded();
        switch (chartType.trim().toLowerCase()) {

            case "bar":
            case "stacked bar":
            case "column":
            case "stacked column":
                clickBarOrColumnChartElement(elementName);
                break;

            case "bubble":
                clickBubbleChartElement(elementName);
                break;

            case "lifecycle road map":
                clickLifecycleRoadMapElement(elementName);
                break;

            case "nested pie":
                clickNestedPieChartElement(elementName);
                break;

            default:
                clickGenericChartElement(elementName);
                break;
        }
    }

    @And("User redirects to detailed reports page by click element {string} in nested pie chart")
    public void userRedirectsToDetailedReportsPageByClickElementInNestedPieChart(String elementName) {
        waitUntilVisible(By.xpath("//h3[contains(normalize-space(),'testdashboard') or contains(normalize-space(),'Detailed Reports')]"));
        waitForCommonLoader();
        waitForLoaderToDisappear(By.xpath("//*[contains(text(),'Loading Data') or contains(text(),'Generating Chart')]"));
        sleep();
        List<WebElement> elementsOnChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
        for (WebElement element : elementsOnChart) {
            if (element.getText().equals(elementName)) {
                mouseHover(element);
                element.click();
                break;
            }
        }
        sleep();
        getDriver().findElement(By.xpath("//app-highchart-page//button//span[normalize-space(text())='List View']")).click();
    }

    @And("User redirects to detailed reports page by click element {string} in {string} chart")
    public void userRedirectsToDetailedReportsPageByClickElementInPieChart(String elementName, String chart_Name) {
        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> chartParts;
        List<WebElement> bars;
        if (chart_Name.equalsIgnoreCase("Bar") || chart_Name.equalsIgnoreCase("Stacked Bar") || chart_Name.equalsIgnoreCase("Column") || chart_Name.equalsIgnoreCase("Stacked Column")) {
            chartParts = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-xaxis-labels')]/*"));
            bars = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-label highcharts-data-label highcharts-data-label')]/*[string-length(normalize-space(.)) > 0]"));
            for (int i = 0; i < chartParts.size(); i++) {
                String innerHtml = chartParts.get(i).getAttribute("innerHTML");
                assert innerHtml != null;
                String label = innerHtml
                        .replaceAll("</tspan>", " ")   // close of tspan → add space
                        .replaceAll("<.*?>", "")       // strip remaining tags
                        .replaceAll("[\\u00A0\\u200B\\u200C\\u200D]", "") // remove invisible Unicode chars
                        .trim();
                if (label.equals(elementName)) {
                    mouseHover(bars.get(i));
                    sleep();
                    bars.get(i).click();
                    break;
                }
                sleep(300);

            }
        }
        else if (chart_Name.equalsIgnoreCase("Bubble")) {
            chartParts = getDriver().findElements(By.xpath("//*[@data-test='chart-node']"));

            for (WebElement chartPart : chartParts) {
                mouseHover(chartPart);
                WebElement tooltip = WaitUtils.waitUntilVisible(By.xpath("//*[contains(@class,'highcharts-tooltip')]//h4"));
                String labelName = tooltip.getText().replace("●", "").trim().toLowerCase();
                if (labelName.equals(elementName)) {
                    chartPart.click();
                    break;
                }
            }

        }
        else if (chart_Name.equalsIgnoreCase("Lifecycle Road Map")) {
            List<WebElement> elementsOnChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
            chartParts = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-yaxis-labels')]/*"));
            for (int i = 0; i < chartParts.size(); i++) {
                if (chartParts.get(i).getText().equals(elementName)) {
                    elementsOnChart.get(i).click();
                    break;
                }
            }

        }
        else {
            List<WebElement> elementsOnChart = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
            for (WebElement element : elementsOnChart) {
                mouseHover(element);
                WebElement Name = getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-tooltip')]/*/*[1]"));
                if (Name.getText().equals(elementName)) {
                    element.click();
                    break;
                }
            }
            sleep();
        }

    }

    @And("User click burger icon in chart")
    public void userClickBurgerIconInChart() {
        sleep();
        mouseHover(getDriver().findElement(By.xpath("//*[@class='highcharts-button-box']")));
        leftClick(getDriver().findElement(By.xpath("//*[@class='highcharts-button-box']")));
    }

    @And("User click {string} from burger menu in chart window")
    public void userClickFromBurgerMenuInChartWindow(String option) {
        sleep();
        getDriver().findElement(By.xpath("//li[text()='" + option + "']")).click();
    }
}
