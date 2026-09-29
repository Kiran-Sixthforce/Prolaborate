package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.test.prolaborate.base.BaseSteps;

import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitUntilVisible;

public class ModelingLanguageSteps extends BaseSteps {

    public static boolean isPaletteConfigured = false;
    public static String color;

    @And("User hide {string} Form Designer group")
    public void userHideFormDesignerGroup(String groupName) {
        sleep();
        List<WebElement> attriName = getDriver().findElements(By.xpath("//input[@placeholder='Group Name']"));
        for (WebElement attributesGroupName : attriName) {
            String value = attributesGroupName.getAttribute("value");
            if (value.equals(groupName)) {
                attributesGroupName.findElement(By.xpath("./following::td[3]")).click();
                return;
            }
        }
    }

    @And("User hides specific property {string} in form designer")
    public void userHidesSpecificPropertyInFormDesigner(String propertyName) {
        waitUntilVisible(
                By.xpath("//input[contains(@data-test,'mdgprofile-prop-visibility-toggle') " +
                        "and @data-test-id='" + propertyName + "']/ancestor::app-switch-with-text")).click();
    }

    @And("User unhides specific property {string} in form designer")
    public void userUnhidesSpecificPropertyInFormDesigner(String propertyName) {
        waitUntilVisible(
                By.xpath("//input[contains(@data-test,'mdgprofile-prop-visibility-toggle') " +
                        "and @data-test-id='" + propertyName + "']/ancestor::app-switch-with-text")).click();
    }

    @And("User gives write access to specific property {string} in form designer")
    public void userGivesWriteAccessToSpecificPropertyInFormDesigner(String propertyName) {
        waitUntilVisible(
                By.xpath("//input[contains(@data-test,'mdgprofile-prop-readwrite-toggle') " +
                        "and @data-test-id='" + propertyName + "']/ancestor::app-switch-with-text")).click();
    }

    @And("User removes write access from specific property {string} in form designer")
    public void userRemovesWriteAccessFromSpecificPropertyInFormDesigner(String propertyName) {
        waitUntilVisible(
                By.xpath("//input[contains(@data-test,'mdgprofile-prop-readwrite-toggle') " +
                        "and @data-test-id='" + propertyName + "']/ancestor::app-switch-with-text")).click();
    }

    @And("User remove {string} from Form designer")
    public void userRemoveFromFormDesigner(String propertyName) {
        sleep();
        WebElement elementRemove = getDriver().findElement(By.xpath("//div[text()[normalize-space()='" + propertyName + "']]/..//following-sibling::td[4]"));
        ((JavascriptExecutor) getDriver()).executeScript("arguments[0].scrollIntoView(true);", elementRemove);
        elementRemove.click();
    }

    @And("Note the property value color {string}")
    public void noteThePropertyValueColor(String property) {
        String[] text = property.split("=");
        String propertyName = text[0].trim();
        System.out.println("Property name: " + propertyName);
        String propertyValue = text[1].trim();
        System.out.println("Property value: " + propertyValue);
        sleep();
        List<WebElement> valuesList = getDriver().findElements(By.xpath("//td//a[.='" + propertyName + "']//following::td[4]//span/span[text()]"));
        for (int i = 0; i < valuesList.size(); i++) {
            String trim = valuesList.get(i).getText().trim();
            if (trim.equals(propertyValue)) {
                int j = i + 1;
                WebElement elementColor = getDriver().findElement(By.xpath("(//td//a[.='" + propertyName + "']//following::td[4]//span[starts-with(@class,'mdg-color')])[" + j + "]"));
                color = Color.fromString(elementColor.getCssValue("background-color")).asHex();
                System.out.println("Noted color is " + color);
            }
        }
    }

    @And("Note the tagged value color {string}")
    public void noteTheTaggedValueColor(String tagged) {
        String[] text = tagged.split("=");
        String taggedValueName = text[0].trim();
        System.out.println("Tagged Value name: " + taggedValueName);
        String taggedValue_Value = text[1].trim();
        System.out.println("Tagged Value - Value: " + taggedValue_Value);
        sleep();
        List<WebElement> valuesList = getDriver().findElements(By.xpath("//span[text()=' Tagged Values']//following::span[text()='" + taggedValueName + "']//following::td[1]//span/span[2]"));
        for (int i = 0; i < valuesList.size(); i++) {
            String trim = valuesList.get(i).getText().trim();
            if (trim.equals(taggedValue_Value)) {
                int j = i + 1;
                WebElement elementColor = getDriver().findElement(By.xpath("(//span[text()=' Tagged Values']//following::span[text()='adHoc']//following::td[1]//span/span[1])[" + j + "]"));
                color = Color.fromString(elementColor.getCssValue("background-color")).asHex();
                System.out.println("Noted color is " + color);
            }
        }
    }

    @And("User create custom color palette")
    public void userCreateCustomColorPalette() {
        sleep();
        getDriver().findElement(By.xpath("//button//span[text()='Color Palette Configuration']")).click(); //Color Palette Configuration Button in Modeling Languages Page
        sleep();
        getDriver().findElement(By.id("chooseCustomColors")).click(); // custom colors radio button
        sleep();
        getDriver().findElement(By.xpath("//input[@aria-label=' Color Palette Name']")).sendKeys("Test"); //Enter a Palette Name input field
        sleep();
        getDriver().findElement(By.xpath("//ngb-modal-window//button//span[text()='Save as Pallette']")).click();// save palette button
        sleep();
        getDriver().findElement(By.xpath("//div[contains(@class,'color-template-name') and normalize-space(text())='Test']/following::input[1]")).click();// Template select
        sleep();
        getDriver().findElement(By.xpath("//ngb-modal-window//button//span[text()='Save']")).click();// save button
        isPaletteConfigured = true;
    }
}
