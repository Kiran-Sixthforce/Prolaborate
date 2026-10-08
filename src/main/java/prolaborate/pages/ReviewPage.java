package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

public class ReviewPage extends BasePage {

    // Constructor
    public ReviewPage(WebDriver driver) {
        super(driver);
    }

    // Static Locators

    private final By contributorSearchInput = By.xpath(
            "//input[@data-test='review-step3-user-search-input' " +
                    "or @data-test='review-step3-group-search-input']");

    private final By reviewCreatedSuccessfully = By.xpath(
            "//ngb-modal-window//div[normalize-space()='Review Created Successfully']");

    private final By totalItems = By.xpath(
            "//ngb-modal-window//span[normalize-space()='Total Items']/parent::span");

    private final By contributors = By.xpath(
            "//ngb-modal-window//span[normalize-space()='Contributors']/parent::span");

    private final By tooltip = By.xpath("//ngb-tooltip-window");

    private final By groupsTab = By.xpath(
            "//app-create-review-step-three-section//a[normalize-space()='Groups']");

    private final By pickerContributorNames = By.xpath(
            "//div[contains(@class,'contributor-strip')]//div[text()]");

    private final By selectedContributorNames = By.cssSelector("app-create-review-right-section " +
                    "div[class^='d-flex align-items-center'] > div:last-child");

    private final By reviewItemNames = By.cssSelector("div[data-test='review-item-open-link'], app-create-review-step-two-right-section a");

    private final By reviewContributorNames = By.xpath(
            "//app-review-detail-view-charts-status-contributors//tbody//tr//td[1]");

    private final By descriptionArea = By.cssSelector("[data-test='review-step1-description-textarea']");

    // Dynamic Locators

    private By reviewActionDropdown(String reviewName) {
        return By.xpath("//div[@aria-label='Review Name is " + reviewName + "']" +
                        "/following-sibling::app-dropdown" +
                        "[contains(@data-test,'review-card-action-dropdown')]");
    }

    private By contributorRow(String contributorName) {
        return By.xpath("//div[contains(@class,'contributor-strip')]" +
                        "[.//div[normalize-space()='" + contributorName + "']]");
    }

    private By contributorAddButton(String contributorName) {
        return By.xpath("//div[contains(@class,'contributor-strip')]" +
                        "[.//div[normalize-space()='" + contributorName + "']]" +
                        "//button[contains(@data-test,'review-step3-user-add-button') or " +
                        "contains(@data-test,'review-step3-group-add-button')]");
    }

    private By moderatorCheckbox(String contributorName) {
        return By.xpath(
                "//div[normalize-space()='" + contributorName + "']" +
                        "/following::input[contains(@data-test,'review-step3-moderator-checkbox')][1]");
    }

    private By selectContributorCheckbox(String contributorName) {
        return By.xpath(
                "//div[normalize-space()='" + contributorName + "']" +
                        "/ancestor::div[contains(@class,'border-bottom')][1]" +
                        "//input[contains(@data-test,'review-step3-selected-checkbox')]");
    }

    private By contributorRemoveIcon(String contributorName) {
        return By.xpath(
                "//div[normalize-space()='" + contributorName + "']" +
                        "/following::button[contains(@data-test,'review-step3-selected-remove-button')][1]");
    }

    private By itemRemoveIcon(String itemName) {
        return By.xpath(
                "//a[normalize-space()='" + itemName + "']" +
                        "/following::button[contains(@data-test,'review-step2-selected-remove-button')][1]");
    }

    private By contributorRoleDropdown(String contributorName) {
        return By.xpath(
                "//div[normalize-space()='" + contributorName + "']" +
                        "/following::ng-select[contains(@data-test,'review-step3-role-dropdown')][1]");
    }

    private By roleOption(String role) {
        return By.xpath("//ng-dropdown-panel//span[normalize-space()='" + role + "']");
    }

    private By reviewCard(String reviewName) {
        return By.cssSelector("div[data-test^='review-card']" +
                        "[aria-label='Review Name is " + reviewName + "']");
    }

