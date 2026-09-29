package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

public class CreateDashboardPage extends BasePage {
    private final WebDriverWait wait;

    public CreateDashboardPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    public void clickWidgetPlusIcon(String widget) {
        waitForCommonLoader();
        By widgetType = By.xpath("//h4[normalize-space()='" + widget + "']//fa-icon");
        WaitUtils.waitUntilVisible(widgetType);
        WaitUtils.waitForClickable(widgetType).click();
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
