package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.time.Duration;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.WaitUtils.waitForClickable;
import static prolaborate.utils.WaitUtils.waitUntilVisible;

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

    private final By reviewItemNames = By.cssSelector(
            "div[data-test='review-item-open-link'], app-create-review-step-two-right-section a");

    private final By reviewContributorNames = By.xpath(
            "//app-review-detail-view-charts-status-contributors//tbody//tr//td[1]");

    private final By descriptionArea = By.cssSelector("[data-test='review-step1-description-textarea']");

    private final By diagramsTab = By.cssSelector("[data-test='review-detail-diagrams-tab']");

    private final By itemsTab = By.cssSelector("[data-test='review-detail-items-tab']");

    private final By diagramCards = By.cssSelector("app-diagrams-list-item");

    private final By itemLinks = By.cssSelector("[data-test='review-item-open-link']");

    // Dynamic Locators

    public By reviewActionDropdown(String reviewName) {
        return By.xpath("//div[@aria-label='Review Name is " + reviewName + "']" +
                "/following-sibling::app-dropdown[contains(@data-test,'review-card-action-dropdown')]");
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
    public List<String> getContributorNames() {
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
    public List<String> getPickerNames() {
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

    public List<String> getReviewItemNames() {
        WaitUtils.waitForAppReady();

        return driver.findElements(reviewItemNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .collect(Collectors.toList());
    }

    // Review Contributors

    public List<String> getReviewContributorNames() {
        WaitUtils.waitForAppReady();

        return driver.findElements(reviewContributorNames)
                .stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toList());
    }

    // Review Creation Validation
    public List<String> getReviewNames() {
        return getDriver().findElements(
                        By.cssSelector("div[data-test^='review-card'][class^='review-heading']")
                ).stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .toList();
    }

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
        String xpath = "//app-review-management-filters//label[normalize-space()='" + filterOption + "']";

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

    // Review Details

    public int getDisplayedDiagramsCount() {
        String text = driver.findElement(diagramsTab).getText();
        return extractCount(text);
    }

    public int getDisplayedItemsCount() {
        String text = driver.findElement(itemsTab).getText();
        return extractCount(text);
    }

    private int extractCount(String text) {
        Matcher matcher = Pattern.compile("\\((\\d+)\\)").matcher(text);

        if (!matcher.find()) {
            throw new AssertionError("Count not found in: " + text);
        }

        return Integer.parseInt(matcher.group(1));
    }

    public boolean areAllReviewDiagramsDisplayed() {
        List<WebElement> cards = driver.findElements(diagramCards);

        if (cards.isEmpty()) {
            return getDisplayedDiagramsCount() == 0;
        }

        return cards.stream().allMatch(WebElement::isDisplayed);
    }

    public Map<String, String> getDisplayedDiagramNamesAndTypes() {

        Map<String, String> diagramDetails = new LinkedHashMap<>();

        List<WebElement> diagramCards = getDriver().findElements(By.cssSelector("div.diag-item-header"));

        for (WebElement header : diagramCards) {
            String diagramName = header.findElement(By.cssSelector("h4")).getText().trim();

            String diagramType = header.findElement(By.cssSelector("h4 + *")).getText().trim();

            diagramDetails.put(diagramName, diagramType);
        }

        return diagramDetails;
    }

    public Map<String, String> getDisplayedDiagramNamesAndAuthor() {

        Map<String, String> diagramDetails = new LinkedHashMap<>();

        List<WebElement> diagramCards = getDriver().findElements(By.cssSelector("app-diagrams-list-item"));

        for (WebElement header : diagramCards) {
            String diagramName = header.findElement(By.cssSelector(".diag-item-header h4")).getText().trim();

            String diagramAuthor = header.findElement(By.cssSelector(" .diag-item-footer")).getText().trim();

            diagramDetails.put(diagramName, diagramAuthor);
        }

        return diagramDetails;
    }

    public int getActualReviewDiagramsCount() {
        return driver.findElements(diagramCards).size();
    }

    public int getActualReviewItemsCount() {
        return driver.findElements(itemLinks).size();
    }

    public Set<String> getDisplayedDiagramNames() {
        return driver.findElements(
                        By.cssSelector("div .diag-item-header h4")
                ).stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toSet());
    }

    public Set<String> getDisplayedItemNames() {
        return driver.findElements(
                        By.cssSelector("[data-test='review-item-open-link']")
                ).stream()
                .filter(WebElement::isDisplayed)
                .map(element -> element.getText().trim())
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toSet());
    }

    public boolean doDisplayedDiagramsBelongToSelectedReview(Set<String> expectedDiagramNames) {

        Set<String> actualDiagramNames = getDisplayedDiagramNames();

        return expectedDiagramNames.equals(actualDiagramNames);
    }

    public boolean doDisplayedItemsBelongToSelectedReview(Set<String> expectedItemNames) {

        Set<String> actualItemNames = getDisplayedItemNames();
        System.out.println(actualItemNames);
        System.out.println(expectedItemNames);
        return expectedItemNames.equals(actualItemNames);
    }

    public void approveOrReviewIndividual(String artifactName, String action) {

        WebElement item = getDriver().findElement(By.xpath(
                "//div[@data-test='review-item-open-link' and normalize-space()='" + artifactName + "']"));

        WebElement row = item.findElement(By.xpath(
                "./ancestor::div[contains(@class,'container-class')]"));

        WebElement actionButton = switch (action.trim().toLowerCase()) {
            case "approve", "review", "notreview", "notapprove" ->
                    row.findElement(By.cssSelector("button[data-test='review-item-approve-button']"));
            case "reject", "notreject" ->
                    row.findElement(By.cssSelector("button[data-test='review-item-reject-button']"));
            default -> throw new IllegalArgumentException("Unsupported action: " + action);
        };

        ActionUtils.scroll(actionButton);
        ActionUtils.mouseHover(actionButton);
        actionButton.click();
    }

    public By getReviewDetailsTabLocator(String tabName) {
        return switch (tabName.trim().toLowerCase()) {
            case "all review contents" ->
                    By.cssSelector("[data-test='review-detail-all-tab']");
            case "diagrams" ->
                    By.cssSelector("[data-test='review-detail-diagrams-tab']");
            case "stats" ->
                    By.cssSelector("[data-test='review-detail-charts-tab']");
            case "items" ->
                    By.cssSelector("[data-test='review-detail-items-tab']");
            default ->
                    throw new IllegalArgumentException(
                            "Unknown Review Details tab: " + tabName);
        };
    }

    public WebElement getDiagramAction(String diagramName, String action) {

        By locator = By.xpath("//a[@aria-label='Diagram Name Is " + diagramName + "']");
        WebElement diagram = waitUntilVisible(locator);
        mouseHover(diagram);

        return switch (action.toLowerCase()) {

            case "discuss" -> diagram.findElement(By.xpath("./parent::div" +
                    "/div[starts-with(@class,'diag-item-action')]//button[@aria-label='Discuss']"));

            case "go full screen" -> diagram.findElement(By.xpath("./parent::div" +
                    "/div[starts-with(@class,'diag-item-action')]//button[@aria-label='Go Full Screen']"));

            case "view properties" -> diagram.findElement(By.xpath("./parent::div" +
                    "/div[starts-with(@class,'diag-item-action')]//button[@aria-label='View Properties']"));

            case "open diagram" -> diagram.findElement(By.xpath("./parent::div" +
                    "/div[starts-with(@class,'diag-item-action')]//button[@aria-label='Open Diagram']"));

            default -> throw new IllegalArgumentException("Invalid widget action: " + action);
        };
    }

    public Map<String, String> getDisplayedItemDescription() {

        WebDriver driver = getDriver();

        Map<String, String> itemDescriptions = new LinkedHashMap<>();

        By itemLocator = By.cssSelector("[data-test='review-item-open-link']");

        By descriptionContainerLocator = By.xpath("following-sibling::p[1]");

        By showMoreLocator = By.xpath(".//button[normalize-space()='[Show More]']");

        By showLessLocator = By.xpath(".//button[normalize-space()='[Show Less]']");

        By descriptionTextLocator = By.xpath(".//span/p[1]");

        int itemCount = driver.findElements(itemLocator).size();

        for (int i = 0; i < itemCount; i++) {

            // Re-fetch elements on every iteration to avoid stale elements
            WebElement item = driver.findElements(itemLocator).get(i);

            String itemName = item.getText().trim();

            List<WebElement> containers = item.findElements(descriptionContainerLocator);

            if (containers.isEmpty()) {
                itemDescriptions.put(itemName, "");
                continue;
            }

            WebElement container = containers.get(0);

            // Expand the description if Show More is available
            List<WebElement> showMoreButtons = container.findElements(showMoreLocator);

            if (!showMoreButtons.isEmpty()) {

                showMoreButtons.get(0).click();

                final int itemIndex = i;

                // Wait until the description is expanded
                new WebDriverWait(driver, Duration.ofSeconds(5))
                        .until(d -> {

                            List<WebElement> currentItems = d.findElements(itemLocator);

                            if (itemIndex >= currentItems.size()) return false;

                            List<WebElement> currentContainers = currentItems.get(itemIndex).findElements(
                                    descriptionContainerLocator);

                            return !currentContainers.isEmpty()
                                    && !currentContainers.get(0)
                                    .findElements(showLessLocator)
                                    .isEmpty();
                        });
            }

            // Re-fetch after clicking because Angular may update the DOM
            WebElement currentItem = driver.findElements(itemLocator).get(i);

            List<WebElement> currentContainers = currentItem.findElements(descriptionContainerLocator);

            String itemDescription = "";

            if (!currentContainers.isEmpty()) {

                List<WebElement> descriptionElements = currentContainers.get(0).findElements(descriptionTextLocator);

                if (!descriptionElements.isEmpty()) {
                    itemDescription = descriptionElements.get(0).getText().replaceAll("\\s+", " ")
                            .trim();
                }
            }

            itemDescriptions.put(itemName, itemDescription);
        }

        return itemDescriptions;
    }

    public Map<String, String> getItemDescription() {

        Map<String, String> itemDescriptions = new LinkedHashMap<>();

        List<WebElement> items = getDriver().findElements(By.cssSelector("[data-test='review-item-open-link']"));

        for (WebElement item : items) {

            String itemName = item.getText().trim();

            List<WebElement> descriptions = item.findElements(
                    By.xpath("following-sibling::p[1]//span/p"));

            String itemDescription = descriptions.isEmpty() ? "" : descriptions.get(0).getText().trim();

            itemDescriptions.put(itemName, itemDescription);
        }

        return itemDescriptions;
    }

    public List<String> expandPackageAndGetChildNames(String packageName) {

        WebDriver driver = getDriver();
        WebDriverWait wait =
                new WebDriverWait(driver, Duration.ofSeconds(5));

        By itemLocator = By.xpath(
                "//div[@data-test='review-item-open-link' " +
                        "and normalize-space(.)='" + packageName + "']"
        );

        WebElement item = driver.findElement(itemLocator);
        WebElement packageRow = item.findElement(
                By.xpath("./ancestor::li[1]")
        );

        // Get the expander belonging to this package's own row.
        List<WebElement> expanders = packageRow.findElements(
                By.xpath("./div//div[@data-test='review-item-expand-button']")
        );

        if (expanders.isEmpty()) {
            throw new NoSuchElementException(
                    "Expand button not found for package: " + packageName
            );
        }

        WebElement expander = expanders.get(0);
        String iconName = expander.findElement(By.cssSelector("svg"))
                .getAttribute("data-icon");

        // chevron-right means collapsed; chevron-down means expanded.
        if ("chevron-right".equals(iconName)) {
            expander.click();
        }

        // Wait until the package's nested items are displayed in the DOM.
        wait.until(d -> {
            WebElement currentItem = d.findElement(itemLocator);
            WebElement currentRow = currentItem.findElement(
                    By.xpath("./ancestor::li[1]")
            );

            return !currentRow.findElements(
                    By.xpath("./ul//div[@data-test='review-item-open-link']")
            ).isEmpty();
        });

        // Re-fetch after the Angular DOM update.
        item = driver.findElement(itemLocator);
        packageRow = item.findElement(By.xpath("./ancestor::li[1]"));

        List<WebElement> childItems = packageRow.findElements(
                By.xpath("./ul//div[@data-test='review-item-open-link']")
        );

        List<String> childNames = new ArrayList<>();

        for (WebElement child : childItems) {
            if (child.isDisplayed()) {
                childNames.add(child.getText().trim());
            }
        }

        return childNames;
    }

    public boolean areAllReviewItemsApproved(boolean expectedState) {

        By containerLocator = By.cssSelector("ul.w-100.overflow-auto");
        By itemsLocator = By.cssSelector("[data-test='review-item-open-link']");
        waitUntilVisible(itemsLocator);
        WebElement container = waitUntilVisible(containerLocator);
        List<WebElement> items = getDriver().findElements(itemsLocator);

        if (items.isEmpty()) {
            System.out.println("No review items found!");
            return false;
        }

        for (WebElement item : items) {
            WebElement row = item.findElement(By.xpath("./ancestor::li[1]"));
            ActionUtils.scrollWithinContainer(container, row);
            boolean currentState = !row.findElements(By.cssSelector(
                    ".check-icon-width > div:first-child " + "fa-icon.text-success svg[data-icon='check']")).isEmpty();

            if (currentState != expectedState) return false;
        }

        return true;
    }

    public void validateLegendHoverHighlight(String legendName) {

        By discussionChart = By.xpath("(//div[normalize-space()='Priority of Review Discussions'])[1]" +
                        "/following-sibling::div//div[@data-test='donut-chart']");

        WebElement container = getDriver().findElement(discussionChart);

        By legend = By.xpath(
                ".//*[contains(@class,'highcharts-legend-item')]//*[normalize-space(.)='" + legendName + "']");

        ActionUtils.mouseHover(container.findElement(legend));

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        String[] priorities = {"Low", "Medium", "High"};

        for (String priority : priorities) {

            By chartPart = By.cssSelector("[data-test='chart-node']" +
                    "[data-test-name='" + priority + "'][data-test-chart-type='donut']");

            if (priority.equals(legendName)) {

                wait.until(d -> getDriver().findElement(chartPart).getAttribute("class")
                        .contains("highcharts-point-hover"));

            } else {
                wait.until(d -> "0.2".equals(getDriver().findElement(chartPart)
                        .getAttribute("opacity")));

            }
        }
    }

    public Map<String, String> getSummaryPopupDetails() {

        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();

        WebElement popup = waitUntilVisible(By.cssSelector("app-information-popup .summary-tab-section"));

        Map<String, String> actual = new LinkedHashMap<>();

        actual.put("Tab", getText(popup, By.cssSelector(".nav-link.active")));

        actual.put("Days Left", getText(popup, By.cssSelector(".custom-badge-style")));

        actual.put("Status", getText(popup, By.cssSelector(".my-2 p:first-child span")));

        actual.put("Completion", getText(popup, By.cssSelector(".my-2 p:first-child em")));

        actual.put("Progress", String.format("%.2f",
                Double.parseDouble(Objects.requireNonNull(popup.findElement(By.cssSelector(
                        "ngb-progressbar[role='progressbar']")).getAttribute("aria-valuenow")))));

        actual.put("Reviewed", getText(popup, By.xpath(
                        ".//b[normalize-space()='My Status']/following-sibling::div[1]")));

        actual.put("Not Yet Reviewed", getText(popup, By.xpath(
                        ".//b[normalize-space()='My Status']/following-sibling::div[2]")));

        actual.put("Open", getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[1]")));

        actual.put("Closed", getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[2]")));

        actual.put("My Discussions", getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[3]")));

        return actual;
    }

    public Map<String, String> getApproverSummaryDetails() {

        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();

        WebElement popup = waitUntilVisible(By.cssSelector("app-information-popup .summary-tab-section"));

        Map<String, String> actual = new LinkedHashMap<>();

        actual.put("Tab", getText(popup, By.cssSelector(".nav-link.active")));

        actual.put("Days Left", getText(popup, By.cssSelector(".badge.rounded-pill")));

        actual.put("Status", getText(popup, By.cssSelector(".my-2 p:first-child span")));

        // Completion: 0% Completed -> 0
        String completionText = getText(popup, By.cssSelector(".my-2 p:first-child em"));

        actual.put("Completion", completionText.replace(" Completed", "").trim());

        // Progress bar: 0 -> 0.00
        String progressValue = popup.findElement(
                By.cssSelector("ngb-progressbar[role='progressbar']")).getAttribute("aria-valuenow");

        actual.put("Progress", String.format("%.2f", Double.parseDouble(progressValue)));

        // My status section
        actual.put("Approved",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='My status']/following-sibling::div[1]")));

        actual.put("Rejected",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='My status']/following-sibling::div[2]")));

        actual.put("Not Yet Approved/Rejected",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='My status']/following-sibling::div[3]")));

        // Discussions section
        actual.put("Open",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[1]")));

        actual.put("Closed",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[2]")));

        actual.put("My Discussions",
                getText(popup, By.xpath(
                        ".//b[normalize-space()='Discussions']/following-sibling::div[3]")));

        return actual;
    }

    private String getText(WebElement parent, By locator) {
        return parent.findElement(locator).getText().trim();
    }

    public void clickStatusOfReviewItemsColumnValue(String itemName, String columnName) {

        // Find the row matching the requested item name
        By rowLocator = By.xpath(
                "//tr[@data-test='review-status-item-row']" +
                        "[.//app-datatables-name//span[normalize-space()='" +
                        itemName + "']]");

        WebElement row = waitUntilVisible(rowLocator);

        if (columnName.equalsIgnoreCase("Name")) {

            WebElement target = row.findElement(
                    By.xpath(".//app-datatables-name//a"));
            ActionUtils.scroll(rowLocator);
            waitForClickable(target).click();
            return;

        }

        // Find the column position using its header text
        By headerLocator = By.xpath(
                "//table[@id='pn_id_3-table']//thead//th[" +
                        ".//*[normalize-space()='" + columnName + "']" +
                        " or normalize-space()='" + columnName + "']");

        WebElement header = getDriver().findElement(headerLocator);

        int columnIndex = getDriver().findElements(By.xpath("//table[@id='pn_id_3-table']//thead//th"))
                .indexOf(header) + 1;

        // Click the link in the matching row and column
        By valueLocator = By.xpath("./td[" + columnIndex + "]//app-datatables-cell-content-link//a");

        WebElement value = row.findElement(valueLocator);

        ActionUtils.scroll(rowLocator);
        waitForClickable(value).click();
    }

    public void clickStatusOfContributorsColumnValue(String contributorName, String columnName) {

        // Find the row matching the requested item name
        By rowLocator = By.xpath(
                "//tr[@data-test='review-status-contributor-row']" +
                        "[.//app-datatables-name//span[normalize-space()='" +
                        contributorName + "']]");

        WebElement row = waitUntilVisible(rowLocator);

        if (columnName.equalsIgnoreCase("Name")) {

            WebElement target = row.findElement(
                    By.xpath(".//app-datatables-name//a"));
            ActionUtils.scroll(rowLocator);
            waitForClickable(target).click();
            return;

        }

        // Find the column position using its header text
        By headerLocator = By.xpath(
                "//table//thead//th[" +
                        ".//*[normalize-space()='" + columnName + "']" +
                        " or normalize-space()='" + columnName + "']");

        WebElement header = getDriver().findElement(headerLocator);

        int columnIndex = getDriver().findElements(By.xpath("//table//thead//th")).indexOf(header) + 1;

        // Click the link in the matching row and column
        By valueLocator = By.xpath("./td[" + columnIndex + "]//app-datatables-cell-content-link//a");

        WebElement value = row.findElement(valueLocator);

        ActionUtils.scroll(rowLocator);
        waitForClickable(value).click();
    }

    public By getDateFieldLocator(String dateField) {
        return switch (dateField) {
            case "Review Start" -> By.cssSelector("input[data-test='review-step1-start-datepicker']");
            case "Review End" -> By.cssSelector("input[data-test='review-step1-end-datepicker']");
            case "Approval Start" -> By.cssSelector("input[data-test='review-step1-approvestart-datepicker']");
            case "Approval End" -> By.cssSelector("input[data-test='review-step1-approveend-datepicker']");
            default -> throw new IllegalArgumentException("Unsupported date field: " + dateField);
        };
    }
}