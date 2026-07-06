package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.ArrayList;
import java.util.List;

public class AccessPermissionPage extends BasePage {

    private final WebDriverWait wait;
    private static final By ACCESS_PERMISSION_REPOSITORY_BROWSER_FIRST = By.xpath("(//p-treenode//li)[1]");
    private static final By ACCESS_PERMISSION_USER_DROPDOWN = By.xpath("(//app-select)[1]");
    private static final By ACCESS_PERMISSION_DROPDOWN_ITEMS = By.xpath("//ng-dropdown-panel/div[contains(@class,'panel-items')]//div[contains(@class,'ng-option')]");
    private static final By ACCESS_PERMISSION_ASSIGNED_NAMES = By.xpath("//table//div[contains(@class,'access-permission-user-name')]/p[1]");

    public AccessPermissionPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    @FindBy(id = "Single")
    private WebElement singleAccessRadio;

    @FindBy(id = "Customized")
    private WebElement customizedAccessRadio;

    @FindBy(xpath = "(//ng-select)[1]")
    private WebElement userOrGroupSelector;


    private WebElement getPermissionSelector() {

        if (singleAccessRadio.isSelected()) {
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

    public void selectAccessType(String accessType) {
        if (accessType.equalsIgnoreCase("Single")) {
            if (!singleAccessRadio.isSelected()) {
                singleAccessRadio.click();
            }
        } else if (accessType.equalsIgnoreCase("Customized")) {
            if (!customizedAccessRadio.isSelected()) {
                customizedAccessRadio.click();
            }
        } else {
            throw new IllegalArgumentException("Invalid access type: " + accessType);
        }
    }

    public void openUserOrGroupSelectorDropdown() {
        userOrGroupSelector.click();
    }

    public void openPermissionSelectorDropdown() {
        WebElement permissionSelector = getPermissionSelector();
        permissionSelector.click();
    }

    public void selectRepositoryBrowserFirstNode() {
        driver.findElement(ACCESS_PERMISSION_REPOSITORY_BROWSER_FIRST).click();
    }

    public void openUserAndUserGroupDropdown() {
        driver.findElement(ACCESS_PERMISSION_USER_DROPDOWN).click();
    }

    public List<String> getUserGroupsFromDropdown() {
        List<String> groups = new ArrayList<>();
        List<WebElement> dropdownListItems = driver.findElements(ACCESS_PERMISSION_DROPDOWN_ITEMS);
        for (WebElement listItem : dropdownListItems) {
            if (listItem.getText().trim().equalsIgnoreCase("User Group")) {
                List<WebElement> userGroupsList = listItem.findElements(By.xpath("./following-sibling::div"));
                for (WebElement userGroup : userGroupsList) {
                    if ("group".equals(userGroup.getAttribute("role"))) {
                        break;
                    }
                    groups.add(userGroup.getText().trim());
                }
            }
        }
        return groups;
    }

    public List<String> getAssignedNamesInTable() {
        List<String> names = new ArrayList<>();
        for (WebElement listItem : driver.findElements(ACCESS_PERMISSION_ASSIGNED_NAMES)) {
            names.add(listItem.getText().trim());
        }
        return names;
    }
}
