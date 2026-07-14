package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import prolaborate.utils.WaitUtils;

public class ManageSurveysPage extends BasePage {

    // --- Locators ---
    private final By pageRoot          = By.cssSelector("app-manage-surveys-page");
    private final By pageTitle         = By.xpath("//app-title//span[@role='heading' and normalize-space()='Manage Surveys']");
    private final By templateCardsRoot = By.cssSelector("app-survey-template-cards");
    private final By createSurveyCard  = By.cssSelector("[data-test='survey-manage-create-card']");
    private final By mgmtTable         = By.cssSelector("app-survey-management-table");
    private final By noSurveysTitle    = By.xpath("//app-survey-management-table//div[contains(@class,'no-data-title') and normalize-space()='No surveys found']");
    private final By noSurveysHint     = By.cssSelector("app-survey-management-table .no-data-hint");

    public ManageSurveysPage(WebDriver driver) {
        super(driver);
    }

    // --- Page Actions ---

    /**
     * Clicks a survey template card by its visible name (e.g. "Cloud Readiness Assessment").
     * Template cards share data-test='survey-manage-template-card', so they are disambiguated
     * by the aria-label prefix. The "Create Survey" card is NOT a template card — drive it via
     * the existing "User click the {string} card" step with Card.Create_Survey.
     */
    public void clickTemplateCard(String name) {
        By templateCard = By.cssSelector(
                "div[data-test='survey-manage-template-card'][aria-label^='" + name + "']");
        WaitUtils.waitForClickable(templateCard).click();
    }

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    public boolean isTitleDisplayed() {
        return isElementDisplayed(pageTitle);
    }

    public boolean areTemplateCardsDisplayed() {
        return isElementDisplayed(templateCardsRoot);
    }

    public boolean isCreateSurveyCardDisplayed() {
        return isElementDisplayed(createSurveyCard);
    }

    public boolean isManagementTableDisplayed() {
        return isElementDisplayed(mgmtTable);
    }

    public boolean isNoSurveysMessageDisplayed() {
        return isElementDisplayed(noSurveysTitle);
    }

    public String getNoSurveysHint() {
        return WaitUtils.waitUntilVisible(noSurveysHint).getText().trim();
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
