package prolaborate.pages.users;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import prolaborate.pages.BasePage;

public class BaseAddUserPage extends BasePage {

    public BaseAddUserPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//input[@placeholder='Enter Email of an user']")
    protected WebElement email;

    @FindBy(xpath = "//input[@placeholder='Enter the First Name of the user']")
    protected WebElement firstName;

    @FindBy(xpath = "//input[@placeholder='Enter the Last Name of the user']")
    protected WebElement lastName;

    @FindBy(xpath = "//input[@placeholder='Enter a Password']")
    protected WebElement password;

    @FindBy(xpath = "//button//span[text()='Save']")
    protected WebElement saveButton;

    @FindBy(xpath = "//button//span[text()='Cancel']")
    protected WebElement cancelButton;

    public void enterEmail(String value) {
        email.clear();
        email.sendKeys(value);
    }

    public void enterFirstName(String value) {
        firstName.clear();
        firstName.sendKeys(value);
    }

    public void enterLastName(String value) {
        lastName.clear();
        lastName.sendKeys(value);
    }

    public void enterPassword(String value) {
        password.clear();
        password.sendKeys(value);
    }

    public void clickSave() {
        saveButton.click();
    }

    public void clickCancel() {
        cancelButton.click();
    }
}
