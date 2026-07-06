package prolaborate.pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ArtifactsOverviewPage extends BasePage{

    public ArtifactsOverviewPage(WebDriver driver) {
        super(driver);
    }

    @FindBy(xpath = "//app-artifacts-view-page//div[contains(@class,'page-action')]//button/span[text()='Properties']")
    private WebElement propertiesButton;

    public void clickArtifactsPropertiesButton() {
        propertiesButton.click();
    }
}
