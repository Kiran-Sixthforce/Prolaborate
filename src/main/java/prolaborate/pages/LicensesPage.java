package prolaborate.pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class LicensesPage extends BasePage{

    public LicensesPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//button/span[text()='Remove Activation Key']")
    private WebElement removeActivationKeyButton;

    @FindBy(xpath = "//button/span[text()='Activate License']")
    private WebElement activateLicenseButton;

    @FindBy(xpath = "//input[@type='file']")
    private WebElement fileUploadInput;

    public void clickRemoveActivationKey() {
        removeActivationKeyButton.click();
    }

    public void clickActivateLicense() {
        activateLicenseButton.click();
    }
    public void uploadFile(String absoluteFilePath) {
        fileUploadInput.sendKeys(absoluteFilePath);
    }
}
