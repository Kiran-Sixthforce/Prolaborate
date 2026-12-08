package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.WaitUtils;

import java.util.List;

import static prolaborate.core.driver.DriverManager.getDriver;

public class ArtifactPropertiesPage extends BasePage{
    // --- Locators ---
    private final By propertiesButton = By.xpath("//button[.//span[normalize-space(text())='Properties']]");
//    private final By writeInputLocator = By.xpath("(//label[contains(text(),'Name')])[2]/following-sibling::div//input");
    private final By writeInputLocator = By.xpath("//label[normalize-space()='Name']/parent::div/following-sibling::div[1]//input");
    private final By discussButton = By.xpath("//button[contains(.,'Discuss')]");
    private final By discussionInput = By.xpath("//app-property-window-discussion//app-input//input");
    private final By discussionTextArea = By.xpath("//div[@role='textbox']");

    public ArtifactPropertiesPage(WebDriver driver) {
        super(driver);
    }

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

    public boolean isPropertiesPanelOpen(String expectedHeader) {
        By panelLocator = By.cssSelector(
                "app-property-window .property-window"
        );

        List<WebElement> panels = getDriver().findElements(panelLocator);

        if (panels.isEmpty()) {
            return false;
        }

        WebElement panel = panels.get(0);

        if (!panel.isDisplayed()
                || !"false".equals(panel.getAttribute("aria-hidden"))
                || !panel.getAttribute("class").contains("prop-window-open")) {
            return false;
        }

        List<WebElement> headers =
                panel.findElements(By.cssSelector(".property-title h4"));

        return !headers.isEmpty()
                && headers.get(0).isDisplayed()
                && expectedHeader.equals(headers.get(0).getText().trim());
    }

    public void createDiscussion(String discussionText, String priority) {

        By discussionInput = By.xpath("//app-property-window-discussion//app-input//input");

        By textEditor = By.xpath("//div[@role='textbox']");

        By postButton = By.xpath("//app-property-window-discussion//button[normalize-space(.)='Post']");

        By priorityDropdown = By.cssSelector("[data-test='discussion-priority-dropdown']");

        // Open the discussion editor
        WaitUtils.waitUntilVisible(discussionInput);
        WaitUtils.waitForClickable(discussionInput).click();

        // Enter discussion text
        WebElement editor = WaitUtils.waitUntilVisible(textEditor);
        editor.click();
        editor.sendKeys(discussionText);

        //Priority set
        WaitUtils.waitUntilVisible(priorityDropdown).click();
        WaitUtils.waitUntilVisible(By.xpath(
                "//ng-dropdown-panel//span[normalize-space(.)='"+priority+"']")).click();
        // Click Post to submit the discussion
        WaitUtils.waitForClickable(postButton).click();
    }

    public boolean isDiscussionDisplayed(String itemName, String discussionText) {

        By discussionLocator = By.xpath(
                "//app-single-discussion[" +
                        ".//a[@data-test='discussion-card-element-link' " +
                        "and contains(normalize-space(.), '" + itemName + "')]" +
                        "]" +
                        "//div[contains(@class,'discussion-content')]" +
                        "//p[normalize-space(.)='" + discussionText + "']"
        );

        try {
            WebElement discussion = WaitUtils.waitUntilVisible(discussionLocator);

            return discussion.isDisplayed();

        } catch (TimeoutException e) {
            return false;
        }
    }
}