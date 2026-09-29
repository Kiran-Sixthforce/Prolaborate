package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static prolaborate.utils.WaitUtils.waitUntilVisible;

public class LoginPage extends BasePage {

    public LoginPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(id = "emailid")
    private WebElement email;

    @FindBy(id = "LoginPassword")
    private WebElement password;

    @FindBy(xpath = "//button[@type='submit']")
    private WebElement signIn;

    public void login(String user, String pass) {
        waitUntilVisible(By.id("emailid"));
        email.sendKeys(user);
        password.sendKeys(pass);
        signIn.click();
    }

}
