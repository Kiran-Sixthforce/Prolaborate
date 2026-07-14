package prolaborate.pages.components;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.pages.BasePage;
import prolaborate.utils.WaitUtils;

import java.util.List;

public class TopNavigationBar extends BasePage {
    private final WebDriverWait wait;

    public TopNavigationBar (WebDriver driver){
        super(driver);
        this.wait = new WebDriverWait(driver, java.time.Duration.ofSeconds(10));
    }

    @FindBy(xpath = "//a[@aria-label='Home Button']")
    private WebElement homeButton;

    @FindBy(xpath = "//img[@class='d-inline-block rounded-circle user-icon']")
    private WebElement profileIcon;

    @FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]")
    private WebElement openedTopMenuDropdown;

    @FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//input[@placeholder='Search']")
    private WebElement topMenuSearchInput;

    @FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//a[normalize-space()='View All']")
    private WebElement topMenuViewAll;

    @FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//a[normalize-space()='Create']")
    private WebElement topMenuCreate;

    @FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//*[normalize-space()='No views found!']")
    private WebElement topMenuNoViewsFound;

    @FindBys(@FindBy(xpath = "//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//a[contains(@class,'dropdown-item')]"))
    private List<WebElement> topMenuDropdownItems;

    @FindBy(xpath = "//div[contains(@class,'header-search')]//input[@placeholder='Search']")
    private WebElement headerSearchInput;

    @FindBy(xpath = "//div[contains(@class,'header-search')]//fa-icon")
    private WebElement headerSearchIcon;

    @FindBy(xpath = "//a[normalize-space()='Back']")
    private WebElement backButton;

    @FindBy(xpath = "//a[@aria-label='Help Dropdown Menu']")
    private WebElement helpIcon;

    @FindBy(xpath = "//a[@aria-label='Notification Dropdown Menu']")
    private WebElement notificationBellIcon;


    public void clickHeaderLogo() {
        WaitUtils.waitForClickable(By.id("headerLogo")).click();
    }

    public void clickHomeButton() {
        homeButton.click();
    }

    public void clickProfileIcon() {
        wait.until(ExpectedConditions.elementToBeClickable(profileIcon));
        profileIcon.click();
    }
    public void clickTopNavigationBarBackButton() {
        backButton.click();
    }

    private By topMenuByAriaLabel(String ariaLabel) {
        return By.xpath("//a[@aria-label='" + ariaLabel + "']/following::a[1]");
    }

    public void openTopMenu(String ariaLabel) {
        wait.until(ExpectedConditions.elementToBeClickable(topMenuByAriaLabel(ariaLabel))).click();
    }

    public boolean isTopMenuVisible(String menuName) {
        By menu = By.xpath("//a[@aria-label='" + menuName + "' or normalize-space()='" + menuName + "']");
        try {
            return WaitUtils.waitUntilVisible(menu).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

}
