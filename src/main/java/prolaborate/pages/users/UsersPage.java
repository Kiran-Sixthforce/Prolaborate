package prolaborate.pages.users;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import prolaborate.pages.BasePage;

public class UsersPage extends BasePage {

    public UsersPage(WebDriver driver) {
        super(driver);
    }

    // ===== Common elements =====

    @FindBy(xpath = "//button[.//span[text()='Add User']]")
    private WebElement addUserButton;

    @FindBy(xpath = "//input[@placeholder='Search']")
    private WebElement searchBox;

    // ===== Actions =====

    public void clickAddUser() {
        addUserButton.click();
    }

    public boolean isAddUserVisible() {
        return addUserButton.isDisplayed();
    }

    public void searchUser(String userName) {
        searchBox.clear();
        searchBox.sendKeys(userName);
    }
}
