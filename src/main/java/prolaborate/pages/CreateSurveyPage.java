package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.time.Duration;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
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
//    private final By userSearchInput   = By.cssSelector("[data-test='survey-step3-user-search-input']");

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
    public void searchInviteUser(String text,String type) {
        By userSearchInput = By.cssSelector("[data-test='survey-step3-"+type+"-search-input']");
        WaitUtils.waitUntilVisible(userSearchInput).clear();
        driver.findElement(userSearchInput).sendKeys(text);
    }

    /**
     * Clicks "Add" for a specific available user. The row-level {@code data-test} repeats per
     * user, so the generic button step (which would match every "Add") can't target one row.
     */
    public void clickAddForUser(String name) {

        WebElement user = getDriver().findElement(By.xpath("//div[normalize-space(text())='" + name + "']"));
        waitUntilVisible(By.xpath("//div[normalize-space(text())='" + name + "']"));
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
        searchInviteUser(group,"group");
        clickAddForUser(group);
    }

    /** Names in the selected-participants (right) list. */
    public List<String> getParticipantNames() {
        return driver.findElements(By.cssSelector(
                        "app-create-survey-step-three "
                                + "div[aria-label='Selected Participants'] "
                                + "div[role='listitem'] > span.flex-grow-1"
                )).stream()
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
            case "Co-Authors" -> By.cssSelector("[data-test='survey-step1-coauthors-multiselect']");
            case "Participants" -> By.cssSelector("[data-test='survey-step3-user-search-input']");
            default -> throw new IllegalArgumentException("Unknown survey wizard control: " + control);
        };
    }

    // --- Additions for testcase automation (N103, N116, N137, N139, N141, N142, N192, N193,
    //     N197, N204, N231, N282-N287, N322-N324, N330, N339) ---
    //
    // Wizard-stage readers and option editing. Per the page-object rules a multi-stage wizard is
    // exempt from the size guideline and may expose stage-scoped readers even for a single
    // scenario: the locators below are scoped by wizard stage, question index or modal, so
    // hoisting them into step definitions would leak the wizard's internal structure.

    // --- Step 2: per-question structural edit rules (N282-N286) ---

    /**
     * True when the question at the given 1-based index offers its Type dropdown. Only custom
     * questions in Add mode or in a Draft expose it; template-sourced, EA-sourced and any
     * question on a non-Draft survey must not.
     */
    public boolean isTypeSelectorVisible(int questionNum) {
        return !driver.findElements(By.cssSelector(
                "ng-select[data-test='survey-step2-question-type-dropdown-" + questionNum + "']")).isEmpty();
    }

    /** True when the option rows of a choice question are editable (Add Option link enabled). */
    public boolean areOptionsEditable(int questionNum) {
        List<WebElement> addLinks = driver.findElements(
                By.cssSelector("[data-test='survey-step2-add-option-link-" + questionNum + "']"));
        if (addLinks.isEmpty()) {
            return false;
        }
        WebElement link = addLinks.get(0);
        String cls = link.getAttribute("class");
        return link.isEnabled() && (cls == null || !cls.contains("disable"));
    }

    /** True when the Required toggle of the given question can be changed. */
    public boolean isRequiredToggleEditable(int questionNum) {
//        List<WebElement> toggles = driver.findElements(
//                By.cssSelector("[data-test='survey-step2-question-required-toggle-" + questionNum + "'] input,"
//                        + " [data-test='survey-step2-question-required-toggle-" + questionNum + "']"));
        List<WebElement> toggles = driver.findElements(
                By.cssSelector("[data-test='survey-step2-required-toggle-"+questionNum+"']"));
        if (toggles.isEmpty()) {
            return false;
        }
        WebElement toggle = toggles.get(0);
        return toggle.isEnabled() && toggle.getAttribute("disabled") == null;
    }

    /** Toggles the Required switch of the given question. */
    public void setQuestionRequired(int questionNum, boolean required) {
//        WebElement toggle = WaitUtils.waitForClickable(By.cssSelector(
//                "[data-test='survey-step2-question-required-toggle-" + questionNum + "'] input"));
        WebElement toggle = WaitUtils.waitForClickable(By.cssSelector(
                "[data-test='survey-step2-required-toggle-"+questionNum+"']"));
        if (toggle.isSelected() != required) {
            ActionUtils.scroll(toggle);
            toggle.click();
        }
    }

    // --- Step 2: option add / remove on an existing question (N322-N324) ---

    /** Appends a new option row to a choice question and fills it. */
    public void addOption(int questionNum, String value) {
        // Count the existing rows BEFORE adding: the new row lands at existingRows + 1, and the
        // option inputs are 1-indexed in their data-test attribute.
        int newRowIndex = optionInputs(questionNum).size() + 1;

        WebElement addOption = getDriver().findElement(
                By.cssSelector("[data-test='survey-step2-add-option-link-" + questionNum + "']"));
        ActionUtils.scroll(addOption);
        WaitUtils.waitForClickable(addOption).click();

        WebElement input = WaitUtils.waitUntilVisible(By.cssSelector(
                "input[data-test='survey-step2-option-input-" + questionNum + "-" + newRowIndex + "']"));
        input.clear();
        input.sendKeys(value);
    }

    /** Removes the option row holding the given value from a choice question. */
    public void removeOption(int questionNum, String value) {
        List<WebElement> options = optionInputs(questionNum);
        for (int i = 0; i < options.size(); i++) {
            if (value.equals(options.get(i).getAttribute("value"))) {
                WebElement remove = getDriver().findElement(By.cssSelector(
                        "[data-test='survey-step2-option-remove-button-"
                                + questionNum + "-" + (i + 1) + "']"));
//                WebElement remove = getDriver().findElement(By.cssSelector(
//                        "[data-test='survey-step2-remove-option-link-"
//                                + questionNum + "-" + (i + 1) + "']"));
                ActionUtils.scroll(remove);
                WaitUtils.waitForClickable(remove).click();
                return;
            }
        }
        throw new IllegalArgumentException(
                "Option '" + value + "' not found on question " + questionNum);
    }

    /** Current option values of a choice question, in display order. */
    public List<String> getOptions(int questionNum) {
        return optionInputs(questionNum).stream()
                .map(e -> e.getAttribute("value"))
                .filter(v -> v != null && !v.trim().isEmpty())
                .map(String::trim)
                .collect(Collectors.toList());
    }

    private List<WebElement> optionInputs(int questionNum) {
        return driver.findElements(By.cssSelector(
                "input[data-test^='survey-step2-option-input-" + questionNum + "-']"));
    }

    // --- Step 2: design preview interactivity (N116) ---

    /**
     * True when the Design-step preview control of a question accepts input. The author must not
     * be able to answer their own survey from Step 2, so this must be false for every type.
     */
    public boolean isDesignPreviewInputInteractive(String questionText) {
        WebElement card = driver.findElement(By.xpath(
                "//app-create-survey-step-two//div[contains(@class,'question-item')]"
                        + "[.//input[@value='" + questionText + "']]"));
        List<WebElement> previews = card.findElements(By.cssSelector(
                ".question-preview input, .question-preview textarea, .preview-control input"));
        return previews.stream()
                .anyMatch(e -> e.isEnabled() && e.getAttribute("readonly") == null);
    }

    // --- Step 4: preview & summary (N141, N142, N210, N330) ---

    /** True when every Step-4 preview control renders read-only inside a disabled fieldset. */
    public boolean isPreviewReadOnly() {
        WaitUtils.waitForAppReady();

        List<WebElement> controls = driver.findElements(By.cssSelector(
                "app-create-survey-step-four input,"
                        + " app-create-survey-step-four textarea,"
                        + " app-create-survey-step-four ng-select"
        ));

        if (controls.isEmpty()) return false;

        for (WebElement control : controls) {

            WebElement fieldset = null;

            try {
                fieldset = control.findElement(By.xpath("./ancestor::fieldset[1]"));
            } catch (Exception ignored) {
            }

            boolean insideDisabledFieldset =
                    fieldset != null &&
                            fieldset.getAttribute("disabled") != null;

            boolean readonly =
                    "true".equalsIgnoreCase(control.getAttribute("readonly"));

            boolean ariaDisabled =
                    "true".equalsIgnoreCase(control.getAttribute("aria-disabled"));

            boolean ngSelectDisabled =
                    control.getAttribute("class") != null &&
                            control.getAttribute("class").contains("ng-select-disabled");

            boolean nativeDisabled =
                    control.getAttribute("disabled") != null;

            if (!insideDisabledFieldset
                    && !readonly
                    && !ariaDisabled
                    && !ngSelectDisabled
                    && !nativeDisabled) {

                System.out.println(
                        "Editable control found: "
                                + control.getTagName()
                                + " | type=" + control.getAttribute("type")
                                + " | aria-label=" + control.getAttribute("aria-label")
                                + " | class=" + control.getAttribute("class")
                );

                return false;
            }
        }

        return true;
    }

    /** Badge shown on the Step-4 preview header, e.g. "Preview (read-only)". */
    public String getPreviewBadgeText() {
        return WaitUtils.waitUntilVisible(
                By.cssSelector("app-create-survey-step-four .badge")).getText().trim();
    }

    /** Summary values rendered on Step 4, keyed by their label. */
    public Map<String, String> getSummaryValues() {
        WaitUtils.waitForAppReady();
        Map<String, String> summary = new LinkedHashMap<>();
        for (WebElement row : driver.findElements(By.cssSelector(
                "app-create-survey-step-four .summary-item, app-create-survey-step-four .summary-row"))) {
            List<WebElement> parts = row.findElements(By.cssSelector("span, div"));
            if (parts.size() >= 2) {
                summary.put(parts.get(0).getText().trim(), parts.get(1).getText().trim());
            }
        }
        return summary;
    }

    /** True when the Step-4 preview header overflows its container (name too long to render). */
    public boolean isPreviewHeaderOverflowing() {
        WebElement header = WaitUtils.waitUntilVisible(By.cssSelector("app-create-survey-step-four .survey-header h5"));

        Long scrollWidth = (Long) ((JavascriptExecutor) driver)
                .executeScript("return arguments[0].scrollWidth;", header);

        Long clientWidth = (Long) ((JavascriptExecutor) driver)
                .executeScript("return arguments[0].clientWidth;", header);

        return scrollWidth > clientWidth;
    }

    // --- Step 1: field persistence, placeholders, template grouping (N197, N204, N231, N339) ---

    /** Step-1 field values as currently rendered, keyed by field label. */
    public Map<String, String> getStep1Values() {
        WaitUtils.waitForAppReady();
        Map<String, String> values = new LinkedHashMap<>();
        values.put("Survey Name", attributeOf(By.cssSelector("[data-test='survey-step1-name-input']"), "value"));
        values.put("Description", attributeOf(descriptionArea, "value"));
        values.put("Start Date", attributeOf(By.cssSelector("[controlname='startDate'] input"), "value"));
        values.put("End Date", attributeOf(By.cssSelector("[controlname='endDate'] input"), "value"));
        values.put("Template", textOf(By.cssSelector("[data-test='survey-step1-template-dropdown'] .ng-value-label")));
        values.put("Co-Authors", textOf(By.cssSelector("[data-test='survey-step1-coauthor-dropdown'] .ng-value-label")));
        List<WebElement> toggle = driver.findElements(By.cssSelector("[data-test='survey-step1-email-toggle']"));
        values.put("Email Notifications", toggle.isEmpty() ? "" : String.valueOf(toggle.get(0).isSelected()));
        return values;
    }

    /** Placeholder text of a named Step-1 control (co-author / participant selectors). */
    public String getControlPlaceholder(String control) {

        WebElement element = WaitUtils.waitUntilVisible(wizardControl(control));

        String placeholder = element.getAttribute("placeholder");

        if (placeholder == null || placeholder.trim().isEmpty()) {
            List<WebElement> placeholderElement =
                    element.findElements(By.cssSelector(".ng-placeholder"));

            placeholder = placeholderElement.isEmpty()
                    ? ""
                    : placeholderElement.get(0).getText();
        }

        return placeholder.trim();
    }

    /** Optgroup heading a template sits under in the Step-1 template selector. */
    public String getTemplateGroupFor(String templateName) {
        waitForAppReady();
        WebElement option = WaitUtils.waitUntilVisible(By.xpath(
                "//ng-dropdown-panel//span[normalize-space()='" + templateName + "']"));
//        WebElement group = option.findElement(By.xpath(
//                "./preceding::div[contains(@class,'ng-optgroup')][1]"));
        WebElement group = option.findElement(By.xpath(
                "./preceding::div[@role='group'][1]/span[normalize-space()]"));
        return group.getText().trim();
    }

    /** True when the wizard opened against an existing survey rather than a blank Create. */
    public boolean isEditModeFor(String surveyName) {
        try {
            String value = WaitUtils.waitUntilVisible(
                    By.cssSelector("[data-test='survey-step1-name-input']")).getAttribute("value");
            return surveyName.equals(value == null ? "" : value.trim());
        } catch (Exception e) {
            return false;
        }
    }

    // --- Step 3: participant picker (N137, N192, N193) ---

    /** Names currently offered by the available-participants picker. */
    public List<String> getPickerNames() {
        WaitUtils.waitForAppReady();
        return driver.findElements(By.cssSelector(
                        "app-create-survey-step-three div[role='listitem'] div[aria-hidden='true']")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** Section headings the picker groups its options under ("Users", "User Groups"). */
    public List<String> getPickerSectionNames() {
        WaitUtils.waitForAppReady();
        return driver.findElements(By.cssSelector(
                        ".invite-panel a[data-test^='survey-step3-']")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** True when the picker shows its no-match empty state. */
    public boolean isPickerEmptyStateShown() {
        return isElementDisplayed(By.xpath(
                "//app-create-survey-step-three"
                        + "//app-nodata"
                        + "//div[normalize-space()='No users match your search']"
        ));
    }

    /** Type ("User" / "User Group") recorded against a selected invitee. */
    public String getParticipantType(String name) {
        WebElement row = WaitUtils.waitUntilVisible(By.xpath(
                "//div[@aria-label='Selected Participants']"
                        + "//div[@role='listitem']"
                        + "[.//span[normalize-space()='" + name + "']]"
        ));

        List<WebElement> badge = row.findElements(
                By.cssSelector(".badge")
        );

        return badge.isEmpty() ? "User" : badge.get(0).getText().trim();
    }

    // --- Step 2 element modal: search, badges, attribute metadata (N138, N139, N255-N258, N264) ---

    /** Types a name/alias into the element search field of the attribute modal. */
    public void searchElements(String nameOrAlias) {
        WebElement box = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-attr-element-search-input']"));
        box.clear();
        box.sendKeys(nameOrAlias);
    }

    /** Selects a Type and a Stereotype in the element search filters. */
    public void filterElements(String type, String stereotype) {
        selectNgOption("[data-test='survey-attr-element-type-dropdown']", type);
        selectNgOption("[data-test='survey-attr-element-stereotype-dropdown']", stereotype);
    }

    /** Element names currently listed by the modal's result datatable. */
    public List<String> getElementResults() {
        WaitUtils.waitForCommonLoader();
        return driver.findElements(By.cssSelector(
                        "[data-test='survey-attr-element-table'] tbody tr td:nth-child(2)")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /** Current text held by the element search field (empty after Clear Filters). */
    public String getElementSearchText() {
        String value = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-attr-element-search-input']")).getAttribute("value");
        return value == null ? "" : value.trim();
    }

    /** Attribute names offered for one element in the modal's Attributes step. */
    public List<String> getAttributeNamesForElement(String elementName) {
        expandElement(elementName);
        return driver.findElements(By.cssSelector(
                        "input[data-test='survey-attr-attribute-checkbox']")).stream()
                .map(e -> e.getAttribute("data-test-name"))
                .filter(n -> n != null && !n.trim().isEmpty())
                .collect(Collectors.toList());
    }

    /** True when a tagged value with the given name is listed at all (MDG read access). */
    public boolean isAttributeListed(String attributeName) {
        waitForAppReady();
        waitForCommonLoader();
        return !driver.findElements(By.cssSelector(
                "input[data-test-name='" + attributeName + "']")).isEmpty();
    }

    /** Type badge text rendered beside a tagged value in the attribute modal. */
    public String getAttributeTypeBadge(String attributeName) {
        WebElement row = WaitUtils.waitUntilVisible(By.xpath(
                "//input[@data-test-name='" + attributeName + "']/ancestor::*[self::div][2]"));
        return row.findElement(By.cssSelector("[aria-label^='type:'], .type-badge")).getText().trim();
    }

    /** Attribute names grouped by element type on the modal's Summary step. */
    public Map<String, List<String>> getAttributeSummaryByType() {
        Map<String, List<String>> summary = new LinkedHashMap<>();
        for (WebElement group : driver.findElements(By.cssSelector(
                "[data-test='survey-attr-summary-group'], .summary-group"))) {
            String type = group.findElement(By.cssSelector(".group-title, h6")).getText().trim();
            List<String> attributes = group.findElements(By.cssSelector(".summary-attribute, li")).stream()
                    .map(e -> e.getText().trim())
                    .filter(t -> !t.isEmpty())
                    .collect(Collectors.toList());
            summary.put(type, attributes);
        }
        return summary;
    }

    /**
     * True when the attribute modal rendered without an error banner. A single failing FQName
     * tagged-value fetch must be treated as empty rather than aborting the whole modal.
     */
    public boolean isAttributeModalHealthy() {
        waitForAppReady();
        return isElementDisplayed(By.cssSelector("ngb-modal-window"))
                && driver.findElements(By.cssSelector(
                        "ngb-modal-window .error-state, ngb-modal-window .alert-danger")).isEmpty();
    }

    private void selectNgOption(String dropdownSelector, String value) {
        WaitUtils.waitForClickable(By.cssSelector(dropdownSelector)).click();
        WaitUtils.waitForClickable(By.xpath(
                "//ng-dropdown-panel//span[normalize-space()='" + value + "']")).click();
    }

    private String attributeOf(By locator, String attribute) {
        List<WebElement> found = driver.findElements(locator);
        if (found.isEmpty()) {
            return "";
        }
        String value = found.get(0).getAttribute(attribute);
        return value == null ? "" : value.trim();
    }

    private String textOf(By locator) {
        List<WebElement> found = driver.findElements(locator);
        return found.isEmpty() ? "" : found.get(0).getText().trim();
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
