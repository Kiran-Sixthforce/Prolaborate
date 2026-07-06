package prolaborate.pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DashboardPage extends BasePage {

    public DashboardPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//app-dropdown//span[text()='Create Dashboard']")
    private WebElement createDashboardButton;

    public void clickCreateDashboard() {
        createDashboardButton.click();
    }
}
