package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.testng.Assert;

import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class PropertiesWindowSteps extends BaseSteps {

    @And("Update the element name {string} in Properties window")
    public void updateTheElementNameInPropertiesWindow(String updatedName) {
        WebElement nameInputField = getDriver().findElement(By.xpath("//app-basic-properties//label[normalize-space(text())='Name']/following-sibling::div//input"));
        nameInputField.clear();
        nameInputField.sendKeys(updatedName);
    }

    @And("Update the element tagged value demo {string} in Properties window")
    public void updateTheElementTaggedValueDemoInPropertiesWindow(String selectingValue) {
        WebElement nameInputField = getDriver().findElement(By.xpath("//app-basic-properties//label[normalize-space(text())='demo']/following-sibling::div//input"));
        nameInputField.click();
        getDriver().findElement(By.xpath("//ng-dropdown-panel//span[text()='" + selectingValue + "']")).click();
    }

    @Then("In element overview page attribute value of {string} should be {string}")
    public void inElementOverviewPageAttributeValueOfShouldBe(String attribute, String expected) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> rows = getDriver().findElements(By.cssSelector(".element-prop-table tbody tr"));

        for (WebElement row : rows) {

            String name = row
                    .findElement(By.cssSelector("td:first-child label"))
                    .getText()
                    .trim();

            if (name.equalsIgnoreCase(attribute)) {

                String actualValue = row.findElement(By.cssSelector("td:nth-child(2)")).getText().trim();
                Assert.assertEquals(actualValue,expected);
            }
        }
    }
}