    private By reviewState(String reviewName) {
        return By.xpath("//div[@role='button' and @aria-label='Review Name is " +
                        reviewName + "']/ancestor::app-review-management-single-card[1]" +
                        "//span[@role='status' and contains(@aria-label,'Review State')]");
    }

    // Review Details

    public void enterDescription(String description) {
        WaitUtils.waitUntilVisible(descriptionArea).clear();
        driver.findElement(descriptionArea).sendKeys(description);
    }

    // Review Actions

    public void openReviewActions(String reviewName) {
        WaitUtils.waitForClickable(reviewActionDropdown(reviewName)).click();
    }

    public void clickReview(String reviewName) {
        WaitUtils.waitUntilVisible(reviewCard(reviewName)).click();
    }

    public String getReviewState(String reviewName) {
        return WaitUtils.waitUntilVisible(reviewState(reviewName)).getText().trim();
    }

    // Contributor Search / Add

    public void searchContributor(String text) {
        WebElement searchInput = WaitUtils.waitUntilVisible(contributorSearchInput);

        searchInput.clear();
        searchInput.sendKeys(text);
    }

    public void clickAddForContributor(String contributorName) {
        WebElement contributor = WaitUtils.waitUntilVisible(contributorRow(contributorName));

        ActionUtils.mouseHover(contributor);

        WaitUtils.waitForClickable(contributorAddButton(contributorName)).click();
    }

    /**
     * Switches to the User Groups tab and adds a group as a Contributor.
     */
    public void addContributorGroup(String group) {
        WaitUtils.waitForClickable(groupsTab).click();

        WaitUtils.waitForCommonLoader();

        searchContributor(group);
        clickAddForContributor(group);
    }

    // Contributor Selection

    public void selectContributor(String contributorName) {
        WaitUtils.waitForClickable(selectContributorCheckbox(contributorName)).click();
    }

    public void removeContributor(String contributorName) {
        WaitUtils.waitForClickable(contributorRemoveIcon(contributorName)).click();
    }

    public boolean isContributorRemovable(String contributorName) {
        return WaitUtils.waitUntilVisible(contributorRemoveIcon(contributorName)).isEnabled();
    }

    // Contributor Role

    public void selectContributorRole(String contributorName, String role) {
        WaitUtils.waitForClickable(contributorRoleDropdown(contributorName)).click();

        WaitUtils.waitForClickable(roleOption(role)).click();
    }

    public String getContributorRole(String contributorName) {
        WebElement roleDropdown =
                WaitUtils.waitUntilVisible(contributorRoleDropdown(contributorName));

        return roleDropdown
                .findElement(By.cssSelector(".ng-value-label"))
                .getText()
                .trim();
    }

    // Moderator

    public void markContributorAsModerator(String contributorName) {
        By moderatorCheckboxLocator = moderatorCheckbox(contributorName);

        WaitUtils.waitForClickable(moderatorCheckboxLocator).click();
    }

    public boolean isContributorModeratorChecked(String contributorName) {
        return WaitUtils.waitUntilVisible(moderatorCheckbox(contributorName)).isSelected();
    }

    public boolean isContributorModeratorEditable(String contributorName) {
        return WaitUtils.waitUntilVisible(moderatorCheckbox(contributorName)).isEnabled();
    }

    // Tooltips

    public boolean isModeratorTooltipDisplayed(String contributorName) {
        WebElement checkbox = WaitUtils.waitUntilVisible(moderatorCheckbox(contributorName));

        ActionUtils.mouseHover(checkbox);

        return WaitUtils.waitUntilVisible(tooltip)
                .getText().trim()
                .equals("You cannot remove the Moderator role of a Review Author");
    }

    public boolean isRemoveIconTooltipDisplayed(String contributorName) {
        WebElement removeIcon = WaitUtils.waitUntilVisible(contributorRemoveIcon(contributorName));

        ActionUtils.mouseHover(removeIcon);

        return WaitUtils.waitUntilVisible(tooltip)
                .getText().trim()
                .equals("Review Moderator cannot be removed");
    }

    // Contributor Data

