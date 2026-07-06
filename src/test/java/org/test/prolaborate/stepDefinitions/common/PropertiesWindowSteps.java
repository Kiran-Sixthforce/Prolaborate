package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import static prolaborate.core.driver.DriverManager.getDriver;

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
}
