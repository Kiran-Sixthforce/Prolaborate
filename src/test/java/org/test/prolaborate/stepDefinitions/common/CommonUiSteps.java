package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.ParameterType;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.jsoup.Jsoup;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.core.driver.DriverFactory;
import prolaborate.pages.components.Card;
import prolaborate.pages.components.Dropdown;
import prolaborate.pages.components.RadioButton;
import prolaborate.pages.components.Toggle;
import prolaborate.utils.*;

import java.awt.*;
import java.awt.datatransfer.DataFlavor;
import java.awt.datatransfer.UnsupportedFlavorException;
import java.io.IOException;
import java.time.Duration;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.*;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.base.BaseClass.getUrl;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.ClickUtils.*;
import static prolaborate.utils.WaitUtils.*;

public class CommonUiSteps extends BaseSteps {
    public static String selectedArtifactText;
    public static String copiedURl;

    public static LocalDate selectedFromDate;
    public static LocalDate selectedToDate;

    private String getToggleId(String toggleName) {

        Toggle toggle = Toggle.fromDisplayName(toggleName);

        for (String id : toggle.getIds()) {

            List<WebElement> elements =
                    getDriver().findElements(By.id(id));

            for (WebElement element : elements) {
                if (element.isDisplayed()) {
                    return id;
                }
            }
        }

        throw new NoSuchElementException(
                "Toggle not found in the current UI: "
                        + toggle.getDisplayName()
                        + ". Checked IDs: " + toggle.getIds());
    }

    @ParameterType(".+")
    public Dropdown dropdown(String value) {
        return Arrays.stream(Dropdown.values())
                .filter(type -> type.getUiValue().equalsIgnoreCase(value.trim()))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Invalid dropdown name: " + value));
    }

    @ParameterType(".+")
    public RadioButton radioButton(String name) {
        return RadioButton.fromDisplayName(name);
    }

    private By getLegacyDropdownLocator(Dropdown type) {
        return switch (type) {
            case MFA, CHANGE_STATUS, SHARE, CHART_SETTINGS -> By.xpath(
                    "//a[.//span[normalize-space()='" + type.getUiValue() + "']]");
            case WIDGET_FILTER -> By.xpath(
                    "(//div[text()=' View ']/following-sibling::div//ng-select//span"
                            + "[@class='ng-arrow-wrapper'])[1]");
            case DASHBOARD_FILTER -> By.xpath(
                    "//div[contains(@class,'dashboard-common-filter')]"
                            + "//span[@class='ng-arrow-wrapper']");
            default -> {
                String label = type.getUiValue();

                yield By.xpath("//label[.//span[normalize-space()='" + label + "'] or " +
                        "normalize-space()='" + label + "']//following::span[@class='ng-arrow-wrapper'][1]");
            }
        };
    }

    private void openVisibleShareLinkTypeDropdown() {

        List<WebElement> dropdowns = new WebDriverWait(getDriver(), Duration.ofSeconds(10))
                .until(driver -> driver.findElements(By.xpath("//app-share-form//ng-select")));

        WebElement visibleDropdown = dropdowns.stream()
                .filter(WebElement::isDisplayed)
                .findFirst()
                .orElseThrow(() -> new RuntimeException(
                        "No visible share link type dropdown found"));

        ((JavascriptExecutor) getDriver()).executeScript("arguments[0].scrollIntoView({block:'center'});",
                visibleDropdown);

        waitForClickable(visibleDropdown).click();
    }

    private By getDropdownLocator(Dropdown type) {

        if (type.hasDataTest()) {
            return By.cssSelector(
                    "[data-test='" + type.getDataTest() + "'] .ng-arrow-wrapper"
            );
        }

        return getLegacyDropdownLocator(type);
    }

    @And("User open {dropdown} dropdown")
    public void userOpenDropdown(Dropdown type) {

        waitForAppReady();
        waitForCommonLoader();

        if (type == Dropdown.SHARE_LINK_TYPE) {
            openVisibleShareLinkTypeDropdown();
            return;
        }

        By locator = getDropdownLocator(type);

        scroll(locator);
        waitForClickable(locator).click();
    }

    @And("User select {radioButton} radio button")
    public void updateRadioButton(@NonNull RadioButton radioButton) {

        waitForCommonLoader();

        By locator;

        if (radioButton.hasId()) {
            locator = By.id(radioButton.getId());
        } else if (radioButton.hasDataTest()) {
            locator = By.cssSelector("[data-test='" + radioButton.getDataTest() + "']");
        } else {
            throw new IllegalArgumentException(
                    "No ID or data-test configured for radio button: " + radioButton);
        }

        waitForClickable(locator).click();
    }

    @And("User click the {string} card")
    public void userClickTheCard(String cardName) {
        Card card = Card.fromDisplayName(cardName);
        waitForClickable(By.cssSelector("[data-test='" + card.getDataTest() + "']")).click();
    }

    public static void selectFromDropdown(String optionText) {
        selectFromNgSelect(optionText);
    }

    private static void selectFromNgSelect(String optionText) {

        getDriver().manage().timeouts().implicitlyWait(Duration.ZERO);

        try {
            JavascriptExecutor js = (JavascriptExecutor) getDriver();

            WebElement panel = waitUntilVisible(By.cssSelector("ng-dropdown-panel.ng-dropdown-panel"));

            WebElement container = panel.findElement(By.cssSelector(".scroll-host, .scrollable-content"));

            long lastScrollTop = -1;

            for (int i = 0; i < 12; i++) {

                List<WebElement> options = panel.findElements(By.cssSelector(".ng-option"));

                for (WebElement opt : options) {

                    if (opt.getText().trim().equalsIgnoreCase(optionText.trim())) {

                        js.executeScript("arguments[0].scrollIntoView({block:'center'});", opt);

                        js.executeScript("arguments[0].click();", opt);

                        return;
                    }
                }

                js.executeScript("arguments[0].scrollTop += 220;", container);

                Thread.sleep(70);

                long newScrollTop = ((Number) js.executeScript("return arguments[0].scrollTop;", container)).longValue();

                if (newScrollTop == lastScrollTop) break;

                lastScrollTop = newScrollTop;
            }

            throw new NoSuchElementException("Option not found: " + optionText);

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Interrupted while selecting: " + optionText, e);
        }
    }

    private void selectFromBootstrapDropdown(String optionText) {

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        WebElement option = wait.until(ExpectedConditions.elementToBeClickable(
                By.xpath("//div[contains(@class,'dropdown-menu') and contains(@class,'show')]//*[text()[normalize-space()='" + optionText + "']]")));

        option.click();
    }

    private boolean isNgSelectDropdownPresent() {
        return !getDriver().findElements(
                By.cssSelector("ng-dropdown-panel.ng-dropdown-panel")
        ).isEmpty();
    }

    private boolean isBootstrapDropdownPresent() {
        return !getDriver().findElements(
                By.cssSelector(".dropdown-menu.show")
        ).isEmpty();
    }

    private void selectFromPrimeMultiSelect(String optionText) {

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(10));

        By panelLocator = By.cssSelector(
                ".customized-multiselect-panel.p-multiselect-overlay"
        );

        WebElement panel = wait.until(
                ExpectedConditions.visibilityOfElementLocated(panelLocator)
        );

        List<WebElement> options = panel.findElements(
                By.cssSelector("li.p-multiselect-option[role='option']")
        );

        WebElement targetOption = options.stream()
                .filter(option -> optionText.equals(
                        option.getAttribute("aria-label")
                ))
                .findFirst()
                .orElseThrow(() -> new NoSuchElementException(
                        "Dropdown option not found: " + optionText
                ));

        wait.until(ExpectedConditions.visibilityOf(targetOption));

