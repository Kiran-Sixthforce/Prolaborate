package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.WaitUtils;

public class UserGroupManagementPage extends BasePage{

    public UserGroupManagementPage(WebDriver driver) {
        super(driver);
    }


    private static final By SAVE_BUTTON = By.xpath("//button//span[text()='Save']");
    private static final By CANCEL_BUTTON = By.xpath("//button//span[text()='Cancel']");
    private static final By LEARN_MORE_PAGE_HEADER = By.xpath("//h1");
    private static final By NAME_FIELD_VALIDATION = By.xpath("//label[text()='Name *']//following::app-validation");
    private static final By ADMIN_ACCESS_CHECKBOX = By.id("FeatureSetGroup");
    public By userCheckbox(String userName) {
        return By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[normalize-space()='"+ userName + "']/following-sibling::span/button");
    }

    public boolean isSaveButtonDisplayed() {
        return driver.findElement(SAVE_BUTTON).isDisplayed();
    }

    public boolean isCancelButtonDisplayed() {
        return driver.findElement(CANCEL_BUTTON).isDisplayed();
    }

    public String getLearnMorePageHeaderText() {
        return driver.findElement(LEARN_MORE_PAGE_HEADER).getText();
    }

    public String getNameFieldValidationMessage() {
        return driver.findElement(NAME_FIELD_VALIDATION).getText();
    }

    public boolean isUserSelected(String userName) {

        WebElement checkboxButton = WaitUtils.waitForClickable(userCheckbox(userName));
        System.out.println(checkboxButton.getAttribute("aria-label"));
        return checkboxButton.getAttribute("aria-label")
                .toLowerCase()
                .contains("unchecked");
    }

    public void setAdminAccess(boolean shouldEnable) {
        WebElement adminAccess = driver.findElement(ADMIN_ACCESS_CHECKBOX);
        if (shouldEnable != adminAccess.isSelected()) {
            adminAccess.click();
        }
    }

    public boolean isAdminAccessEnabled() {
        return driver.findElement(ADMIN_ACCESS_CHECKBOX).isSelected();
    }

    public WebElement getAdminAccessCheckbox() {
        return driver.findElement(ADMIN_ACCESS_CHECKBOX);
    }

}
