package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

import static prolaborate.utils.WaitUtils.*;

public class CreateDashboardPage extends BasePage{
    private final WebDriverWait wait;

    public CreateDashboardPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    @FindBy(xpath = "//a[@class='dropdown-toggle btn btn-theme']")
    private WebElement addWidgetButton;

    @FindBy(xpath = "//input[@placeholder='Give a title to the widget']")
    private WebElement widgetTitleInputField;

    @FindBy(xpath = "//input[contains(@placeholder,'name to the Dashboard')]")
    private WebElement dashboardNameInputField;


    public void clickPlusIcon() {
        addWidgetButton.click();

    }

    public void enterWidgetName(String name) {
        wait.until(ExpectedConditions.elementToBeClickable(widgetTitleInputField));
        widgetTitleInputField.sendKeys(name);
    }

    public void enterDashboardName(String name) {
        wait.until(ExpectedConditions.elementToBeClickable(dashboardNameInputField));
        dashboardNameInputField.sendKeys(name);
    }

    public void clickWidgetPlusIcon(String widget) {
        waitForCommonLoader();
        WaitUtils.waitUntilVisible(By.xpath("//h4[normalize-space()='"+widget+"']//fa-icon"));
        WaitUtils.waitForClickable(By.xpath("//h4[normalize-space()='"+widget+"']//fa-icon")).click();
    }

    public void chooseChartType(String chart) {
        waitForCommonLoader();
        WaitUtils.waitForClickable(By.xpath("//p[text()='" + chart + "']")).click();
    }

    public void closeChooseReportWindow() {
        waitForAppReady();
        waitForCommonLoader();
        WaitUtils.waitUntilVisible(By.xpath("//h4[contains(.,'Choose Report from list')]/following-sibling::button"));
        WaitUtils.waitForClickable(By.xpath("//h4[contains(.,'Choose Report from list')]/following-sibling::button")).click();
    }

}
