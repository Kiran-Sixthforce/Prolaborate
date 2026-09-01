package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.time.Duration;
import java.util.List;
import java.util.stream.Collectors;

import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;


public class CreateSurveyPage extends BasePage {

    // --- Locators ---
    private final By pageRoot        = By.cssSelector("app-create-survey-page");
    private final By descriptionArea = By.cssSelector("[data-test='survey-step1-description-textarea']");

    // Step 2 — Design (id 'cdk-drop-list-N' is CDK-generated; use the class instead)
    private final By designRoot        = By.cssSelector("app-create-survey-step-two");
    private final By addQuestionLink   = By.cssSelector("[data-test='survey-step2-add-question-link']");
    private final By gatherElementLink = By.cssSelector("[data-test='survey-step2-gather-element-link']");

    // Step 3 — Invite (ngb-nav-* ids are dynamic; target tabs by data-test / aria-label)
    private final By inviteMessage     = By.cssSelector("textarea[data-test='survey-step3-message-textarea']");
    private final By userSearchInput   = By.cssSelector("[data-test='survey-step3-user-search-input']");

    // --- Additions for testcase automation (N013, N016, N018-N022) ---
    private final By designQuestions      = By.cssSelector("app-create-survey-step-two .question-item");
    private final By designQuestionTitles = By.xpath("//input[contains(@data-test,'survey-step2-question-input-')]");

    public CreateSurveyPage(WebDriver driver) {
        super(driver);
    }

    // --- Wizard stepper ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    // --- Step 1: Basic Details ---

    /**
     * Enters the survey description. The generic {@code User enter {string} into {string}}
     * step cannot drive this field: it resolves {@code following::input[1]}, but Description
     * is a {@code <textarea>}. Survey Name (an input) is reused via that generic step.
     */
    public void enterDescription(String description) {
        WaitUtils.waitUntilVisible(descriptionArea).clear();
        driver.findElement(descriptionArea).sendKeys(description);
    }

    /**
     * Enters the custom invite message. The generic {@code User enter {string} into {string}}
     * step cannot drive this field: it is a {@code <textarea>} with no companion {@code <input>}.
     */
    public void enterInviteMessage(String message) {
        WaitUtils.waitUntilVisible(inviteMessage).clear();
        driver.findElement(inviteMessage).sendKeys(message);
    }

    /** Types into the available-users search box (no {@code <label>}, so the generic input step can't target it). */
    public void searchInviteUser(String text) {
        WaitUtils.waitUntilVisible(userSearchInput).clear();
        driver.findElement(userSearchInput).sendKeys(text);
    }

    /**
     * Clicks "Add" for a specific available user. The row-level {@code data-test} repeats per
     * user, so the generic button step (which would match every "Add") can't target one row.
     */
    public void clickAddForUser(String name) {

        WebElement user = getDriver().findElement(By.xpath("//div[normalize-space(text())='" + name + "']"));
        ActionUtils.mouseHover(user);
        waitForClickable(By.xpath("//div[normalize-space(text())='" + name + "']/following::span[1]")).click();// add user in review
    }

    /** Number of question cards currently on the Design (Step 2) view. */
    public int getQuestionCount() {
        WaitUtils.waitUntilVisible(designRoot);
        return driver.findElements(designQuestions).size();
    }

