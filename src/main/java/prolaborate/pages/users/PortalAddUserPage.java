package prolaborate.pages.users;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import prolaborate.pages.BasePage;

import java.util.ArrayList;
import java.util.List;

public class PortalAddUserPage extends BasePage {

    public PortalAddUserPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(id = "userIsAdmin")
    private WebElement makeSuperAdminToggle;

    @FindBy(xpath = "//span[text()='Require EA Authentication']/ancestor::label//input")
    private WebElement requireEAAuthToggle;

    @FindBy(xpath = "//input[@placeholder='Select an Access Control Profile']")
    private WebElement accessControlProfile;

    @FindBy(xpath = "//label[text()='User Group Membership']/following::span[@class='ng-arrow-wrapper'][1]")
    private WebElement userGroupMembershipDropdown;

    @FindBy(xpath = "//ng-dropdown-panel//span[text()]")
    private List<WebElement> dropdownPanelSpanItems;

    public void clickMakeSuperAdminToggle() {
        makeSuperAdminToggle.click();
    }

    public void openUserGroupMembershipDropdown() {
        userGroupMembershipDropdown.click();
    }

    public List<String> getUserGroupMembershipItems() {
        List<String> groups = new ArrayList<>();
        for (WebElement listedGroup : dropdownPanelSpanItems) {
            groups.add(listedGroup.getText().trim());
        }
        return groups;
    }

}
