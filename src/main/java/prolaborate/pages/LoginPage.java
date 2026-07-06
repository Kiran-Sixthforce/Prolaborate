package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;
import static prolaborate.utils.WaitUtils.waitUntilVisible;

public class LoginPage extends BasePage{

    public LoginPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(id = "emailid")
    private WebElement email;

    @FindBy(id = "LoginPassword")
    private WebElement password;

    @FindBy(xpath = "//button[@type='submit']")
    private WebElement signIn;

    @FindBy(xpath = "//a[normalize-space(text())='Sign Up']")
    private WebElement signUp;


    public void clickSignUpLink() {
        signUp.click();
    }



    public void login(String user, String pass) {
        waitUntilVisible(By.id("emailid"));
        email.sendKeys(user);
        password.sendKeys(pass);
        signIn.click();
    }

    public static void logOut() {
        sleep(3000);
        List<WebElement> elements = getDriver().findElements(By.xpath("//img[@class='d-inline-block rounded-circle user-icon']"));
        // Loop through the elements and click the visible one
        for (WebElement element : elements) {
            if (element.isDisplayed()) {
                element.click();
                break;  // Click only the first visible element
            }
        }
        sleep();
        elements = getDriver().findElements(By.xpath("//a[contains(.,'Sign Out')]"));
        // Loop through the elements and click the visible one
        for (WebElement element : elements) {
            if (element.isDisplayed()) {
                element.click();
                break;  // Click only the first visible element
            }
        }
        System.out.println("\n *Successfully Logged out Profile* \n");

    }
}