    /** Adds a question of the given type with the given text via the "+ Add Question" menu. */
    public void addQuestion(int questionNum, String type, String text) {

        ActionUtils.scroll(addQuestionLink);
        WaitUtils.waitForClickable(addQuestionLink).click();

        WebElement input = WaitUtils.waitUntilVisible(By.cssSelector("[data-test='survey-step2-question-input-"+questionNum+"']"));
        input.clear();
        input.sendKeys(text);

        driver.findElement(By.cssSelector("ng-select[data-test='survey-step2-question-type-dropdown-"+questionNum+"']")).click();
        By typeOption = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + type + "']");
        WaitUtils.waitForClickable(typeOption).click();

    }

    /** Update a question of the given text */
    public void updateQuestion(int questionNum, String text) {

        WebElement input = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-step2-question-input-"+questionNum+"']"));
        input.clear();
        input.sendKeys(text);

    }

    /** Adds a choice-based question and fills its options (adding option rows as needed). */
    public void addChoiceQuestion(int questionNum, String type, String text, List<String> options) {

        addQuestion(questionNum, type, text);

        for (int i = 0; i < options.size(); i++) {

            WebElement addOption = getDriver().findElement(By.cssSelector("[data-test='survey-step2-add-option-link-"+questionNum+"']"));

            ActionUtils.scroll(addOption);
            WaitUtils.waitForClickable(addOption).click();

            WebElement input = getDriver().findElement(By.cssSelector("input[data-test='survey-step2-option-input-"+questionNum+"-"+(i+1)+"']"));
            input.clear();
            input.sendKeys(options.get(i));
        }
    }

    /** Drag-reorders a question so {@code source} is dropped above {@code target}. */
    public void dragQuestionAbove(String source, String target) {

        WebElement sourceHandle = WaitUtils.waitUntilVisible(questionHandle(source));
        WebElement targetHandle = WaitUtils.waitUntilVisible(questionHandle(target));

        ((JavascriptExecutor) driver)
                .executeScript("arguments[0].scrollIntoView({block: 'center'});", sourceHandle);

        ((JavascriptExecutor) driver)
                .executeScript("arguments[0].scrollIntoView({block: 'center'});", targetHandle);

        new Actions(driver)
                .moveToElement(sourceHandle)
                .clickAndHold()
                .pause(Duration.ofMillis(500))
                .moveToElement(targetHandle)
                .moveByOffset(0, -20)
                .pause(Duration.ofMillis(500))
                .release()
                .perform();
        sleep(2000);
    }

    /** Question titles in current visual order on the Design step. */
    public List<String> getQuestionOrder() {
        return driver.findElements(designQuestionTitles).stream()
                .map(e -> e.getAttribute("value").trim())
                .collect(Collectors.toList());
    }

    /** True when the "+ Add Question" control is enabled (Draft); false when locked (Active). */
    public boolean isAddQuestionEnabled() {
        try {
            WebElement link = WaitUtils.waitUntilVisible(By.xpath("//a[@data-test='survey-step2-add-question-link']/../.."));
            String cls = link.getAttribute("class");
            return cls == null || !cls.contains("disable");
        } catch (Exception e) {
            return false;
        }
    }

    private By questionHandle(String questionNumber) {
        return By.xpath(
                "//app-create-survey-step-two//div[contains(@class,'question-item')]" +
                        "//span[normalize-space(text())='"+questionNumber+".']" +
                        "//preceding-sibling::*[contains(@class,'drag-handle')]"
        );
    }

    // --- Additions: Step-1 date & Step-3 participants/co-author validations (N023-N027, N029) ---

    /** True when the question at the 1-based index exposes an editable control. */
    public boolean isQuestionEditable(int index) {
        By qInput = By.xpath("(//app-create-survey-step-two//div[contains(@class,'question-item')]"
                + "//*[@contenteditable='true' or self::input or self::textarea])[" + index + "]");
        try {
            return WaitUtils.waitUntilVisible(qInput).isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    /** Switches to the User Groups tab and adds a group as a participant. */
    public void addParticipantGroup(String group) {
        By groupsTab = By.xpath("//app-create-survey-step-three//a[normalize-space()='User Groups']");
        WaitUtils.waitForClickable(groupsTab).click();
        searchInviteUser(group);
        clickAddForUser(group);
    }

    /** Names in the selected-participants (right) list. */
    public List<String> getParticipantNames() {
        return driver.findElements(By.xpath(
                        "//div[@aria-label='Selected Participants']//span[contains(@class,'flex')]")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    // --- Additions: Step-1 date validation, cancel prompt, locked controls,
    //     question-type catalogue and the Step-2 element attribute modal
    //     (N077, N078, N082, N083, N084, N088) ---

    /**
     * Validation text rendered under a Step-1 date field ("Start Date" / "End Date"). The name
     * error is read inline by the {@code Survey name error should be} step; the date fields
     * render their message in a sibling of the datepicker wrapper, which the generic step
     * cannot resolve, so they need this scoped read.
     */
    public String getDateValidationError(String field) {
        String dataTest = "Start Date".equalsIgnoreCase(field)
                ? "startDate"
                : "endDate";
        By err = By.xpath("//*[@controlname='"+dataTest+"']//following-sibling::div[contains(@class,'form-error-msg')]");
        return WaitUtils.waitUntilVisible(err).getText().trim();
    }

    /**
     * True when a structural wizard control is locked. Once a survey is no longer a Draft the
     * Template selector, Email notifications toggle, Add Question / Gather Input links, the
     * question type selector and Delete question are all disabled. The controls sit at
     * different wizard stages and carry different markup, so they are resolved by name here
     * rather than by a generic step locator.
     */
    public boolean isWizardControlDisabled(String control) {
        By locator = wizardControl(control);
        try {
            WebElement element = WaitUtils.waitUntilVisible(locator);
            String disabled = element.getAttribute("disabled");
            String ariaDisabled = element.getAttribute("aria-disabled");
            String cssClass = element.getAttribute("class");

            return !element.isEnabled()
                    || disabled != null
                    || "true".equalsIgnoreCase(ariaDisabled)
                    || (cssClass != null && cssClass.contains("disable"));
        } catch (Exception e) {
            return false;
        }
    }

    /** Tooltip text explaining why a structural wizard control is locked. */
    public String getWizardControlTooltip(String control) {
        WebElement element = WaitUtils.waitUntilVisible(wizardControl(control));
        ActionUtils.mouseHover(element);
        String title = element.getAttribute("title");
        if (title != null && !title.trim().isEmpty()) {
            return title.trim();
        }
        By tooltip = By.cssSelector("ngb-tooltip-window, .tooltip-inner, [role='tooltip']");
        return WaitUtils.waitUntilVisible(tooltip).getText().trim();
    }

    /** Question type labels offered by the Step-2 question type selector. */
    public List<String> getQuestionTypeOptions() {
        WaitUtils.waitForClickable(addQuestionLink).click();
        By typeSelector = By.cssSelector(
                "app-create-survey-step-two [data-test^='survey-step2-question-type'] .ng-select, "
                        + "app-create-survey-step-two [data-test^='survey-step2-question-type']");
        WaitUtils.waitForClickable(typeSelector).click();
        By options = By.cssSelector("ng-dropdown-panel .ng-option, .dropdown-menu.show .dropdown-item");
        WaitUtils.waitUntilVisible(options);
        return driver.findElements(options).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    // --- Step 2: element attribute (Gather Input) modal ---

    /** Opens the EA element attribute selection modal from the Step-2 Gather Input link. */
    public void openAttributeModal() {
        WaitUtils.waitForClickable(gatherElementLink).click();
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
    }

    /** True when the attribute modal lists a row for the given tagged-value type at all. */
    public boolean isAttributeTypeListed(String type) {
        waitForAppReady();
        waitForCommonLoader();

        By typeLocator = By.xpath("//span[@aria-label='type: "+type+"']");

        return !getDriver().findElements(typeLocator).isEmpty();
    }

    private By attributeTypeRow(String type) {
        return By.xpath("//ngb-modal-window//*[contains(@class,'attribute-row')"
                + " or self::tr][.//*[contains(@class,'type-badge')][normalize-space()='" + type + "']"
                + " or .//*[normalize-space()='" + type + "']]");
    }

    private By wizardControl(String control) {
        return switch (control) {
            case "Template selector" -> By.cssSelector("[data-test='survey-step1-template-dropdown']");
            case "Email notifications" -> By.cssSelector("[data-test='survey-step1-email-toggle'] input, "
                    + "[data-test='survey-step1-email-toggle']");
            case "Add Question" -> By.cssSelector(
                    "div.add-question-section:has([data-test='survey-step2-add-question-link'])");
            case "Gather Input" -> By.cssSelector(
                    "div.gather-element-section:has([data-test='survey-step2-gather-element-link'])");
            case "Question type selector" ->
                    By.cssSelector("input[aria-label='Question 1 short answer']");
            case "Delete question" -> By.cssSelector("span[data-test='survey-step2-question-delete-button-1']");
            default -> throw new IllegalArgumentException("Unknown survey wizard control: " + control);
        };
    }

    // --- Private Helper ---
    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void selectAttributesForElement(String elementName, List<String> attributes) {

        WebElement accordion = expandElement(elementName);

        for (String attribute : attributes) {
            selectAttribute(accordion, attribute);
        }
    }

    private WebElement expandElement(String elementName) {

        By elementHeader = By.xpath(
                "//div[@role='heading' and .//span[contains(normalize-space(),'"+elementName+" (')]]");

        WebElement header = WaitUtils.waitUntilVisible(elementHeader);

        String headerClass = header.getAttribute("class");

        if (headerClass != null && headerClass.contains("collapsed")) {
            ActionUtils.scroll(header);
            WaitUtils.waitForClickable(header).click();
        }
        waitForAppReady();
        waitForCommonLoader();
        return header;
    }

    private void selectAttribute(WebElement accordion, String attributeName) {


        WebElement checkbox = getDriver().findElement(By.xpath(".//input[@data-test-name='"
                + attributeName + "' and @data-test='survey-attr-attribute-checkbox']"));

        ActionUtils.scroll(checkbox);

        if (!checkbox.isSelected()) {
            checkbox.click();
        }
    }
}
