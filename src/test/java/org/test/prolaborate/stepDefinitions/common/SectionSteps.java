package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import java.util.ArrayList;
import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class SectionSteps extends BaseSteps {

    public static List<String> artifacts = null;

    @And("Note the packages under the sections")
    public void noteThePackagesUnderTheSections() {
        sleep();
        getDriver().findElement(By.xpath("(//*[@aria-label='Enterprise Architecture Model']//button)[2]")).click();//extend the packages under the sections
        sleep();
        List<WebElement> packages = getDriver().findElements(By.xpath("//app-drag-drop-section//p-treenode//span[contains(@class,'p-tree-node-label')]"));//Saravanan changed the xpath
        artifacts = new ArrayList<>();
        for (WebElement webElement : packages) {
            artifacts.add(webElement.getText());
        }
        System.out.println(artifacts);
    }
}
