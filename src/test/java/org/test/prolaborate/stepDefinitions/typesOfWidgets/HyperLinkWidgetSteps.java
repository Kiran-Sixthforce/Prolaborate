package org.test.prolaborate.stepDefinitions.typesOfWidgets;

import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Arrays;
import java.util.List;

import static org.testng.Assert.assertEquals;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class HyperLinkWidgetSteps {


    @Then("Package {string} in repository browser should shown the {string}")
    public void packageInRepositoryBrowserShouldShowThe(String packageName, String expectedItems) {
        waitForCommonLoader();
        List<String> expected = Arrays.stream(expectedItems.split(","))
                .map(String::trim)
                .toList();

        List<String> actual = getDriver()
                .findElements(By.xpath(
                        "//li[@aria-label='"+packageName+"']/ul//span[@class='p-tree-node-label']"))
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();

        assertEquals(actual, expected, "Items displayed under the package do not match");
    }




}
