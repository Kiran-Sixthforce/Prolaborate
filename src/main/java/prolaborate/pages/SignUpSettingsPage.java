package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.pages.components.Dropdown;

import java.util.ArrayList;
import java.util.List;

public class SignUpSettingsPage extends BasePage {
    private static final String PROFILE_LABEL = Dropdown.SELECT_PROFILE.getUiValue();

    private static final By BREADCRUMB = By.xpath("//app-breadcrumbs");
    private static final By PAGE_TITLE = By.xpath("//h3[.//span[text()='Sign Up Settings']]");

//    private static final By DISABLE_BUTTON = By.xpath("//button[normalize-space()='Disable']");
    private static final By DISABLE_BUTTON = By.xpath("//label[@for='GuestSignup0']");

//    private static final By ENABLE_BUTTON = By.xpath("//button[normalize-space()='Enable']");
    private static final By ENABLE_BUTTON = By.xpath("//label[@for='GuestSignup1']");

//    private static final By INFO_BANNER = By.xpath("//h3[normalize-space()='Sign Up Settings']/following::div[contains(@class,'alert')][1]");
    private static final By INFO_BANNER = By.xpath("//app-notes-block//p");

//    private static final By LEARN_MORE_LINK = By.xpath("//h3[normalize-space()='Sign Up Settings']/following::a[contains(normalize-space(),'Learn More')][1]");
private static final By LEARN_MORE_LINK = By.xpath("//app-learn-more");

    private static final By ACCESS_CONTROL_PROFILE_HEADER = By.xpath("//h3[normalize-space()='Access Control Profile']");
    private static final By SELECT_PROFILE_LABEL = By.xpath("//label[normalize-space()='" + PROFILE_LABEL + "']");
    private static final By PROFILE_DROPDOWN = By.xpath("//label[normalize-space()='" + PROFILE_LABEL + "']/following::ng-select[1]");

//    private static final By SELECTED_PROFILE = By.xpath("//label[normalize-space()='" + PROFILE_LABEL + "']/following::ng-select[1]//span[contains(@class,'ng-value-label')][1]");
    private static final By SELECTED_PROFILE = By.xpath("//label[normalize-space()='" + PROFILE_LABEL + "']/following::ng-select[1]//span[text()][1]");

    private static final By PROFILE_CLEAR = By.xpath("//label[normalize-space()='" + PROFILE_LABEL + "']/following::ng-select[1]//span[contains(@class,'ng-clear-wrapper')][1]");
    private static final By PROFILE_OPTIONS = By.xpath("//ng-dropdown-panel//span");
    private static final By CANCEL_BUTTON = By.xpath("//button[.//span[normalize-space()='Cancel']]");
    private static final By SAVE_BUTTON = By.xpath("//button[.//span[normalize-space()='Save']]");

    public SignUpSettingsPage(WebDriver driver) {
        super(driver);
    }

    public String getBreadcrumbText() {
        return driver.findElement(BREADCRUMB).getText().trim();
    }

    public boolean isPageTitleVisible() {
        return driver.findElement(PAGE_TITLE).isDisplayed();
    }

    public void clickEnable() {
        driver.findElement(ENABLE_BUTTON).click();
    }

    public void clickDisable() {
        driver.findElement(DISABLE_BUTTON).click();
    }

    public boolean isInfoBannerVisible() {
        return driver.findElement(INFO_BANNER).isDisplayed();
    }

    public String getInfoBannerText() {
        return driver.findElement(INFO_BANNER).getText().trim();
    }

    public boolean isLearnMoreLinkVisible() {
        return driver.findElement(LEARN_MORE_LINK).isDisplayed();
    }

    public void clickLearnMore() {
        driver.findElement(LEARN_MORE_LINK).click();
    }

    public boolean isAccessControlProfileHeaderVisible() {
        return driver.findElement(ACCESS_CONTROL_PROFILE_HEADER).isDisplayed();
    }

    public boolean isSelectProfileLabelVisible() {
        return driver.findElement(SELECT_PROFILE_LABEL).isDisplayed();
    }

    public void openDropdown(Dropdown dropdown) {
        By dropdownBy = By.xpath(
                "//label[.//span[normalize-space()='" + dropdown.getUiValue() + "'] or normalize-space()='" + dropdown.getUiValue() + "']" +
                        "//following::span[@class='ng-arrow-wrapper'][1]"
        );
        driver.findElement(dropdownBy).click();
    }

    public void selectFromOpenedDropdown(String optionText) {
        driver.findElement(By.xpath("//ng-dropdown-panel//span[normalize-space()='" + optionText + "']")).click();
    }

    public void selectProfile(String profileName) {
        selectFromOpenedDropdown(profileName);
    }

    public String getSelectedProfile() {
        List<WebElement> selected = driver.findElements(SELECTED_PROFILE);
        return selected.isEmpty() ? "" : selected.get(0).getText().trim();
    }

    public void clearSelectedProfile() {
        List<WebElement> clearButtons = driver.findElements(PROFILE_CLEAR);
        if (!clearButtons.isEmpty() && clearButtons.get(0).isDisplayed()) {
            clearButtons.get(0).click();
        }
    }

    public List<String> getProfileOptions() {
        List<String> names = new ArrayList<>();
        for (WebElement option : driver.findElements(PROFILE_OPTIONS)) {
            String text = option.getText().trim();
            if (!text.isEmpty()) {
                names.add(text);
            }
        }
        return names;
    }

    public boolean isSaveVisible() {
        return driver.findElement(SAVE_BUTTON).isDisplayed();
    }

    public boolean isCancelVisible() {
        return driver.findElement(CANCEL_BUTTON).isDisplayed();
    }

    public boolean isSaveEnabled() {
        return driver.findElement(SAVE_BUTTON).isEnabled();
    }

    public boolean isCancelEnabled() {
        return driver.findElement(CANCEL_BUTTON).isEnabled();
    }

    public boolean isProfileDropdownEnabled() {
        String cssClass = driver.findElement(PROFILE_DROPDOWN).getAttribute("class");
        return cssClass == null || !cssClass.contains("disabled");
    }

    public boolean isProfileDropdownDisabled() {
        return !isProfileDropdownEnabled();
    }

    public String getCurrentUrl() {
        return driver.getCurrentUrl();
    }
}
