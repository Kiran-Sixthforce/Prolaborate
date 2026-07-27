package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

import static prolaborate.core.driver.DriverManager.getDriver;

public class ArtifactPropertiesPage extends BasePage{
    // --- Locators ---
    private final By propertiesButton = By.xpath("//button[.//span[normalize-space(text())='Properties']]");
    private final By writeInputLocator = By.xpath("(//label[contains(text(),'Name')])[2]/following-sibling::div//input");
    private final By discussButton = By.xpath("//button[contains(.,'Discuss')]");
    private final By discussionInput = By.xpath("//app-property-window-discussion//app-input//input");
    private final By discussionTextArea = By.xpath("//div[@role='textbox']");

    private final WebDriverWait wait;

    public ArtifactPropertiesPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

// --- Page Actions ---

    public void clickProperties() {
        WaitUtils.waitUntilVisible(propertiesButton).click();
    }

    public boolean isReadAccessGranted(String elementName) {
        By readLocator = By.xpath("//div[text()='" + elementName + "']");
        return isElementDisplayed(readLocator);
    }

    public boolean isWriteAccessGranted() {
        if (getDriver().findElements(writeInputLocator).isEmpty()) return false;

        WaitUtils.waitUntilVisible(writeInputLocator).sendKeys("test");
        return true;
    }

    public boolean isCollaborateAccessGranted() {
        if (getDriver().findElements(discussButton).isEmpty()) {
            System.out.println("Returned FALSE: Discuss button not found.");
            return false;
        }

        WaitUtils.waitUntilVisible(discussButton).click();

        WaitUtils.waitUntilVisible(discussionInput).click();
        WaitUtils.sleep();
        if (getDriver().findElements(discussionTextArea).isEmpty()) {
            System.out.println("Returned FALSE: Discussion text area not found.");
            return false;
        }

        getDriver().findElement(discussionTextArea).sendKeys("test");
        System.out.println("Returned TRUE: Collaborate access granted.");
        return true;
    }

    // --- Private Helper ---
    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}