            wait.until(ExpectedConditions.elementToBeClickable(targetOption));
            targetOption.click();
    }

    private boolean isPrimeMultiSelectPresent() {

        return getDriver().findElements(
                By.cssSelector(".customized-multiselect-panel.p-multiselect-overlay")

        ).stream().anyMatch(WebElement::isDisplayed);
    }

    @And("User (select|unselect) from dropdown \"([^\"]*)\"$")
    public void userSelectFromDropdown(String action, String optionText) {
        waitForAppReady();

        System.out.println("User is : " + action);
        System.out.println("START dropdown: " + optionText);

        if (isNgSelectDropdownPresent()) {
            System.out.println("NG Select detected");

            selectFromNgSelect(optionText);

        } else if (isBootstrapDropdownPresent()) {
            System.out.println("Bootstrap dropdown detected");

            selectFromBootstrapDropdown(optionText);

        } else if (isPrimeMultiSelectPresent()) {
            selectFromPrimeMultiSelect(optionText);
        } else {
            throw new IllegalStateException("No supported dropdown is open");
        }
    }

    @And("User click {string} link")
    public void userClickLink(String linkName) {
        waitForAppReady();
        By locator = By.linkText(linkName);
        WaitUtils.waitForClickable(locator).click();
    }

    @And("^User click \"([^\"]*)\" (button|icon|notification)$")
    public void userClickButton(String buttonName, String action) {

        int retry = 0;

        while (retry < 3) {
            try {
                waitForAppReady();
                waitForCommonLoader();

                // ---------- Special cases ----------
                if (buttonName.equalsIgnoreCase("CopyIcon")) {
                    clickFirstVisible(
                            By.xpath("//*[@id='copyCode' or @aria-label='Copy Link']"), buttonName);
                    return;
                }
                if (buttonName.equalsIgnoreCase("Add New")) {
                    clickFirstVisible(
                            By.xpath("//a[contains(@class,'dropdown-item')]" +
                                    "//span[normalize-space()='Add New']"),
                            buttonName);
                    return;
                }
                if (buttonName.equalsIgnoreCase("Add Widget") && action.equals("icon")) {
                    clickFirstVisible(By.xpath(
                            "//app-button-theme-circle-floating-more" +
                                    "//a[@aria-label='Dropdown menu']"), buttonName);
                    return;
                }

                if (buttonName.equalsIgnoreCase("Add Form Designer Group")&&action.equals("icon")) {
                    clickFirstVisible(By.cssSelector(
                            "button[data-test='mdgprofile-designer-addgroup-button']"), buttonName);
                    return;
                }

                // ---------- Generic locator ----------
                By locator = buildLocator(buttonName, action);

                WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

                List<WebElement> elements =
                        wait.until(ExpectedConditions.presenceOfAllElementsLocatedBy(locator));

                WebElement target = elements.stream()
                        .filter(WebElement::isDisplayed)
                        .findFirst()
                        .orElseThrow(() ->
                                new RuntimeException("No visible element found for: " + buttonName)
                        );

                scroll(target);

                // ---------- HARD STOP: disabled ----------
                if (isDisabled(target)) {
                    throw new RuntimeException("Attempted to click disabled control: " + buttonName);
                }

                wait.until(ExpectedConditions.elementToBeClickable(target));

                clickIfEnabled(target, buttonName);

                System.out.println("Clicked " + action + ": " + buttonName);

                waitForAppReady();
                return;

            } catch (StaleElementReferenceException e) {
                retry++;
                System.out.println(
                        "Stale element detected for '" + buttonName + "', retrying... (" + retry + ")");
            }
        }

        throw new RuntimeException("Failed to click button after retries: " + buttonName);
    }

    @And("User do keyboard action {string}")
    public void userDoKeyboardAction(@NonNull String actionType) {

        Actions act = new Actions(getDriver());

        Map<String, Keys> keyMap = new HashMap<>();
        keyMap.put("SPACE", Keys.SPACE);
        keyMap.put("ENTER", Keys.ENTER);
        keyMap.put("F5", Keys.F5);
        keyMap.put("TAB", Keys.TAB);
        keyMap.put("ESC", Keys.ESCAPE);
        keyMap.put("BACKSPACE", Keys.BACK_SPACE);
        keyMap.put("DELETE", Keys.DELETE);
        keyMap.put("ARROW_DOWN", Keys.ARROW_DOWN);
        keyMap.put("ARROW_UP", Keys.ARROW_UP);

        Keys key = keyMap.get(actionType.toUpperCase());

        if (key == null) {
            throw new IllegalArgumentException("Unsupported key action: " + actionType);
        }

        act.sendKeys(key).perform();
        System.out.println(actionType + " key pressed");
    }

    @And("^User click \"([^\"]*)\" in model window$")
    public void userClickInModelWindow(String elementText) {
        waitForAppReady();
        waitForLoaderWithin(By.cssSelector("ngb-modal-window"));
        waitUntilVisible(By.xpath("//ngb-modal-window//span[normalize-space()='" + elementText + "']")).click();
    }

    @And("User click {string} in breadcrumbs")
    public void userClickInBreadcrumbs(String buttonName) {
        waitForAppReady();
        waitForCommonLoader();
        By xpath = By.xpath("//app-breadcrumbs//a[normalize-space()='" + buttonName + "']");
        By pbAlert = By.xpath("//ngb-alert");
        waitForInvisibility(pbAlert);
        waitForClickable(xpath).click();
    }

    @And("^User performs browser action (Refresh|Back|Forward)$")
    public void userPerformsBrowserAction(@NonNull String action) {

        switch (action.toLowerCase()) {

            case "refresh":
                getDriver().navigate().refresh();
                break;

            case "back":
                getDriver().navigate().back();
                break;

            case "forward":
                getDriver().navigate().forward();
                break;

            default:
                throw new IllegalArgumentException("Unsupported browser action: " + action);
        }

        waitForAppReady();
        waitForCommonLoader();
    }

    @When("User enter {string} into {string}")
    public void userEnterInto(String inputText, String fieldName) {

        waitForAppReady();

        By locator = By.xpath("//label[normalize-space(.)='" + fieldName + "']" +
                        "//following::*[self::input or self::textarea][1]");
        waitUntilVisible(locator);

        WebElement inputField = waitForClickable(locator);

        inputField.clear();

        System.out.println("Input text: [" + inputText + "]");
        System.out.println("Value after clear: [" + inputField.getAttribute("value") + "]");

        if (!inputText.isEmpty()) {
            inputField.sendKeys(inputText);
        }

        ((JavascriptExecutor) getDriver()).executeScript(
                "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));" +
                        "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));" +
                        "arguments[0].blur();",
                inputField
        );
    }

    @And("Close Configure window")
    public void closeConfigureWindow() {
        waitUntilVisible(By.xpath("//ngb-modal-window//button[contains(@class,'btn-close')]")).click();
    }

    @And("User select {string} from repository browser")
    public void userSelectFromRepositoryBrowser(String artifactName) {
        sleep();
        if (getTitle().equals("Dashboard - Prolaborate - Start Here | Prolaborate") || getTitle().equals("My Diagrams | Prolaborate")) {
            String repositoryBrowserContainer = getDriver().findElement(By.xpath("//div[contains(@class,'browser-container')]")).getAttribute("class");
            assert repositoryBrowserContainer != null;
            if (repositoryBrowserContainer.contains("invisible")) {
                getDriver().findElement(By.xpath("//button[@aria-label='Toggle Repository Browser']")).click();
            }
        }
        selectedArtifactText = artifactName;
        getDriver().findElement(By.xpath("//div[contains(@class,'repo-browser-body')]//li[@aria-label='" + artifactName + "']/div | //li[@aria-label='" + artifactName + "']/div")).click();
    }

    @When("^User click on Header (Profile|Notification) icon$")
    public void userClickOnHeaderIcons(String action) {

        switch (action) {
            case "Profile" -> topNavigationBar().clickProfileIcon();
            case "Notification" -> topNavigationBar().openNotificationPanel();
        }
    }

    @And("Invite user via email")
    public void inviteUserViaEmail() throws IOException {
        waitForAppReady();
        waitForCommonLoader();

        MailUtil.deleteAllMails();

        waitUntilVisible(By.xpath("//label[normalize-space()='Enter Email ID(s) *' " +
                "or normalize-space()='Enter Email ID *']/following::input[1]"))
                .sendKeys("test@prolaborate.local", Keys.ENTER);

        getDriver().findElement(By.xpath("//button[normalize-space()='Invite' " +
                "or normalize-space()='Invite & Add as Approver' " +
                "or normalize-space()='Invite & Add as Reviewer']")).click();
    }

    @When("User enter invite email {string}")
    public void userEntersInviteEmail(String email) {

        By emailInput = By.xpath(
                "//label[normalize-space()='Enter Email ID(s) *' "
                        + "or normalize-space()='Enter Email ID *']"
                        + "/following::input[1]"
        );

        waitUntilVisible(emailInput).sendKeys(email);
    }

    @And("Get the invite link from mail")
    public void getTheInviteLinkFromMail() throws Exception {
        sleep(3000);

        String inviteLink = MailUtil.getInviteLink();

        if (inviteLink == null || inviteLink.isEmpty()) {
            throw new RuntimeException("CRITICAL ERROR: invite link was not found in Mailpit. " +
                    "Check if the email was actually sent and if Mailpit is running at http://localhost:8025");
        }
        System.out.println("Invite Link: " + inviteLink);
        getDriver().get(inviteLink);

    }

    @And("Fill the prolaborate registration")
    public void fillTheProlaborateRegistration() {

        By registrationFormHeader = By.xpath("//h4[contains(text(),'Prolaborate Registration')]");

        waitUntilVisible(registrationFormHeader);

        List<WebElement> inputs = getDriver().findElements(
                By.xpath("//h4[contains(text(),'Prolaborate Registration')]/following::input")
        );

        inputs.get(0).sendKeys("Signup");
        inputs.get(1).sendKeys("user");
        inputs.get(2).sendKeys("Welcome@1234");
        inputs.get(3).sendKeys("Welcome@1234");

        getDriver().findElement(By.xpath("//span[text()='Update']")).click();
        waitForCommonLoader();
    }

    @And("User navigate get {string}")
    public void userNavigateGet(String url) {
        getDriver().get(url);
        sleep();
    }

    @And("Copy current URL")
    public void copyCurrentURL() {
        sleep();
        copiedURl = getUrl();
        System.out.println(copiedURl);
    }

    @And("User navigate to copied URL")
    public void userNavigateToCopiedURL() {
        if (copiedURl == null || copiedURl.isBlank()) {
            throw new IllegalStateException("Copied URL is empty. Ensure 'Copy current URL' step ran successfully.");
        }
        getDriver().get(copiedURl);
    }

    @And("Get copy url link")
    public void getCopyUrlLink() throws IOException, UnsupportedFlavorException {

//        waitForAppReady(); // This line is commented by Saravanan for the issue which is come run the test whole but it not come during the test run individually

        String url = (String) Toolkit.getDefaultToolkit()
                .getSystemClipboard()
                .getData(DataFlavor.stringFlavor);
        System.out.println("Copied text - " + url);
        getDriver().get(url);
        waitForAppReady();
        waitForCommonLoader();
    }

    @And("^User select checkbox of \"([^\"]*)\" in table$")
    public void userSelectCheckboxOf(String string) {
        waitForAppReady();
        waitForCommonLoader();

        String text = string.equals("testuser")
                ? ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") : string;


        // Search and select checkbox on the current page.
        if (selectCheckboxForMatchingRow(text)) {
            return;
        }

        // If item is not in the first page, navigate through paginator pages.
        int guard = 0;

        while (goToNextTablePage() && guard++ < 100) {

            if (selectCheckboxForMatchingRow(text)) {
                return;
            }
        }

        throw new NoSuchElementException(
                "Expected name '" + text + "' is not available in table across paginated pages."
        );
    }

    private boolean selectCheckboxForMatchingRow(String expectedName) {

        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));

        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);

        // Use the visible modal as the search context; otherwise use the page
        WebElement searchContext = isModalDisplayed
                ? modals.stream()
                .filter(WebElement::isDisplayed)
                .findAny().orElseThrow()
                : getDriver().findElement(By.tagName("body"));

        // Find rows only within the selected search context
        List<WebElement> rows = searchContext.findElements(
                By.xpath(".//tbody//tr")
        );

        for (int row = 1; row <= rows.size(); row++) {

            By nameLocator = By.xpath(
                    ".//tbody//tr[" + row + "]//td[.//span[normalize-space()='" + expectedName + "']]"
            );

            List<WebElement> nameCells = searchContext.findElements(nameLocator);

            if (nameCells.isEmpty()) {
                continue;
            }

            By checkboxLocator = By.xpath(
                    ".//tbody//tr[" + row + "]//td[.//span[normalize-space()='" + expectedName + "']]" +
                            "/preceding-sibling::td[1]//p-tablecheckbox"
            );

            WebElement checkbox = waitForClickable(
                    searchContext.findElement(checkboxLocator)
            );

            scroll(checkbox);
            checkbox.click();

            return true;
        }

        return false;
    }

    @And("User close Pop Up model window")
    public void userClosePopUpModelWindow() {
        getDriver().findElement(By.xpath("//ngb-modal-window//button[contains(@class,'close')]")).click();
    }

    @And("User click filter icon of (Status|Group Name|Associated Repositories) column$")
    public void userClickFilterIconOfColumn(String action) {
        waitForAppReady();
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//th//span[text()='" + action + "']/following-sibling::div")).click();
    }

    @And("^User click (AssociatedRepositories|RepositoryMembership|Action) (edit|view|Eye) icon of \"([^\"]*)\" (Group|User|Artifact)$")
    public void userClickEditIconOf(String columnHeader, String buttonName, String entityName, String action2) {
        sleep();
        waitForCommonLoader();

        // Check whether a visible modal is available
        List<WebElement> modals = getDriver().findElements(By.xpath("//ngb-modal-window"));

        boolean isModalDisplayed = modals.stream().anyMatch(WebElement::isDisplayed);

        // Use the visible modal as the search context; otherwise use the page
        WebElement searchContext = isModalDisplayed
                ? modals.stream()
                .filter(WebElement::isDisplayed)
                .findAny().orElseThrow()
                : getDriver().findElement(By.tagName("body"));

        String uiLabel = columnHeader.replaceAll("([a-z])([A-Z])", "$1 $2");
        System.out.println("Clicking " + uiLabel + " " + buttonName + " of " + entityName + " " + action2);

        int columnIndex = TableUtil.getColumnIndex(uiLabel);

        By rowLocator = By.xpath(".//tbody//tr[td//span[normalize-space()='" + entityName + "']]");

        WebElement row = searchContext.findElement(rowLocator);

        // Find and click the corresponding icon
        By iconLocator = By.xpath("./td[" + columnIndex + "]//fa-icon");

        WebElement icon = row.findElement(iconLocator);

        scroll(icon);
        waitForClickable(icon).click();
    }

    @And("^User (enable|disable) the \"([^\"]*)\" toggle$")
    public void updateToggle(String action, String toggleName) {

        waitForAppReady();
        waitForCommonLoader();

        String toggleId = getToggleId(toggleName);
        boolean shouldEnable = action.equalsIgnoreCase("enable");

        WebElement toggle = waitUntilVisible(By.id(toggleId));

        boolean isSelected = toggle.isSelected();

        if (shouldEnable != isSelected) {
            waitForClickable(By.id(toggleId)).click();
        }
    }

    @And("User select start date {string}")
    public void userSelectStartDate(String date) {
        sleep();
        getDriver().findElement(By.xpath("//input[@placeholder='Start Date']")).click();
        String[] split = date.split("/");
        String day = split[0];
        String month = split[1];
        String year = split[2];
        Select yearSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select year']"))); // year select
        yearSelect.selectByVisibleText(year);
        Select monthSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select month']"))); // month select
        monthSelect.selectByVisibleText(month);
        getDriver().findElement(By.xpath("//div[contains(@aria-label,'" + month + "')]/div[text()='" + day + "']")).click();
    }

    @And("User select end date {string}")
    public void userSelectEndDate(String date) {
        sleep();
        getDriver().findElement(By.xpath("//input[@placeholder='End Date']")).click();
        String[] split = date.split("/");
        String day = split[0];
        String month = split[1];
        String year = split[2];
        Select yearSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select year']"))); // year select
        yearSelect.selectByVisibleText(year);
        Select monthSelect = new Select(getDriver().findElement(By.xpath("//select[@title='Select month']"))); // month select
        monthSelect.selectByVisibleText(month);
        getDriver().findElement(By.xpath("//div[contains(@aria-label,'" + month + "')]/div[text()='" + day + "']")).click();
    }

    @And("User open top menu {string}")
    public void userOpenTopMenu(String menuName) {
        waitForAppReady();
        waitForCommonLoader();
        topNavigationBar().openTopMenu(menuName);
    }

    @And("User click top menu {string}")
    public void userClickInTopMenu(String ariaLabel) {
        waitForAppReady();
        waitForCommonLoader();
        topNavigationBar().clickTopMenuItem(ariaLabel);
    }

    /**
     * @param string  Dashboard/user/userGroup Name
     * @param buttonName button name in Actions column
     * @param row in which table
     */
    @And("^User click (Edit|Delete|Copy|More|Remove|FormDesigner|View) on action column of \"([^\"]*)\" (User|Group|ACP|Repository|MDG|Profile|ReportConfiguration|Dashboards|Survey|StereotypeProfile|CustomProperties)$")
    public void userClickOnActionColumnOf(String buttonName, @NonNull String string, @NonNull String row) {
        waitForAppReady();
        waitForCommonLoader();
        if (!row.equals("MDG") && !row.equals("ACP")) {
            buttonName = buttonName.replaceAll("(?<!^)([A-Z])", " $1");
            row = row.replaceAll("(?<!^)([A-Z])", " $1");
        }

        String text = string.equals("testuser")
                ? ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname")
                : string;

        int actions = TableUtil.getColumnIndex("Actions");

        int headerIndexForName = -1;
        switch (row) {
            case "User" -> headerIndexForName = TableUtil.getColumnIndex("User Name");
            case "Group" -> headerIndexForName = TableUtil.getColumnIndex("Group Name");
            case "ACP", "Profile" -> headerIndexForName = TableUtil.getColumnIndex("Profile Name");
            case "Repository" -> headerIndexForName = TableUtil.getColumnIndex("Repository Name");
            case "MDG" -> headerIndexForName = TableUtil.getColumnIndex("Modeling Language Name");
            case "Report Configuration" -> headerIndexForName = TableUtil.getColumnIndex("Name");
            case "Dashboards" -> headerIndexForName = TableUtil.getColumnIndex("Dashboard Name");
            case "Survey" -> headerIndexForName = TableUtil.getColumnIndex("Survey Name");
            case "Stereotype Profile" -> headerIndexForName = TableUtil.getColumnIndex("Stereotype Name");
            case "Custom Properties" -> headerIndexForName = TableUtil.getColumnIndex("Property Name");
        }
        if (headerIndexForName <= 0) {
            throw new IllegalStateException("Name column is not available for table type: " + row);
        }

        if (clickActionForMatchingRow(text, buttonName, headerIndexForName, actions)) {
            return;
        }

        // If item is not in the first page, navigate through paginator pages and search.
        int guard = 0;
        while (goToNextTablePage() && guard++ < 100) {
            if (clickActionForMatchingRow(text, buttonName, headerIndexForName, actions)) {
                return;
            }
        }

        throw new NoSuchElementException(
                "Expected name '" + text + "' is not available in table '" + row + "' across paginated pages."
        );
    }

    private boolean clickActionForMatchingRow(String expectedName, String actionName, int nameColumnIndex, int actionColumnIndex) {

        List<WebElement> rows = getDriver().findElements(By.xpath("//tbody//tr"));
        for (int row = 1; row <= rows.size(); row++) {
            List<WebElement> nameCells = getDriver().findElements(By.xpath("//tbody//tr[" + row + "]//td[" + nameColumnIndex + "]"));
            if (nameCells.isEmpty()) {
                continue;
            }

            String actualName = nameCells.get(0).getText().trim();
            if (!actualName.equalsIgnoreCase(expectedName.trim())) {
                continue;
            }

            By actionLocator = By.xpath(
                    "//tbody//tr[" + row + "]//td[" + actionColumnIndex + "]" +
                            "//*[self::span or self::a or self::button][normalize-space()='" + actionName + "']"
            );
            waitForClickable(actionLocator).click();
            return true;
        }
        return false;
    }

    private boolean goToNextTablePage() {
        List<WebElement> nextButtons = getDriver().findElements(By.xpath(
                "//p-paginator//button[contains(@class,'p-paginator-next')] | " +
                        "//button[@aria-label='Next Page']"
        ));

        WebElement next = null;
        for (WebElement button : nextButtons) {
            if (button.isDisplayed()) {
                next = button;
                break;
            }
        }

        if (next == null) {
            return false;
        }

        String classes = next.getAttribute("class");
        boolean disabled = !next.isEnabled() || (classes != null && classes.contains("p-disabled"));
        if (disabled) {
            return false;
        }

        next.click();
        waitForCommonLoader();
        return true;
    }

    @And("User click {string} in data table")
    public void userClickInDataTable(String tableValue) {
        waitForCommonLoader();
        getDriver().findElement(By.xpath("//app-datatables-name//a[.='" + tableValue + "']")).click();
    }

    @And("Sign out the user")
    public void signOutTheUser() {
        waitForCommonLoader();
        By userIcon = By.xpath("//img[contains(@class,'user-icon')]");
        By signOut = By.xpath("//a[normalize-space()='Sign Out' or @id='logout-btn']");
        By loginButton = By.xpath("//button[normalize-space()='SIGN IN']");

        waitForClickable(userIcon).click();
        waitUntilVisible(signOut);
        waitForCommonLoader();
        waitForClickable(signOut).click();
        waitUntilVisible(loginButton);
        assertTrue(getDriver().findElement(loginButton).isDisplayed(), "Logout failed: Login button not visible");

        System.out.println("User successfully logged out");
    }

    /**
     * @param getURL Copied URL or any url want
     */
    @And("User navigate to incognito browser and get {string}")
    public void userNavigateToIncognitoBrowserAndGet(String getURL) throws IOException, UnsupportedFlavorException {
        String url = getURL.equals("CopiedURL") ? (String) Toolkit.getDefaultToolkit().getSystemClipboard().getData(DataFlavor.stringFlavor) : getURL;

        DriverFactory.launchIncognito("chrome", url);

        waitForAppReady();
        System.out.println("Incognito URL loaded: " + getDriver().getCurrentUrl());
    }

    @And("User click application back button")
    public void userClickApplicationBackButton() {
        waitForCommonLoader();
        topNavigationBar().clickTopNavigationBarBackButton();
    }

    @And("^Switch to (incognito|normal) window$")
    public void switchToIncognitoWindow(String type) {
        DriverFactory.switchTo(type);
        WebDriver driver = getDriver();
        waitForAppReady();
        initPage();
        waitForCommonLoader();
        System.out.println("Context switched to " + type + ". Current URL: " + driver.getCurrentUrl());

    }

    @And("Switch to window {int}")
    public void switchToWindow(int windowNumber) {
        WebDriver driver = getDriver();
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

        // 1. Wait until the expected number of windows actually exists
        wait.until(d -> d.getWindowHandles().size() >= windowNumber);

        ArrayList<String> windows = new ArrayList<>(driver.getWindowHandles());
        int index = windowNumber - 1;

        // 2. Perform the switch
        driver.switchTo().window(windows.get(index));

        // 3. CRITICAL: Re-initialize the DOM state for the new window context
        waitForAppReady();
        WaitUtils.waitForCommonLoader();

        System.out.println("Switched to window index: " + index + " | Title: " + driver.getTitle());
    }

    @When("User click prolaborate header")
    public void user_click_prolaborate_header() {
        waitForAppReady();
        topNavigationBar().clickHeaderLogo();
    }

    @When("User click Home Button")
    public void user_click_home_button() {
        WaitUtils.waitForCommonLoader();
        topNavigationBar().clickHomeButton();
    }

    @And("Login as {string}")
    public void loginAs(String user) {

        switch (user) {
            case "Admin" -> loginPage().login("admin@prolaborate.com", "Welcome@1234");
            case "inviteUser" -> loginPage().login("test@prolaborate.local", "Welcome@1234");
            case "AD user" -> loginPage().login("Autotestuser", "Welcome@1234");
            case "AD groupuser" -> loginPage().login("Autotestgroupuser", "Welcome@1234");
            case "testuser" -> loginPage().login("testuser@mail.com", "Welcome@1234");
            case "SAML User" -> {
                getDriver().findElement(By.xpath("//a[text()='LOG IN WITH SSO']")).click();
                sleep();
                getDriver().findElement(By.name("identifier")).clear();
                getDriver().findElement(By.name("identifier")).sendKeys("kiran.elangovan@6thforce.com");
                getDriver().findElement(By.xpath("//input[@type='submit']")).click();
                sleep();
                waitForAppReady();
                waitForCommonLoader();
                getDriver().findElement(By.xpath("//input[@type='password']")).sendKeys("Welcome@1234");
                getDriver().findElement(By.xpath("//input[@type='submit']")).click();

            }
            default -> loginPage().login(user, "Welcome@1234");

        }
    }

    @And("User close {string} window")
    public void userCloseWindow(String windowName) {
        getDriver().findElement(By.xpath("//*[text()='" + windowName + "']/following-sibling::button[contains(@class,'close')]")).click();
    }

    @And("Set password to the user")
    public void setPasswordToTheUser() {
        sleep();
        getDriver().findElement(By.id("Password")).sendKeys(ConfigReader.get("user.password"));// new passwaord
        getDriver().findElement(By.id("ConfirmPassword")).sendKeys(ConfigReader.get("user.password"));// confirm password
        getDriver().findElement(By.xpath("//button[text()='Save Password']")).click();

    }

    @And("User selects checkbox for {string} in the table")
    public void userSelectsCheckboxForInTheTable(String name) {
        waitForAppReady();
//        By xpath = By.xpath("//tr[.//a[normalize-space()='" + name + "']]//div[contains(@class,'p-checkbox-box')]");
        By xpath = By.xpath("//tr[.//a[normalize-space()='" + name + "']]//p-checkbox");
        waitForClickable(xpath).click();
    }

    @Then("PB Alert message {string} should be displayed")
    public void pb_alert_message_should_be_displayed(String expectedMessage) {

        String alert = waitUntilVisible(By.xpath("//ngb-alert | //div[contains(@class,'alert-success') and contains(@class,'myalert')]//p")).getText().trim();

        assertEquals(alert, expectedMessage, "Unexpected alert message");
    }

    @When("User open {string} from the {string} table")
    public void userOpensRecordFromTable(String recordName, String tableName) {
        waitForAppReady();
        waitForCommonLoader();
        waitForClickable(By.xpath("//table//tbody//a[.//span[normalize-space()='" + recordName + "']]")).click();
    }

    @When("User select {string} tab")
    public void userSelectTab(String tabName) {
        waitForClickable(By.xpath("//a[@role='tab' and normalize-space()='" + tabName + "']")).click();
    }

    @Then("{string} should not exist in table {string} column {int}")
    public void verifyItemNotPresent(String values, String tableName, int columnNo) {

        waitForCommonLoader();

        List<String> actualValues = TableUtil.getColumnValues(tableName, columnNo);

        for (String expected : values.split(",")) {
            assertFalse(
                    actualValues.contains(expected.trim()),
                    "'" + expected + "' is still present in table '" + tableName + "'"
            );
        }
    }

    @Then("{string} button should not be visible")
    public void buttonShouldNotBeVisible(String buttonName) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> buttons = getDriver().findElements(By.xpath(
                "//button[normalize-space()='" + buttonName + "']"));

        boolean isVisible = buttons.stream().anyMatch(WebElement::isDisplayed);

        assertFalse(isVisible,
                "Button '" + buttonName + "' is visible \n ---> TestCase Fail");
    }

    @Then("{string} button should be visible")
    public void buttonShouldBeVisible(String buttonName) {

        waitForAppReady();
        waitForCommonLoader();

        WebElement addFilterDropdown = getDriver().findElement(By.xpath("//button[normalize-space()='" + buttonName + "']"));
        assertTrue(addFilterDropdown.isDisplayed(), "DropDown is Not Displayed \n ---> TestCase Fail");
    }

    @Then("More option should not be visible")
    public void moreOptionShouldNotBeVisible() {

        waitForAppReady();
        waitForCommonLoader();

        boolean isVisible = getDriver()
                .findElements(By.xpath("//*[normalize-space()='More']"))
                .stream()
                .anyMatch(WebElement::isDisplayed);

        assertFalse(isVisible,
                "Option 'More' should not be visible \n ---> TestCase Fail");
    }

    @Then("{string} button should be disable")
    public void buttonShouldBeDisable(String buttonName) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> buttons = getDriver().findElements(By.xpath(
                "//button[normalize-space()='" + buttonName + "']"));

        boolean isVisible = buttons.stream().anyMatch(WebElement::isEnabled);

        assertFalse(isVisible,
                "Button '" + buttonName + "' is Enable \n ---> TestCase Fail");
    }

    @Then("{string} button should be enable")
    public void buttonShouldBeEnable(String buttonName) {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> buttons = getDriver().findElements(By.xpath(
                "//button[normalize-space()='" + buttonName + "']"));

        boolean isVisible = buttons.stream().anyMatch(WebElement::isEnabled);

        assertTrue(isVisible,
                "Button '" + buttonName + "' is Disable \n ---> TestCase Fail");
    }

    @And("Mailpit inbox is cleared")
    public void mailpitInboxIsCleared() throws IOException {
        sleep(2000);
        MailUtil.deleteAllMails();
    }

    private By getDatePicker(String dateType) {

        int index = switch (dateType.toLowerCase().trim()) {
            case "from" -> 1;
            case "to" -> 2;
            case "approvalstart" -> 3;
            case "approvalend" -> 4;
            default -> throw new IllegalArgumentException(
                    "Unknown date type: " + dateType
            );
        };

        return By.xpath("(//app-date-picker | //app-reactive-date-picker)[" + index + "]");
    }

    @And("^Select a (From|To|ApprovalStart|ApprovalEnd) Date \"([^\"]*)\"$")
    public void selectDate(String dateType, String date) {

        waitForAppReady();
        waitForCommonLoader();

        LocalDate selectedDate = resolveDate(date);

        if ("From".equalsIgnoreCase(dateType) || dateType.contains("Start")) {
            selectedFromDate = selectedDate;
        } else {
            selectedToDate = selectedDate;
        }

        waitForClickable(getDatePicker(dateType)).click();

        // Year first, then month
        new Select(waitForClickable(
                By.cssSelector("ngb-datepicker select[aria-label='Select year']")))
                .selectByValue(String.valueOf(selectedDate.getYear()));

        new Select(waitForClickable(
                By.cssSelector("ngb-datepicker select[aria-label='Select month']")))
                .selectByValue(String.valueOf(selectedDate.getMonthValue()));

        // Select date from calendar
        String ariaLabel = selectedDate.format(
                DateTimeFormatter.ofPattern("EEEE, MMMM d, yyyy", Locale.ENGLISH));

        By day = By.xpath("//ngb-datepicker//div[@role='gridcell' and @aria-label='" + ariaLabel + "']");

        waitForClickable(day).click();
    }

    public static LocalDate resolveDate(String date) {

        String value = date.trim();

        if ("Today".equalsIgnoreCase(value)) return LocalDate.now();

        if ("Tomorrow".equalsIgnoreCase(value)) return LocalDate.now().plusDays(1);

        if ("Yesterday".equalsIgnoreCase(value)) return LocalDate.now().minusDays(1);

        Matcher matcher = Pattern.compile("(\\d+)\\s+days?\\s+from\\s+now", Pattern.CASE_INSENSITIVE)
                .matcher(value);

        if (matcher.matches()) {
            int days = Integer.parseInt(matcher.group(1));
            return LocalDate.now().plusDays(days);
        }

        // Explicit date
        DateTimeFormatter[] formatters = {
                DateTimeFormatter.ofPattern("dd/MMM/yyyy", Locale.ENGLISH),
                DateTimeFormatter.ofPattern("dd/MM/yyyy"),
                DateTimeFormatter.ofPattern("yyyy-MM-dd"),
                DateTimeFormatter.ofPattern("dd-MM-yyyy")
        };

        for (DateTimeFormatter formatter : formatters) {
            try {
                return LocalDate.parse(value, formatter);
            } catch (DateTimeParseException ignored) {
                // Try next format
            }
        }

        throw new IllegalArgumentException(
                "Invalid date format: " + date
                        + ". Supported formats: Today, Tomorrow, Yesterday, "
                        + "N days from now, dd/MMM/yyyy, dd/MM/yyyy"
        );
    }

    @Then("Email notification should be received for {string} with the following details:")
    public void emailNotificationShouldBeReceivedFor(String recipient, DataTable dataTable) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        // Wait for email
        boolean mailReceived = MailUtil.waitForMailFor(recipient, 10);

        assertTrue(mailReceived, "Email notification was not received for: " + recipient);

        // Get latest email
        String subject = MailUtil.getLatestMailSubjectFor(recipient);
        String body = MailUtil.getLatestMailBodyFor(recipient);

        // Convert HTML body to plain text
        String bodyText = Jsoup.parse(body)
                .text()
                .replaceAll("\\*", "")
                .replaceAll("\\s+", " ")
                .replaceAll("\"\\s*([^\"\\n]+?)\\s*\"", "\"$1\"")
                .trim();

        System.out.println("Email Recipient: " + recipient);
        System.out.println("Email Subject: " + subject);
        System.out.println("Email Body: " + bodyText);

        // Validate expected values
        Map<String, String> expectedValues = dataTable.asMap(String.class, String.class);

        for (Map.Entry<String, String> entry : expectedValues.entrySet()) {

            String field = entry.getKey();
            String expectedValue = entry.getValue();

            validateEmailField(field, expectedValue, subject, bodyText);
        }
    }

    private void validateEmailField(String field, String expectedValue, String subject, String bodyText) {

        switch (field.toLowerCase()) {

            case "subject":
                assertTrue(
                        subject.contains(expectedValue),
                        "Email subject mismatch. Expected to contain: '"
                                + expectedValue
                                + "', Actual: '"
                                + subject
                                + "'"
                );
                break;

            case "body":
            case "message":
            case "content":
                assertTrue(
                        bodyText.contains(expectedValue),
                        "Email body does not contain expected value: '" + expectedValue);
                break;

            default:
                // Treat any unknown field as a body field
                assertTrue(bodyText.contains(expectedValue),
                        "Email body does not contain expected " + field + ": '" + expectedValue);
        }
    }

    @Then("Email notification should not be received for {string}")
    public void emailNotificationShouldNotBeReceivedFor(String recipient) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        boolean mailReceived = MailUtil.waitForMailFor(recipient, 10);

        assertFalse(mailReceived, "Email notification was unexpectedly received for: " + recipient);
    }

    @Then("^\"([^\"]*)\" toggle should be (ON|OFF)$")
    public void toggleShouldBeInExpectedState(String toggleName, String expectedState) {
        waitForAppReady();
        waitForCommonLoader();

        String toggleId = getToggleId(toggleName);
        boolean selected = waitUntilVisible(By.id(toggleId)).isSelected();

        boolean expected = expectedState.equalsIgnoreCase("ON");

        assertEquals(selected, expected, toggleName + " toggle state mismatch. Expected: " + expectedState);

    }

    @Then("^\"([^\"]*)\" toggle should be (Enabled|Disabled)$")
    public void toggleShouldBeInExpectedEnabledState(String toggleName, String expectedState) {
        waitForAppReady();
        waitForCommonLoader();

        String toggleId = getToggleId(toggleName);
        boolean enabled = waitUntilVisible(By.id(toggleId)).isEnabled();

        boolean expected = expectedState.equalsIgnoreCase("Enabled");

        assertEquals(enabled, expected,toggleName + "Toggle interactivity mismatch. Expected: " + expectedState);

    }

    @And("User clear {dropdown} dropdown")
    public void userClearDropdown(Dropdown type) {

        waitForAppReady();

        By locator = By.cssSelector(
                "[data-test='" + type.getDataTest() + "'] span[title='Clear']"
        );

        scroll(locator);
        waitForClickable(locator).click();
    }

    @Then("User should see {string} Modal dialog window")
    public void userShouldSeeModalDialogWindow(String windowTitle) {

        waitForAppReady();
        waitForCommonLoader();

        By modal = By.xpath(
                "//ngb-modal-window[contains(@class,'show')]" +
                        "[.//h4[normalize-space()='" + windowTitle + "']]");

        WebElement window = waitUntilVisible(modal);

        assertTrue(window.isDisplayed(), "Window is not displayed: " + windowTitle);
    }

    @Then("Proper text should shown on the mouse hovering {string} help icon {string}")
    public void properTextShouldShownOnTheMouseHoveringHelpIcon(String label, String expectedTooltip) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement helpIcon = getDriver().findElement(
                By.xpath("//*[normalize-space()='" + label + "']//following-sibling::app-helpicon"));

        ActionUtils.mouseHover(helpIcon);
        sleep();

        WebElement tooltip = getDriver().findElement(
                By.xpath("//ngb-tooltip-window//div[@class='tooltip-inner']")
        );

        String actualTooltip = tooltip.getText().trim();

        assertEquals(actualTooltip, expectedTooltip, "Tooltip text mismatch for " + label + " help icon");
    }

    @Then("^\"([^\"]*)\" page should be displayed$")
    public void pageShouldBeDisplayed(String pageName) {
        By heading = By.xpath("//h3[.//span[normalize-space()='" + pageName + "']]");

        WebElement pageHeading = waitUntilVisible(heading);

        assertTrue(pageHeading.isDisplayed(), pageName + " page is not displayed");
    }

    @Then("^Confirmation popup should be (shown|hidden)$")
    public void confirmationPopupShouldBe(String expectedState) {
        boolean isPopupDisplayed = getDriver().findElements(By.xpath("//ngb-modal-window//app-confirmdialog")).stream().anyMatch(WebElement::isDisplayed);
        if (expectedState.equalsIgnoreCase("hidden")) {
            assertFalse(isPopupDisplayed, "Confirmation popup is shown, but it should not be shown");
        } else {
            assertTrue(isPopupDisplayed, "Confirmation popup is not shown\n--->TestCase Fail<---");
        }
    }

    @Then("Confirmation popup should contain title {string}")
    public void confirmationPopupShouldContainTitle(String expectedTitle) {
        waitForAppReady();

        WebElement dialog = getDriver().findElement(
                By.xpath("//ngb-modal-window//app-confirmdialog")
        );

        WebElement title = dialog.findElement(
                By.xpath(".//*[self::h1 or self::h2 or self::h3 or self::h4]")
        );

        assertEquals(
                expectedTitle,
                title.getText().trim(),
                "Delete confirmation dialog title does not match"
        );
    }

    @Then("Confirmation popup should contain text {string}")
    public void confirmationPopupShouldContainText(String expectedText) {
        waitForAppReady();

        WebElement dialog = getDriver().findElement(
                By.xpath("//ngb-modal-window//app-confirmdialog")
        );
        System.out.println(dialog.getText());

        assertTrue(
                dialog.getText().contains(expectedText),
                "Expected text not found in delete confirmation popup: " + expectedText
        );
    }

    @Then("Confirmation popup should contain close icon")
    public void confirmationPopupShouldContainCloseIcon() {

        waitForAppReady();
        waitForCommonLoader();

        List<WebElement> buttons = getDriver().findElements(By.xpath(
                "//ngb-modal-window//app-confirmdialog//button[@class='btn-close']"));

        boolean isVisible = buttons.stream().anyMatch(WebElement::isDisplayed);

        assertTrue(isVisible, "Close Icon is visible \n ---> TestCase Fail");
    }

    @Then("User validates the {string} table")
    public void validateTable(String tableName, List<Map<String, String>> expectedRows) {
        waitForAppReady();
        waitForCommonLoader();

        assertFalse(expectedRows == null || expectedRows.isEmpty(),
                "Expected rows cannot be empty for table: " + tableName);

        List<String> expectedHeaders = new ArrayList<>(expectedRows.get(0).keySet());

        // Identify table
        By tableLocator;

        if (tableName.equalsIgnoreCase("Custom Properties")) {
            tableLocator = By.xpath("//p-table[@data-tablename='mdgCustomPropertyTable']//table");
        } else if (tableName.equalsIgnoreCase("Reports Configuration")) {
            tableLocator = By.xpath("//p-table[@data-tablename='manageFilterProfiles']//table");
        } else if (tableName.equalsIgnoreCase("Search Result Table")) {
            tableLocator = By.xpath("//p-table[@data-tablename='repositorySearchResultTable']//table");
        }else {
            tableLocator = By.xpath("//table[.//th[normalize-space()='" + expectedHeaders.get(0) + "']]");
        }

        WebElement table = waitUntilVisible(tableLocator);

        // Identify table container and paginator
        WebElement pTable = table.findElement(By.xpath("./ancestor::p-table[1]"));

        By paginatorLocator = By.cssSelector("p-paginator");

        // Get actual headers
        List<String> actualHeaders = table.findElements(By.xpath(".//thead//th"))
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        System.out.println(actualHeaders);
        // Validate expected headers
        for (String header : expectedHeaders) {
            assertTrue(
                    actualHeaders.stream()
                            .anyMatch(actual -> actual.equalsIgnoreCase(header.trim())),
                    "Missing column: " + header + " in " + tableName
            );
        }

        // Track expected rows already validated
        Set<Integer> matchedRows = new HashSet<>();

        // Validate current page first
        validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);

        // If all rows are found, stop immediately
        if (matchedRows.size() == expectedRows.size()) {
            System.out.println(
                    "Successfully validated " + matchedRows.size() + " expected rows in " + tableName + " Table");
            return;
        }

        // Change page size to 50 if required
        List<WebElement> paginators = pTable.findElements(paginatorLocator);

        if (!paginators.isEmpty()) {
            selectPageSize(tableLocator, 50);

            // Validate again after changing page size
            table = getDriver().findElement(tableLocator);

            pTable = table.findElement(
                    By.xpath("./ancestor::p-table[1]"));

            validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);

            // Navigate through remaining pages
            while (matchedRows.size() < expectedRows.size()) {

                table = getDriver().findElement(tableLocator);

                pTable = table.findElement(
                        By.xpath("./ancestor::p-table[1]"));

                WebElement paginator = pTable.findElement(paginatorLocator);

                WebElement nextButton = paginator.findElement(By.cssSelector("button[aria-label='Next Page']"));

                // Last page reached
                if (!nextButton.isEnabled() || nextButton.getAttribute("class").contains("p-disabled")) {
                    break;
                }

                String currentPage = paginator.findElement(By.cssSelector("button[aria-current='page']"))
                        .getAttribute("aria-label");

                nextButton.click();

                // Wait until page changes
                waitUntil(() -> {
                    try {
                        WebElement latestTable =
                                getDriver().findElement(tableLocator);

                        WebElement latestPTable = latestTable.findElement(
                                By.xpath("./ancestor::p-table[1]"));

                        List<WebElement> currentPages =
                                latestPTable.findElements(By.cssSelector(
                                        "p-paginator button[aria-current='page']"));

                        return !currentPages.isEmpty()
                                && !currentPages.get(0).getAttribute("aria-label")
                                .equals(currentPage);

                    } catch (StaleElementReferenceException e) {
                        return false;
                    }
                });

                // Refresh table reference after pagination
                waitUntilVisible(tableLocator);

                validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);
            }
        }

        // Final validation
        if (matchedRows.size() != expectedRows.size()) {

            List<Map<String, String>> missingRows = new ArrayList<>();

            for (int i = 0; i < expectedRows.size(); i++) {
                if (!matchedRows.contains(i)) {
                    missingRows.add(expectedRows.get(i));
                }
            }

            throw new AssertionError(
                    "Expected rows not found in " + tableName
                            + " after checking all available pages."
                            + "\nMissing rows: " + missingRows
                            + "\nValidated rows: " + matchedRows.size()
                            + "/" + expectedRows.size());
        }
        System.out.println(
                "Successfully validated " + matchedRows.size() + " expected rows in " + tableName + " Table");
    }

    private void validateCurrentPage(By tableLocator,
                                     List<Map<String, String>> expectedRows,
                                     List<String> expectedHeaders,
                                     List<String> actualHeaders,
                                     Set<Integer> matchedRows) {

        List<List<String>> actualData = new ArrayList<>();

        // Retry if Angular/PrimeNG refreshes the table during reading
        int maxAttempts = 3;

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                actualData.clear();

                WebElement table = getDriver().findElement(tableLocator);

                List<WebElement> actualRows =
                        table.findElements(By.xpath(".//tbody/tr[td]"));

                for (WebElement row : actualRows) {

                    List<WebElement> cells =
                            row.findElements(By.xpath("./td"));

                    List<String> rowData = new ArrayList<>();

                    for (WebElement cell : cells) {
                        rowData.add(cell.getText().trim()
                                .replaceAll("\\.{3}$", "")
                                .trim());
                    }

                    actualData.add(rowData);
                }

                // Snapshot completed successfully
                break;

            } catch (StaleElementReferenceException e) {

                if (attempt == maxAttempts) {
                    throw e;
                }

                waitForAppReady();
                waitForCommonLoader();

                System.out.println(
                        "Table refreshed while reading. Retrying page validation: "
                                + attempt + "/" + maxAttempts);
            }
        }

        // Compare snapshot against expected rows
        for (int i = 0; i < expectedRows.size(); i++) {

            if (matchedRows.contains(i)) {
                continue;
            }

            Map<String, String> expected = expectedRows.get(i);

            for (List<String> actualRow : actualData) {

                boolean rowMatched = true;

                for (String columnName : expectedHeaders) {

                    // Find column index using case-insensitive comparison
                    int columnIndex = -1;

                    for (int j = 0; j < actualHeaders.size(); j++) {
                        if (actualHeaders.get(j).trim()
                                .equalsIgnoreCase(columnName.trim())) {
                            columnIndex = j;
                            break;
                        }
                    }

                    if (columnIndex < 0 || columnIndex >= actualRow.size()) {
                        rowMatched = false;
                        break;
                    }

                    // Find expected value using case-insensitive key comparison
                    String expectedValue = expected.entrySet().stream()
                            .filter(entry -> entry.getKey().trim()
                                    .equalsIgnoreCase(columnName.trim()))
                            .map(Map.Entry::getValue)
                            .filter(Objects::nonNull)
                            .findFirst()
                            .orElse("")
                            .trim();

                    String actualValue = actualRow.get(columnIndex).trim();

                    if (!actualValue.equals(expectedValue)) {
                        rowMatched = false;
                        break;
                    }
                }

                if (rowMatched) {
                    matchedRows.add(i);
                    break;
                }
            }
        }
    }

    private void selectPageSize(By tableLocator, int pageSize) {

        By pageSizeLocator = By.cssSelector(
                "p-paginator span[role='combobox'][aria-label='Rows per page']");

        WebElement table = getDriver().findElement(tableLocator);

        WebElement pTable = table.findElement(
                By.xpath("./ancestor::p-table[1]"));

        WebElement pageSizeDropdown = pTable.findElement(pageSizeLocator);

        if (pageSizeDropdown.getText().trim()
                .equals(String.valueOf(pageSize))) {
            return;
        }

        pageSizeDropdown.click();

        By optionLocator = By.xpath(
                "//*[@role='option' and normalize-space(.)='" + pageSize + "']");

        waitForClickable(optionLocator).click();

        waitUntil(() -> {
            try {
                WebElement latestTable =
                        getDriver().findElement(tableLocator);

                WebElement latestPTable = latestTable.findElement(
                        By.xpath("./ancestor::p-table[1]"));

                return latestPTable.findElement(pageSizeLocator)
                        .getText().trim()
                        .equals(String.valueOf(pageSize));

            } catch (StaleElementReferenceException e) {
                return false;
            }
        });
    }

    @Then("User validates the {string} table should not contain")
    public void validateTableShouldNotContain(String tableName, List<Map<String, String>> expectedRows) {

        waitForAppReady();
        waitForCommonLoader();

        assertFalse(expectedRows == null || expectedRows.isEmpty(),
                "Expected rows cannot be empty for table: " + tableName);

        List<String> expectedHeaders =
                new ArrayList<>(expectedRows.get(0).keySet());

        // Identify table
        By tableLocator;

        if (tableName.equalsIgnoreCase("Custom Properties")) {
            tableLocator = By.xpath(
                    "//p-table[@data-tablename='mdgCustomPropertyTable']//table");
        } else if (tableName.equalsIgnoreCase("Reports Configuration")) {
            tableLocator = By.xpath(
                    "//p-table[@data-tablename='manageFilterProfiles']//table");
        } else if (tableName.equalsIgnoreCase("Search Result Table")) {
            tableLocator = By.xpath(
                    "//p-table[@data-tablename='repositorySearchResultTable']//table");
        } else {
            tableLocator = By.xpath(
                    "//table[.//th[normalize-space()='" +
                            expectedHeaders.get(0) + "']]");
        }

        WebElement table = getDriver().findElement(tableLocator);

        WebElement pTable = table.findElement(
                By.xpath("./ancestor::p-table[1]"));

        By paginatorLocator = By.cssSelector("p-paginator");

        // Get actual headers
        List<String> actualHeaders = table.findElements(
                        By.xpath(".//thead//th"))
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        // Validate expected headers
        for (String header : expectedHeaders) {
            assertTrue(actualHeaders.contains(header),
                    "Missing column: " + header + " in " + tableName);
        }

        // Track rows that should NOT exist
        Set<Integer> matchedRows = new HashSet<>();

        // Validate current page
        validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);

        // Fail immediately if any expected row is found
        assertFalse(!matchedRows.isEmpty(),
                "Unexpected rows found in " + tableName
                        + " Table: " + matchedRows.stream()
                        .map(expectedRows::get)
                        .toList());

        // Check pagination
        List<WebElement> paginators =
                pTable.findElements(paginatorLocator);

        if (!paginators.isEmpty()) {

            // Change page size to 50
            selectPageSize(tableLocator, 50);

            table = getDriver().findElement(tableLocator);

            pTable = table.findElement(
                    By.xpath("./ancestor::p-table[1]"));

            // Validate after changing page size
            validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);

            assertFalse(!matchedRows.isEmpty(),
                    "Unexpected rows found in " + tableName
                            + " Table: " + matchedRows.stream()
                            .map(expectedRows::get)
                            .toList());

            // Navigate through remaining pages
            while (true) {

                table = getDriver().findElement(tableLocator);

                pTable = table.findElement(
                        By.xpath("./ancestor::p-table[1]"));

                WebElement paginator = pTable.findElement(paginatorLocator);

                WebElement nextButton = paginator.findElement(
                        By.cssSelector("button[aria-label='Next Page']"));

                // Last page reached
                if (!nextButton.isEnabled()
                        || nextButton.getAttribute("class")
                        .contains("p-disabled")) {
                    break;
                }

                String currentPage = paginator.findElement(
                                By.cssSelector("button[aria-current='page']"))
                        .getAttribute("aria-label");

                nextButton.click();

                // Wait until page changes
                waitUntil(() -> {
                    try {
                        WebElement latestTable =
                                getDriver().findElement(tableLocator);

                        WebElement latestPTable = latestTable.findElement(
                                By.xpath("./ancestor::p-table[1]"));

                        List<WebElement> currentPages =
                                latestPTable.findElements(By.cssSelector(
                                        "p-paginator button[aria-current='page']"));

                        return !currentPages.isEmpty()
                                && !currentPages.get(0).getAttribute("aria-label")
                                .equals(currentPage);

                    } catch (StaleElementReferenceException e) {
                        return false;
                    }
                });

                // Refresh table reference
                table = getDriver().findElement(tableLocator);

                validateCurrentPage(tableLocator, expectedRows, expectedHeaders, actualHeaders, matchedRows);

                // Fail if any unexpected row is found
                assertFalse(!matchedRows.isEmpty(),
                        "Unexpected rows found in " + tableName
                                + " Table: " + matchedRows.stream()
                                .map(expectedRows::get)
                                .toList());
            }
        }

        System.out.println(
                "SUCCESS: Verified that all " + expectedRows.size()
                        + " expected rows are NOT present in "
                        + tableName + " Table.");
    }

    @Then("Validate table records based on global search {string}")
    public void validateTableRecordsBasedOnGlobalSearch(String searchText) {

        waitForAppReady();
        waitForCommonLoader();

        By searchInput = By.cssSelector("p-table input[placeholder='Search']");
        By tableRows = By.cssSelector("p-table tbody tr");
        By paginatorCurrent = By.cssSelector("p-paginator span.p-paginator-current");
        By nextPageButton = By.cssSelector("p-paginator button[aria-label='Next Page']");

        // Enter search keyword
        WebElement search = getDriver().findElement(searchInput);
        search.clear();
        search.sendKeys(searchText);
        sleep(2000);

        // Wait until filtered records are displayed
        waitUntil(() -> {
            List<WebElement> rows = getDriver().findElements(tableRows);

            return !rows.isEmpty() &&
                    rows.stream().allMatch(row ->
                            row.getText().toLowerCase()
                                    .contains(searchText.toLowerCase())
                    );
        });

        int pageCount = 0;
        int totalValidatedRecords = 0;

        while (true) {

            waitForCommonLoader();

            // Validate current page records
            List<WebElement> rows = getDriver().findElements(tableRows);

            assertFalse(rows.isEmpty(),
                    "No records displayed for search: " + searchText);

            for (WebElement row : rows) {

                String rowText = row.getText().trim();

                assertTrue(
                        rowText.toLowerCase().contains(searchText.toLowerCase()),
                        "Search keyword not found in row: " + rowText
                );

                totalValidatedRecords++;
            }

            pageCount++;

            String currentPageText = getDriver()
                    .findElement(paginatorCurrent).getText().trim();

            System.out.println("Page " + pageCount + " : " + currentPageText);
            System.out.println("Records validated on this page: " + rows.size());

            // Stop when Next Page is disabled
            WebElement nextButton = getDriver().findElement(nextPageButton);

            if (!nextButton.isEnabled()) {
                break;
            }

            // Navigate to next page
            nextButton.click();

            waitUntil(() ->
                    !getDriver().findElement(paginatorCurrent)
                            .getText().trim().equals(currentPageText)
            );
        }

        System.out.println("--------------------------------");
        System.out.println("Search Keyword: " + searchText);
        System.out.println("Total Pages Validated: " + pageCount);
        System.out.println("Total Records Validated: " + totalValidatedRecords);
        System.out.println("Global Search Validation Passed");
    }

    @And("User clicks {string} column to sort {string}")
    public void userClicksColumnToSort(String columnName, String sortOrder) {

        waitForAppReady();
        waitForCommonLoader();

        String expectedSort = sortOrder.equalsIgnoreCase("ascending")
                ? "ascending" : "descending";

        By tableHeaders = By.cssSelector(
                "p-table[data-tablename='repositorySearchResultTable'] thead th"
        );

        int headerPosition = 0;

        List<WebElement> headers = getDriver().findElements(tableHeaders);

        for (int i = 0; i < headers.size(); i++) {

            String headerText = headers.get(i).getText()
                    .replaceAll("\\s+", "").trim();

            if (headerText.equalsIgnoreCase(
                    columnName.replaceAll("\\s+", ""))) {
                headerPosition = i + 1;
                break;
            }
        }

        assertTrue(headerPosition > 0,
                "Column not found: " + columnName);

        By columnHeader = By.cssSelector(
                "p-table[data-tablename='repositorySearchResultTable'] thead th:nth-child("
                        + headerPosition + ")"
        );

        String currentSort = getDriver()
                .findElement(columnHeader).getAttribute("aria-sort");

        int attempts = 0;

        while (!expectedSort.equalsIgnoreCase(currentSort) && attempts < 2) {

            getDriver().findElement(columnHeader).click();

            String previousSort = currentSort;

            waitUntil(() ->
                    !getDriver().findElement(columnHeader)
                            .getAttribute("aria-sort")
                            .equals(previousSort)
            );

            currentSort = getDriver()
                    .findElement(columnHeader).getAttribute("aria-sort");

            attempts++;
        }

        assertEquals(currentSort, expectedSort,
                columnName + " sorting state is incorrect");

        System.out.println(columnName + " sorted in " + sortOrder + " order");
    }

    @Then("Validate {string} column is sorted in {string} order")
    public void validateColumnIsSorted(String columnName, String sortOrder) {

        waitForAppReady();
        waitForCommonLoader();

        By tableHeaders = By.cssSelector(
                "p-table[data-tablename='repositorySearchResultTable'] thead th"
        );

        int columnIndex = 0;

        List<WebElement> headers = getDriver().findElements(tableHeaders);

        for (int i = 0; i < headers.size(); i++) {

            String headerText = headers.get(i).getText()
                    .replaceAll("\\s+", "").trim();

            if (headerText.equalsIgnoreCase(
                    columnName.replaceAll("\\s+", ""))) {
                columnIndex = i + 1;
                break;
            }
        }

        assertTrue(columnIndex > 0,
                "Column not found: " + columnName);

        By tableRows = By.cssSelector(
                "p-table[data-tablename='repositorySearchResultTable'] tbody tr"
        );

        By paginatorCurrent = By.cssSelector(
                "p-paginator span.p-paginator-current"
        );

        By nextPageButton = By.cssSelector(
                "p-paginator button[aria-label='Next Page']"
        );

        List<String> actualValues = new ArrayList<>();

        while (true) {

            waitForCommonLoader();

            List<WebElement> rows = getDriver().findElements(tableRows);

            for (WebElement row : rows) {

                String value = row.findElement(
                        By.cssSelector("td:nth-child(" + columnIndex + ")")
                ).getText().trim();

                actualValues.add(value);
            }

            String currentPageText = getDriver()
                    .findElement(paginatorCurrent).getText().trim();

            WebElement nextButton = getDriver().findElement(nextPageButton);

            if (!nextButton.isEnabled()) {
                break;
            }

            nextButton.click();

            waitUntil(() ->
                    !getDriver().findElement(paginatorCurrent)
                            .getText().trim().equals(currentPageText)
            );
        }

        List<String> expectedValues = new ArrayList<>(actualValues);

        if (sortOrder.equalsIgnoreCase("ascending")) {

            expectedValues.sort(String.CASE_INSENSITIVE_ORDER);

        } else {

            expectedValues.sort(
                    String.CASE_INSENSITIVE_ORDER.reversed()
            );
        }

        assertEquals(
                actualValues,
                expectedValues,
                columnName + " column is not sorted in " + sortOrder + " order"
        );

        System.out.println("--------------------------------");
        System.out.println("Column: " + columnName);
        System.out.println("Sort Order: " + sortOrder);
        System.out.println("Total Records Validated: " + actualValues.size());
        System.out.println("Sorting Validation Passed");
    }

    @And("User click Diagram object {string}")
    public void userClickDiagramObject(String name) {
        waitForAppReady();
        waitForCommonLoader();

        waitUntilVisible(By.cssSelector("app-diagram-view div[aria-label='"+name+"']"));
        waitForClickable(By.cssSelector("app-diagram-view div[aria-label='"+name+"']")).click();
    }

    @Then("{string} toggle state label should be {string}")
    public void toggleStateLabelText(String toggleName, String expectedStateLabel) {
        waitForAppReady();
        waitForCommonLoader();

        String toggleId = getToggleId(toggleName);

        String actualStateLabel = getDriver()
                .findElement(By.xpath("//div[.//app-switch//input[@id='"+toggleId+"']]/following-sibling::span"))
                .getText()
                .trim();

        assertEquals(actualStateLabel, expectedStateLabel);
    }

    private List<String> getDropdownValues() {

        WaitUtils.waitUntilVisible(By.xpath("//ng-dropdown-panel//span"));

        List<WebElement> elements = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        return elements.stream()
                .map(WebElement::getText)
                .map(String::trim)
                .toList();
    }

    private void validateDropdownValues(List<String> expectedValues) {

        List<String> actualValues = new ArrayList<>(getDropdownValues());

        actualValues.sort(String.CASE_INSENSITIVE_ORDER);
        expectedValues.sort(String.CASE_INSENSITIVE_ORDER);

        assertEquals(
                String.join("\n", actualValues).toLowerCase(Locale.ROOT),
                String.join("\n", expectedValues).toLowerCase(Locale.ROOT),
                "Dropdown values are not matching");
    }

    @Then("{string} dropdown should list")
    public void dropdownShouldList(String dropdownName, @NonNull DataTable table) {
        sleep();
        System.out.println("DropDown : " + dropdownName);
        List<String> expectedValues = new ArrayList<>(table.asList());
        validateDropdownValues(expectedValues);
    }

    @Then("Dropdown should shown {string}")
    public void dropdownShouldShown(String expectedValues) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = Arrays.stream(expectedValues.split(","))
                .map(String::trim)
                .sorted()
                .toList();

        By dropdownList = By.xpath("//ng-dropdown-panel//*[@role='option']");

        List<WebElement> values = getDriver().findElements(dropdownList);

        List<String> actual = values.stream()
                .map(e -> e.getText().trim())
                .sorted()
                .toList();

        assertEquals(actual, expected, "Dropdown values mismatch");
    }

    @Then("Dropdown should contain {string}")
    public void dropdownShouldContain(String expectedValues) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> expected = Arrays.stream(expectedValues.split(","))
                .map(String::trim)
                .toList();

        By dropdownList = By.xpath(
                "//ng-dropdown-panel//*[@role='option']"
                        + " | //div[contains(@class,'dropdown-menu') "
                        + "and contains(@class,'show')]"
                        + "//a[contains(@class,'dropdown-item')]"
        );

        List<String> actual = getDriver().findElements(dropdownList)
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        assertTrue(
                actual.containsAll(expected),
                "Dropdown values not found. Expected: "
                        + expected + " Actual: " + actual
        );
    }

    @Then("Dropdown should not contain {string}")
    public void dropdownShouldNotContain(String unexpectedValues) {

        waitForAppReady();
        waitForCommonLoader();

        List<String> unexpected = Arrays.stream(unexpectedValues.split(","))
                .map(String::trim)
                .toList();

        By dropdownList = By.xpath("//ng-dropdown-panel//*[@role='option'] | //a[contains(@data-test,'-action-')]");

        List<String> actual = getDriver().findElements(dropdownList)
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        for (String value : unexpected) {
            assertFalse(
                    actual.contains(value),
                    "Dropdown should not contain '" + value + "'. Actual values: " + actual
            );
        }
    }
}
