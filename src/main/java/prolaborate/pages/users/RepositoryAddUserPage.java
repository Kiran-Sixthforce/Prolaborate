package prolaborate.pages.users;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import prolaborate.pages.BasePage;

public class RepositoryAddUserPage extends BasePage {

    public RepositoryAddUserPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//input[@placeholder='Select']")
    private WebElement userGroupMembership;

    @FindBy(xpath = "//label[text()='Default Dashboard']/following::input[1]")
    private WebElement defaultDashboard;
}
