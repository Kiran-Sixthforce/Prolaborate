package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class AccessControlProfilePage extends BasePage {

    private static final By USER_GROUPS_DROPDOWN = By.xpath("//label[normalize-space(text())='User Groups *']//following::ng-select");
    private static final By DROPDOWN_PANEL_SPAN_ITEMS = By.xpath("//div[contains(@class,'ng-dropdown-panel-items')]//span[text()]");
    private static final By ASSOCIATED_REPOSITORY_ROWS = By.xpath("//label[normalize-space(text())='Associated Repositories based on selected User Groups']/following-sibling::div/div/div[contains(@class,'row')]");

    public AccessControlProfilePage(WebDriver driver) {
        super(driver);
    }

    public void openUserGroupsDropdown() {
        driver.findElement(USER_GROUPS_DROPDOWN).click();
    }

    public void selectUserGroup(String groupName) {
        driver.findElement(By.xpath("//ng-dropdown-panel//span[text()='" + groupName + "']")).click();
    }

    public List<String> getUserGroupDropdownItems() {
        List<String> items = new ArrayList<>();
        for (WebElement group : driver.findElements(DROPDOWN_PANEL_SPAN_ITEMS)) {
            items.add(group.getText());
        }
        return items;
    }

    public List<WebElement> getAssociatedRepositoryRows() {
        return driver.findElements(ASSOCIATED_REPOSITORY_ROWS);
    }

    public String getRepositoryNameFromRow(WebElement row) {
        return row.findElement(By.xpath("./div[1]")).getText();
    }

    public String getGroupNameFromRow(WebElement row) {
        return row.findElement(By.xpath("./div[2]")).getText();
    }
}


