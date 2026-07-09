package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

public class AccessPermissionPage extends BasePage {

    private final WebDriverWait wait;

    public AccessPermissionPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    private WebElement getPermissionSelector() {
        By singleAccessRadio = By.id("Single");
        if (WaitUtils.waitUntilVisible(singleAccessRadio).isSelected()) {
            // Only ONE ng-select exists
            return wait.until(
                    ExpectedConditions.elementToBeClickable(
                            By.xpath("(//ng-select)[1]")
                    )
            );
        } else {
            // Second ng-select = Permission
            return wait.until(
                    ExpectedConditions.elementToBeClickable(
                            By.xpath("(//ng-select)[2]")
                    )
            );
        }
    }

    public void openUserOrGroupSelectorDropdown() {
        WaitUtils.waitForClickable(By.xpath("(//ng-select)[1]")).click();
    }

    public void openPermissionSelectorDropdown() {
        WebElement permissionSelector = getPermissionSelector();
        permissionSelector.click();
    }

}
