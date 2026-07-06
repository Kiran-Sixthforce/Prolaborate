package prolaborate.pages.userGroups;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import prolaborate.pages.BasePage;

public class BaseUserGroupPage extends BasePage {

    public BaseUserGroupPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//input[@placeholder='Enter a Name']")
    protected WebElement groupName;

    public void enterGroupName(String value) {
        groupName.clear();
        groupName.sendKeys(value);
    }

}
