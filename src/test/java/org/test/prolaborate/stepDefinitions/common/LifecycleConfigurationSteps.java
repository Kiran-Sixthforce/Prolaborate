package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.Color;
import org.test.prolaborate.base.BaseSteps;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class LifecycleConfigurationSteps extends BaseSteps {

    public static Map<String, String> expectedLifeCycleConfigPropertiesMap;

    @And("Note the tagged values color in edit lifeCycle configuration")
    public void noteTheTaggedValuesColorInEditLifeCycleConfiguration() {
        sleep();
        expectedLifeCycleConfigPropertiesMap = new LinkedHashMap<>();
        List<WebElement> lifeCycleNames = getDriver().findElements(By.xpath("//app-reactiveforminput[@controlname='lifecycleName']/input"));
        List<WebElement> lifeCycleColors = getDriver().findElements(By.xpath("//input[@class='color-pick']"));

        // Safety check (important)
        if (lifeCycleNames.size() != lifeCycleColors.size()) {
            throw new RuntimeException("Mismatch between lifecycle names and colors");
        }
        for (int i = 0; i < lifeCycleNames.size(); i++) {
            String name = lifeCycleNames.get(i).getAttribute("value").trim();
            String color = Color.fromString(
                    lifeCycleColors.get(i).getCssValue("background-color")
            ).asHex();

            expectedLifeCycleConfigPropertiesMap.put(name, color);
        }
        System.out.println("Lifecycle Map: " + expectedLifeCycleConfigPropertiesMap);

    }
}
