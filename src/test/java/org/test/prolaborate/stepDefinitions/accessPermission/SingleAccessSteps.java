package org.test.prolaborate.stepDefinitions.accessPermission;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.List;

import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class SingleAccessSteps extends BaseSteps {

    public static List<String> artifacts = null;


    @And("Note the artifacts under the sections")
    public void noteTheArtifactsUnderTheSections() {
        waitForCommonLoader();
        List<WebElement> browser = getDriver().findElements(By.xpath("//div//td//span//span//span"));
        artifacts = new ArrayList<>();
        for (WebElement webElement : browser) {
            artifacts.add(webElement.getText());
        }
        System.out.println(artifacts);
    }

    @Then("Read check box should be selected and Disable by default")
    public void readCheckBoxShouldBeSelectedAndDisableByDefault() {
       waitForCommonLoader();
        accessPermissionPage().openPermissionSelectorDropdown();
        WebElement read = getDriver().findElement(By.id("item-0"));
        System.out.println("Read isselected - " + read.isSelected());
        System.out.println("Read isDisabled - " + read.isEnabled());
        assertTrue(read.isSelected() && !read.isEnabled());
    }
}
