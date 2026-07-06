package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

public class ResourcesManagerSteps extends BaseSteps {

    @And("^User click (Reports Configuration|Widgets Library|Pages|Reports Download Center) in Resources Manager sidebar$")
    public void userClickInResourcesManagerSidebar(String option) {
        WaitUtils.waitForCommonLoader();
        By locator = By.xpath("//app-resources-manager-side-bar//p[normalize-space(text())='" + option + "']");
        WaitUtils.waitForClickable(locator).click();
    }
}
