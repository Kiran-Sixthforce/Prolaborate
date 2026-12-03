package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

public class ResourcesManagerSteps extends BaseSteps {

    @And("^User click (ReportsConfiguration|WidgetsLibrary|Pages|ReportsDownloadCenter) in Resources Manager sidebar$")
    public void userClickInResourcesManagerSidebar(String option) {
        WaitUtils.waitForCommonLoader();
        String formattedOption = option.replaceAll("([a-z])([A-Z])", "$1 $2");
        By locator = By.xpath("//app-resources-manager-side-bar//p[normalize-space(text())='" + formattedOption + "']");
        WaitUtils.waitForClickable(locator).click();
    }
}