    /**
     * Returns names from the selected-contributor list.
     */
    public List < String > getContributorNames() {
        return driver.findElements(selectedContributorNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .collect(Collectors.toList());
    }

    /**
     * Returns names currently available in the contributor picker.
     */
    public List < String > getPickerNames() {
        WaitUtils.waitForAppReady();

        return driver.findElements(pickerContributorNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .collect(Collectors.toList());
    }

    // Review Items

    public void removeItem(String itemName) {
        WaitUtils.waitForClickable(itemRemoveIcon(itemName)).click();
    }

    public List < String > getReviewItemNames() {
        WaitUtils.waitForAppReady();

        return driver.findElements(reviewItemNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .collect(Collectors.toList());
    }

    // Review Contributors

    public List < String > getReviewContributorNames() {
        WaitUtils.waitForAppReady();

        return driver.findElements(reviewContributorNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toList());
    }

    // Review Creation Validation

    public void verifyReviewCreatedSuccessfully(String expectedItems, String expectedContributors) {
        WaitUtils.waitUntilVisible(reviewCreatedSuccessfully);

        String actualItems =
                WaitUtils.waitUntilVisible(totalItems).getText();

        String actualContributors =
                WaitUtils.waitUntilVisible(contributors).getText();

        if (!actualItems.contains(": " + expectedItems)) {
            throw new AssertionError("Expected Total Items: " + expectedItems + ", but found: " + actualItems);
        }

        if (!actualContributors.contains(": " + expectedContributors)) {
            throw new AssertionError("Expected Contributors: " + expectedContributors +
                    ", but found: " + actualContributors);
        }
    }

    public String getReviewAuthor(String reviewName) {
        String xpath = "//div[contains(@class,'review-single-card')]" +
                "[.//div[contains(@data-test,'review-card-') and normalize-space()=\"" + reviewName + "\"]]" +
                "//div[contains(@data-test,'review-card-author-link-')]//span";

        return driver.findElement(By.xpath(xpath)).getText().trim();
    }

    public String getReviewDaysLeft(String reviewName) {

        String xpath = "//div[contains(@class,'review-single-card')]" +
                "[.//div[contains(@data-test,'review-card-') and normalize-space()=\"" + reviewName + "\"]]" +
                "//div[contains(@class,'review-card-footer')]//div[contains(@class,'text-muted')]";

        return driver.findElement(By.xpath(xpath)).getText().trim();
    }

    public String getMyStatus(String reviewName) {

        String xpath = "//div[contains(@class,'review-single-card')]" +
                "[.//div[contains(@data-test,'review-card-') and normalize-space()=\"" + reviewName + "\"]]" +
                "//div[contains(@class,'review-card-item')]" +
                "[.//div[contains(@class,'txtlbl') and normalize-space()='My status']]" +
                "/div/div[not(contains(@class,'txtlbl'))][1]";

        return driver.findElement(By.xpath(xpath)).getText().trim();
    }

    public boolean isMyStatusDisplayed(String reviewName) {

        String xpath = "//div[contains(@class,'review-single-card')]" +
                "[.//div[contains(@data-test,'review-card-') and normalize-space()=\"" + reviewName + "\"]]" +
                "//div[contains(@class,'review-card-item')]" +
                "[.//div[contains(@class,'txtlbl') and normalize-space()='My status']]";

        return !driver.findElements(By.xpath(xpath)).isEmpty();
    }

    public boolean isAllReviewsSelected() {
        return driver.findElement(By.cssSelector("[data-test='review-filter-all-radio']")).isSelected();
    }

    public void selectReviewFilterOption(String filterOption) {
        String xpath = "//app-review-management-filters//label[normalize-space()='"+filterOption+"']";

        WebElement option = driver.findElement(By.xpath(xpath));

        WaitUtils.waitForClickable(option);
        option.click();
    }

    public List<String> getReviewFilterOptions() {

        List<WebElement> options = driver.findElements(
                By.xpath("//app-review-management-filters//label")
        );

        return options.stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(option -> !option.isEmpty())
                .collect(Collectors.toList());
    }
}