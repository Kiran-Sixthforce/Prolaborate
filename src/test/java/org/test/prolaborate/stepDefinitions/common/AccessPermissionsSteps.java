package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.support.locators.RelativeLocator;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;
import static prolaborate.utils.WaitUtils.waitUntilVisible;

public class AccessPermissionsSteps extends BaseSteps {

    @And("User open permission selector dropdown in Access Permissions page")
    public void userOpenPermissionSelectorDropdownInAccessPermissionsPage() {
        accessPermissionPage().openPermissionSelectorDropdown();
    }

    @And("^Select (User|User Group) in Access Permissions page \"([^\"]*)\"$")
    public void selectUserInAccessPermissionsPage(String action, String elementText) {
        accessPermissionPage().openUserOrGroupSelectorDropdown();
        waitUntilVisible(By.xpath("//div[@role='option']//span[text()='" + elementText + "']"));
        By userSection = By.xpath("//div[ contains(@class,'ng-optgroup') and normalize-space()='" + action + "']");
        getDriver().findElement(RelativeLocator.with(By.xpath("//div[@role='option']//span[text()='" + elementText + "']")).below(userSection)).click();
    }

    @And("User removes {string} from artifact access permissions")
    public void userRemovesFromArtifactAccessPermissions(String userName) {
        waitForCommonLoader();

        By deleteButton = By.xpath(
                "//app-access-permissions//tr[.//p[text()='" + userName + "']]//button[contains(@class,'danger')]"
        );

        getDriver().findElement(deleteButton).click();
    }
}
