package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.WaitUtils;

import java.util.ArrayList;
import java.util.List;

public class BurgerMenuPage extends BasePage {
    private final WebDriverWait wait;
    private static final By PORTAL_SETTINGS_OPTIONS = By.xpath("//*[.='Portal Settings']/.//following-sibling::div//a/div[1]");
    private static final By RECENTLY_VISITED_ITEM = By.xpath("//h4[text()='Recently Visited']/following-sibling::div[2]");

    public BurgerMenuPage(WebDriver driver) {
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    @FindBy(xpath = "//*[@id='dropdownManual']")
    private WebElement menuButton;

    @FindBy(xpath = "//div[@class='headerMenu']//input")
    private WebElement headerMenuSearchInput;

    @FindBy(xpath = "//h4[text()='Portal Settings']/following-sibling::div//mark[text()='User Group Management']")
    private WebElement userGroupManagementSearchMark;

    public void searchInHeaderMenu(String searchText) {
        headerMenuSearchInput.clear();
        headerMenuSearchInput.sendKeys(searchText);
    }

    public boolean isUserGroupManagementSearchResultVisible() {
        return userGroupManagementSearchMark.isDisplayed();
    }

    public void clickMenuButton() {
        WaitUtils.waitForClickable(By.xpath("//*[@id='dropdownManual']")).click();
    }

    /**
     * Click menu option under a specific section
     * @param option menu option (e.g. Dashboards)
     * @param under  section header (Portal Settings / Repository Configuration / License Configuration)
     */
    public void clickOptionUnderSection(String option, String under) {

        By sectionLocator = By.xpath("//strong[@id='dropdownManual']//following::h4[normalize-space(text())='" + under + "']/../..");

        WebElement sectionElement = wait.until(ExpectedConditions.visibilityOfElementLocated(sectionLocator));

        WebElement optionElement = sectionElement.findElement(By.xpath(".//a/div[normalize-space(text())='" + option + "']"));

        wait.until(ExpectedConditions.elementToBeClickable(optionElement)).click();
    }

    public List<String> getPortalSettingsOptionTexts() {
        List<String> options = new ArrayList<>();
        for (WebElement option : driver.findElements(PORTAL_SETTINGS_OPTIONS)) {
            options.add(option.getText());
        }
        return options;
    }

    public String getRecentlyVisitedItemText() {
        return driver.findElement(RECENTLY_VISITED_ITEM).getText();
    }
}
