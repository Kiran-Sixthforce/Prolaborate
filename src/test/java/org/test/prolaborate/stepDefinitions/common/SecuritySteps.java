package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class SecuritySteps extends BaseSteps {

    @And("^User click (ConfigureMFA|RemoveMFA) in Security Page$")
    public void userClickMFAInSecurityPage(String option) {

        waitForAppReady();
        waitForCommonLoader();

        By locator;
        if (option.equalsIgnoreCase("ConfigureMFA")) {
            locator = By.xpath("//label[contains(.,'Configure MFA')]");
        } else if (option.equalsIgnoreCase("RemoveMFA")) {
            locator = By.xpath("//label[contains(.,'Remove MFA Configuration')]");
        } else {
            throw new IllegalArgumentException("Invalid MFA option: " + option);
        }

        WebElement mfaButton = getDriver().findElement(locator);

        if ("none".equals(mfaButton.getCssValue("pointer-events"))) {
            throw new RuntimeException(option + " is disabled");
        }

        ((JavascriptExecutor) getDriver())
                .executeScript("arguments[0].scrollIntoView({block:'center'});", mfaButton);

        mfaButton.click();

    }
}
