package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class AddRepositoryPage extends BasePage {

    private static final By ADD_REPO_USER_GROUPS_DROPDOWN = By.xpath("//label[normalize-space(text())='Select User Groups']//following::ng-select");
    private static final By ADD_REPO_USER_GROUPS_ITEMS = By.xpath("//ng-dropdown-panel//div[contains(@class,'ng-dropdown-panel-items')]//div[text()]");

    public AddRepositoryPage(WebDriver driver) {
        super(driver);
    }

    public void openUserGroupsDropdown() {
        driver.findElement(ADD_REPO_USER_GROUPS_DROPDOWN).click();
    }

    public void scrollToUserGroupsDropdown() {
        WebElement element = driver.findElement(ADD_REPO_USER_GROUPS_DROPDOWN);
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", element);
    }

    public List<String> getUserGroupDropdownItems() {
        List<String> items = new ArrayList<>();
        for (WebElement group : driver.findElements(ADD_REPO_USER_GROUPS_ITEMS)) {
            items.add(group.getText());
        }
        return items;
    }
}
