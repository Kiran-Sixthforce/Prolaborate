package org.test.prolaborate.stepDefinitions.charts.designerConfigurationBasedCharts;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.testng.Assert;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static java.util.Collections.sort;
import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.sleep;

public class RoadMapChartSteps extends BaseSteps  {


    @Then("Designer configuration page should be shown when choose road map chart type {string}")
    public void designerConfigurationPageShouldBeShownWhenChooseRoadMapChartTypeRow(String testCase) {
        sleep();
        System.out.println(testCase);
        int designerConfiguration = getDriver().findElements(By.xpath("(//div[contains(@class,'container-fluid')])[1]")).size();//designer configuration part
        if (designerConfiguration == 1) {
            boolean designerConfigurationSection = getDriver().findElement(By.xpath("(//div[contains(@class,'container-fluid')])[1]")).isDisplayed();
            Assert.assertTrue(designerConfigurationSection, "Testcase Fail");
            
           
        }
    }

    @Then("RoadMap chart should be displayed error message for invalid date format {string}")
    public void roadmapChartShouldBeDisplayedErrorMessageForInvalidDateFormatRow(String testCase) {
        sleep();
        System.out.println(testCase);
//        String errorMessage = "An error occurred retrieving information. This could be either from incorrect date format or invalid syntax in the query. Please update the query.";
        String errorMessage = "No results found. Please update your configuration.";
        boolean errorMessageShown = getDriver().findElement(By.xpath("//div[text()='" + errorMessage + "']")).isDisplayed();
        System.out.println("Error message is shown : " + errorMessageShown);
        Assert.assertTrue(errorMessageShown, "Testcase Fail");
        

    }

    @Then("RoadMap chart should be displayed based on Basic Properties chosen {string}")
    public void roadmapChartShouldBeDisplayedBasedOnBasicPropertiesChosenRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedGroupRoadName = new ArrayList<>(Arrays.asList("Module","ProlTask"));
        List<String> actualGroupRoadName = new ArrayList<>();
        List<WebElement> roadsGroup = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-treegrid-node-expanded')]"));
        for (WebElement roadGroup : roadsGroup) {
            actualGroupRoadName.add(roadGroup.getText());
        }
        System.out.println("Actual Road Group Names: " + actualGroupRoadName);
        System.out.println("Expected Road Group Names: " + expectedGroupRoadName);
        assertEquals(actualGroupRoadName,expectedGroupRoadName, "Testcase Fail");
        
       
    }

    @Then("RoadMap chart should be displayed based on Tagged value chosen {string}")
    public void roadmapChartShouldBeDisplayedBasedOnTaggedValueChosenRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedGroupRoadName = new ArrayList<String>(Arrays.asList("1","2"));
        List<String> actualGroupRoadName = new ArrayList<String>();
        List<WebElement> roadsGroup = getDriver().findElements(By.xpath("//*[contains(@class,'highcharts-treegrid-node-expanded')]"));
        for (WebElement roadGroup : roadsGroup) {
            actualGroupRoadName.add(roadGroup.getText());
        }
        sort(actualGroupRoadName);
        sort(expectedGroupRoadName);
        System.out.println("Actual Road Group Names: " + actualGroupRoadName);
        System.out.println("Expected Road Group Names: " + expectedGroupRoadName);
        Assert.assertEquals(actualGroupRoadName,expectedGroupRoadName, "Testcase Fail");
        

    }

    @Then("RoadMap chart date field validation message should be shown when click next without specify {string}")
    public void roadmapChartDateFieldValidationMessageShouldBeShownWhenClickNextWithoutSpecifyRow(String testCase) {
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

    @Then("RoadMap chart should be displayed error message for end date is prior to start date {string}")
    public void roadmapChartShouldBeDisplayedErrorMessageForEndDateIsPriorToStartDateRow(String testCase) {
        sleep();
        System.out.println(testCase);
        String errorMessage = "No results found. Please update your configuration.";
        boolean errorMessageShown = getDriver().findElement(By.xpath("//div[text()='" + errorMessage + "']")).isDisplayed();
        System.out.println("Error message is shown : " + errorMessageShown);
        Assert.assertTrue(errorMessageShown, "Testcase Fail");
        
       
    }

    @Then("RoadMap chart should be displayed based on with dependency query {string}")
    public void roadmapChartShouldBeDisplayedBasedOnWithDependencyQueryRow(String testCase) {
        sleep();
        System.out.println(testCase);
        List<String> expectedRoadName = new ArrayList<>(Arrays.asList("Activation System_1","Alert DB_1","Billing System_1","Cognos_1","CRM_1","Customer Management System_1","Data Relationship Management_1","Decision Log System_1","Genesys_1","Hyperion_1","Identity Management_1","Invoicing System_1","MIDAS - App_1","PPM_1","Product Catalog_1","Remedy_1","SAM","Self Service Portal_1","TMS"));
        List<String> actualRoadName = new ArrayList<>();
        List<WebElement> roads = getDriver().findElements(By.xpath("//*[starts-with(@class,'highcharts-data-labels')]/*"));
        for (int i = 0; i < roads.size(); i++) {
            WebElement road = roads.get(i);
            scroll(By.xpath("(//*[starts-with(@class,'highcharts-data-labels')]/*)[" + (i + 1) + "]"));
            mouseHover(road);
            WebElement roadName = getDriver().findElement(By.xpath("//*[contains(@class,'highcharts-tooltip')]/*/*[1]"));//road name shown in tooltip when hover in road
            actualRoadName.add(roadName.getText());
        }
        System.out.println("Actual Road Names: " + actualRoadName);
        System.out.println("Expected Road Names: " + expectedRoadName);
        assertEquals(actualRoadName,expectedRoadName, "Testcase Fail");
        
       
    }

}
