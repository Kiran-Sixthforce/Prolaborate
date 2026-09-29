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

/**
 * Create Survey wizard (Survey Manager module) — models the wizard stepper and the
 * Step 1 "Basic Details" form as exposed by create-survey.html.
 * <p>
 * Reuse-first: buttons (Next / Save Draft / Cancel) use the generic
 * {@code User click "{button}" (button|icon)} step; Survey Name uses
 * {@code User enter {string} into {string}} (field "Survey Name *"); the Template and
 * Co-Authors ng-selects use the component dropdown steps (Dropdown.TEMPLATE /
 * Dropdown.CO_AUTHORS); the Email Notifications toggle uses the toggle step
 * (Toggle.SURVEY_EMAIL_NOTIFICATIONS). Only genuinely non-reusable actions live here.
 */
public class CreateSurveyPage extends BasePage {

    // --- Locators ---
    private final By pageRoot = By.cssSelector("app-create-survey-page");
    private final By wizardStages = By.cssSelector("app-wizard .w-stage");
    private final By activeStage = By.cssSelector("app-wizard .w-stage.active");
    private final By descriptionArea = By.cssSelector("[data-test='survey-step1-description-textarea']");
    private final By startDateInput = By.cssSelector("[data-test='survey-step1-start-date-datepicker'] input");
    private final By endDateInput = By.cssSelector("[data-test='survey-step1-end-date-datepicker'] input");
    private final By startDateToggle = By.cssSelector("[data-test='survey-step1-start-date-datepicker'] button");
    private final By endDateToggle = By.cssSelector("[data-test='survey-step1-end-date-datepicker'] button");

    // Step 2 — Design (id 'cdk-drop-list-N' is CDK-generated; use the class instead)
    private final By designRoot = By.cssSelector("app-create-survey-step-two");
    private final By surveyHeaderName = By.cssSelector("app-create-survey-step-two .survey-header h5");
    private final By dueDateText = By.cssSelector("app-create-survey-step-two .survey-header p");
    private final By noQuestionsMsg = By.cssSelector("app-create-survey-step-two .preview-no-questions");
    private final By addQuestionLink = By.cssSelector("[data-test='survey-step2-add-question-link']");
    private final By gatherElementLink = By.cssSelector("[data-test='survey-step2-gather-element-link']");

    // Step 3 — Invite (ngb-nav-* ids are dynamic; target tabs by data-test / aria-label)
    private final By inviteRoot = By.cssSelector("app-create-survey-step-three");
    private final By inviteMessage = By.cssSelector("[data-test='survey-step3-message-textarea'] textarea");
    private final By userSearchInput = By.cssSelector("[data-test='survey-step3-user-search-input']");
    private final By availableUsersList = By.cssSelector("app-create-survey-step-three .invite-inner-content");
    private final By selectedHeader = By.cssSelector("app-create-survey-step-three .invite-selected-header span[role='heading']");
    private final By noParticipantsMsg = By.cssSelector("app-create-survey-step-three .invite-selected-content .text-muted");

    // Step 4 — Preview (read-only enforced by the wrapping fieldset[disabled])
    private final By previewRoot = By.cssSelector("app-create-survey-step-four");
    private final By previewFieldset = By.cssSelector("app-create-survey-step-four fieldset.survey-design-page[disabled]");
    private final By previewBadge = By.cssSelector("app-create-survey-step-four .badge-preview");
    private final By previewName = By.cssSelector("app-create-survey-step-four .survey-header h5");
    private final By previewDueDate = By.cssSelector("app-create-survey-step-four .survey-header p");
    private final By previewQuestions = By.cssSelector("app-create-survey-step-four .question-item");

    // --- Additions for testcase automation (N013, N016, N018-N022) ---
    private final By designQuestions = By.cssSelector("app-create-survey-step-two .question-item");
    private final By designQuestionTitles = By.xpath("//input[contains(@data-test,'survey-step2-question-input-')]");
    private final By questionTextInput = By.xpath("//input[@aria-label='Question 1 Question text']");
    private final By addOptionBtn = By.cssSelector("[data-test='survey-step2-add-option-link-3']");
    private final By optionInputs = By.cssSelector("[data-test='survey-step2-option-input'] input");
    private final By publishSuccess = By.xpath("//*[contains(@class,'toast-success') or contains(normalize-space(),'published successfully')]");
    private final By choiceValidation = By.cssSelector(".choice-validation-error, .options-error");

    public CreateSurveyPage(WebDriver driver) {
        super(driver);
    }

    // --- Wizard stepper ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    /**
     * Label of the currently active wizard stage (e.g. "Basic Details").
     */
    public String getActiveStageName() {
        return WaitUtils.waitUntilVisible(activeStage).getText().trim();
    }

    /**
     * True when a wizard stage with the given label is present (e.g. "Preview").
     */
    public boolean isStageDisplayed(String stageName) {
        By stage = By.xpath(
                "//app-wizard//div[contains(@class,'w-stage') and normalize-space()='" + stageName + "']");
        return isElementDisplayed(stage);
    }

    /**
     * All wizard stage labels, in order.
     */
    public List<String> getStageNames() {
        return driver.findElements(wizardStages).stream()
                .map(e -> e.getText().trim())
                .collect(Collectors.toList());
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

    public boolean isStartDateFieldDisplayed() {
        return isElementDisplayed(startDateInput);
    }

    public boolean isEndDateFieldDisplayed() {
        return isElementDisplayed(endDateInput);
    }

    /**
     * Opens the Start Date calendar popup. Selecting a concrete date is intentionally not
     * implemented yet — the datepicker popup markup is absent from create-survey.html (only
     * the readonly input + calendar toggle are provided). The existing
     * {@code User select start date {string}} step is deliberately NOT reused: it targets
     * {@code placeholder='Start Date'} on the chart-timeline calendar, a different widget.
     */
    public void openStartDatePicker() {
        WaitUtils.waitForClickable(startDateToggle).click();
    }

    /**
     * Opens the End Date calendar popup. See {@link #openStartDatePicker()} for the deferral note.
     */
    public void openEndDatePicker() {
        WaitUtils.waitForClickable(endDateToggle).click();
    }

    // --- Step 2: Design ---
    // Clicking "+ Add Question" / "+ Gather Input for Element" and Next/Save Draft/Cancel is
    // reused via the generic {@code User click "{button}" (button|icon)} step (buildLocator
    // matches these <a role="button"> links by aria-label or visible text). Only the
    // verification/state reads that have no reusable equivalent live here.

    public boolean isDesignStepDisplayed() {
        return isElementDisplayed(designRoot);
    }

    /**
     * Survey name shown in the Design-step header (carried over from Step 1).
     */
    public String getSurveyHeaderName() {
        return WaitUtils.waitUntilVisible(surveyHeaderName).getText().trim();
    }

    /**
     * Due-date line in the Design-step header (e.g. "Due: 16/7/2026").
     */
    public String getDueDateText() {
        return WaitUtils.waitUntilVisible(dueDateText).getText().trim();
    }

    public boolean isNoQuestionsMessageDisplayed() {
        return isElementDisplayed(noQuestionsMsg);
    }

    public String getNoQuestionsMessage() {
        return WaitUtils.waitUntilVisible(noQuestionsMsg).getText().trim();
    }

    public boolean isAddQuestionLinkDisplayed() {
        return isElementDisplayed(addQuestionLink);
    }

    public boolean isGatherElementLinkDisplayed() {
        return isElementDisplayed(gatherElementLink);
    }

    // --- Step 3: Invite ---
    // Tab switching (Individual Users / User Groups) and Next/Save Draft/Cancel are reused via
    // the generic {@code User click "{button}" (button|icon)} step (buildLocator matches the
    // tabs by aria-label). The {@code User select {string} tab} step is NOT used — it expects a
    // <span> child, but these ngb-nav tabs hold their label as direct text.

    public boolean isInviteStepDisplayed() {
        return isElementDisplayed(inviteRoot);
    }

    /**
     * Enters the custom invite message. The generic {@code User enter {string} into {string}}
     * step cannot drive this field: it is a {@code <textarea>} with no companion {@code <input>}.
     */
    public void enterInviteMessage(String message) {
        WaitUtils.waitUntilVisible(inviteMessage).clear();
        driver.findElement(inviteMessage).sendKeys(message);
    }

    /**
     * Types into the available-users search box (no {@code <label>}, so the generic input step can't target it).
     */
    public void searchInviteUser(String text) {
        WaitUtils.waitUntilVisible(userSearchInput).clear();
        driver.findElement(userSearchInput).sendKeys(text);
    }

    /**
     * True when the given user appears in the left (available) list.
     */
    public boolean isUserAvailableToInvite(String name) {
        return isElementDisplayed(availableUserRow(name));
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

    /**
     * Full "Selected Participants (N)" header text.
     */
    public String getSelectedParticipantsHeader() {
        return WaitUtils.waitUntilVisible(selectedHeader).getText().trim();
    }

    /**
     * Parsed participant count from the "Selected Participants (N)" header.
     */
    public int getSelectedParticipantsCount() {
        String header = getSelectedParticipantsHeader();
        return Integer.parseInt(header.replaceAll("\\D+", ""));
    }

    public boolean isNoParticipantsMessageDisplayed() {
        return isElementDisplayed(noParticipantsMsg);
    }

    public String getNoParticipantsMessage() {
        return WaitUtils.waitUntilVisible(noParticipantsMsg).getText().trim();
    }

    private By availableUserRow(String name) {
        return By.xpath("//div[contains(@class,'invite-inner-content')]"
                + "//div[contains(@class,'contributor-strip')][.//div[normalize-space()='" + name + "']]");
    }

    // --- Step 4: Preview ---
    // Read-only preview. Nothing is typed/clicked here except the floating-bar action button,
    // which is reused via the generic {@code User click "{button}" (button|icon)} step.
    // Every answer control exposes its type through aria-label "<Type> preview".

    public boolean isPreviewStepDisplayed() {
        return isElementDisplayed(previewRoot);
    }

    public boolean isPreviewModeBadgeDisplayed() {
        return isElementDisplayed(previewBadge);
    }

    public String getPreviewBadgeText() {
        return WaitUtils.waitUntilVisible(previewBadge).getText().trim();
    }

    /**
     * True when the whole preview is read-only, i.e. the wrapping fieldset carries @disabled.
     */
    public boolean isPreviewReadOnly() {
        return isElementDisplayed(previewFieldset);
    }

    public String getPreviewSurveyName() {
        return WaitUtils.waitUntilVisible(previewName).getText().trim();
    }

    public String getPreviewDueDate() {
        return WaitUtils.waitUntilVisible(previewDueDate).getText().trim();
    }

    public int getPreviewQuestionCount() {
        WaitUtils.waitUntilVisible(previewRoot);
        return driver.findElements(previewQuestions).size();
    }

    /**
     * All question texts in order (question number prefix and required '*' stripped).
     */
    public List<String> getPreviewQuestionTexts() {
        return driver.findElements(By.cssSelector(
                        "app-create-survey-step-four .question-item .preview-q-text")).stream()
                .map(e -> e.getText().replace("*", "").trim())
                .collect(Collectors.toList());
    }

    /**
     * Question text for the 1-based question index (question number prefix and required '*' stripped).
     */
    public String getPreviewQuestionText(int index) {
        By q = By.xpath("(//app-create-survey-step-four//span[contains(@class,'preview-q-text')])[" + index + "]");
        return WaitUtils.waitUntilVisible(q).getText().replace("*", "").trim();
    }

    /**
     * True when the 1-based question is marked required (has the '*' asterisk).
     */
    public boolean isPreviewQuestionRequired(int index) {
        By asterisk = By.xpath(
                "(//app-create-survey-step-four//span[contains(@class,'preview-q-text')])[" + index + "]"
                        + "//span[contains(@class,'text-danger')]");
        return isElementDisplayed(asterisk);
    }

    /**
     * Type-appropriate format of the answer control for the 1-based question, read from the
     * control's aria-label "<Type> preview" (e.g. returns "Short Answer" for "Short Answer preview").
     */
    public String getRenderedAnswerType(int index) {
        By control = By.xpath(
                "(//app-create-survey-step-four//div[contains(@class,'preview-answer-area')])[" + index + "]"
                        + "//*[contains(@aria-label,' preview')]");
        String ariaLabel = WaitUtils.waitUntilVisible(control).getAttribute("aria-label").trim();
        return ariaLabel.replaceFirst("(?i)\\s*preview$", "").trim();
    }

    /**
     * True when the answer control of the 1-based question is disabled (read-only).
     */
    public boolean isAnswerControlDisabled(int index) {
        By control = By.xpath(
                "(//app-create-survey-step-four//div[contains(@class,'preview-answer-area')])[" + index + "]"
                        + "//*[contains(@aria-label,' preview')]");
        return !WaitUtils.waitUntilVisible(control).isEnabled();
    }

    // --- Additions: Step-2 question authoring, name validation & publish reads ---
    // Reuse-first: opening the survey, Next / Save Draft / Publish buttons and Survey Name input
    // are driven from features via existing generic steps. Only the reads/actions with no
    // reusable equivalent are added here.

    public WebElement getQuestionCard(int questionNo) {

        By questionCards = By.cssSelector(".questions-container .question-item");
        List<WebElement> cards = driver.findElements(questionCards);

        System.out.println("Cards found: " + cards.size());

        if (questionNo > cards.size()) {
            throw new RuntimeException("Question " + questionNo + " not found.");
        }

        return cards.get(questionNo - 1);
    }

    /**
     * Number of question cards currently on the Design (Step 2) view.
     */
    public int getQuestionCount() {
        WaitUtils.waitUntilVisible(designRoot);
        return driver.findElements(designQuestions).size();
    }

    /**
     * Adds a question of the given type with the given text via the "+ Add Question" menu.
     */
    public void addQuestion(int questionNum, String type, String text) {

        ActionUtils.scroll(addQuestionLink);
        WaitUtils.waitForClickable(addQuestionLink).click();

        WebElement input = WaitUtils.waitUntilVisible(By.cssSelector("[data-test='survey-step2-question-input-" + questionNum + "']"));
        input.clear();
        input.sendKeys(text);

        driver.findElement(By.cssSelector("ng-select[data-test='survey-step2-question-type-dropdown-" + questionNum + "']")).click();
        By typeOption = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + type + "']");
        WaitUtils.waitForClickable(typeOption).click();

    }

    /**
     * Adds a choice-based question and fills its options (adding option rows as needed).
     */
    public void addChoiceQuestion(int questionNum, String type, String text, List<String> options) {

        addQuestion(questionNum, type, text);

        for (int i = 0; i < options.size(); i++) {

            WebElement addOption = getDriver().findElement(By.cssSelector("[data-test='survey-step2-add-option-link-" + questionNum + "']"));

            ActionUtils.scroll(addOption);
            WaitUtils.waitForClickable(addOption).click();

            WebElement input = getDriver().findElement(By.cssSelector("input[data-test='survey-step2-option-input-" + questionNum + "-" + (i + 1) + "']"));
            input.clear();
            input.sendKeys(options.get(i));
        }
    }

    public boolean isPublishSuccessful() {
        return isElementDisplayed(publishSuccess);
    }

    public String getChoiceValidationMessage() {
        return WaitUtils.waitUntilVisible(choiceValidation).getText().trim();
    }

    /**
     * Drag-reorders a question so {@code source} is dropped above {@code target}.
     */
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

    /**
     * Question titles in current visual order on the Design step.
     */
    public List<String> getQuestionOrder() {
        return driver.findElements(designQuestionTitles).stream()
                .map(e -> e.getAttribute("value").trim())
                .collect(Collectors.toList());
    }

    /**
     * True when the "+ Add Question" control is enabled (Draft); false when locked (Active).
     */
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
                        "//span[normalize-space(text())='" + questionNumber + ".']" +
                        "//preceding-sibling::*[contains(@class,'drag-handle')]"
        );
    }

    // --- Additions: Step-1 date & Step-3 participants/co-author validations (N023-N027, N029) ---

    /**
     * True when the question at the 1-based index exposes an editable control.
     */
    public boolean isQuestionEditable(int index) {
        By qInput = By.xpath("(//app-create-survey-step-two//div[contains(@class,'question-item')]"
                + "//*[@contenteditable='true' or self::input or self::textarea])[" + index + "]");
        try {
            return WaitUtils.waitUntilVisible(qInput).isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Selects a concrete Start Date from the calendar popup.
     */
    public void selectStartDate(String date) {
        openStartDatePicker();
        By dateCell = By.xpath("//div[contains(@class,'datepicker') or contains(@class,'ngb-dp')]"
                + "//*[normalize-space()='" + date + "']");
        WaitUtils.waitForClickable(dateCell).click();
    }

    /**
     * Switches to the User Groups tab and adds a group as a participant.
     */
    public void addParticipantGroup(String group) {
        By groupsTab = By.xpath("//app-create-survey-step-three//a[normalize-space()='User Groups']");
        WaitUtils.waitForClickable(groupsTab).click();
        searchInviteUser(group);
        clickAddForUser(group);
    }

    /**
     * Names in the selected-participants (right) list.
     */
    public List<String> getParticipantNames() {
        return driver.findElements(By.xpath(
                        "//div[@aria-label='Selected Participants']//span[contains(@class,'flex')]")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    /**
     * True when an Active Directory group can be selected directly as a participant.
     */
    public boolean isAdGroupDirectlySelectable(String group) {
        searchInviteUser(group);
        By adRow = By.xpath("//div[contains(@class,'invite-inner-content')]"
                + "//div[contains(@class,'contributor-strip')][.//div[normalize-space()='" + group + "']]"
                + "[.//*[contains(@class,'ad-group') or contains(text(),'Active Directory')]]");
        try {
            return WaitUtils.waitUntilVisible(adRow).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Validation text shown when a user is both co-author and participant.
     */
    public String getCoAuthorParticipantConflictError() {
        By err = By.cssSelector("[data-test='coauthor-participant-conflict'], .coauthor-conflict-error, .invalid-feedback");
        return WaitUtils.waitUntilVisible(err).getText().trim();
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
        By err = By.xpath("//*[@controlname='" + dataTest + "']//following-sibling::div[contains(@class,'form-error-msg')]");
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
                    || (cssClass != null && cssClass.contains("disabled"));
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Tooltip text explaining why a structural wizard control is locked.
     */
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

    /**
     * Question type labels offered by the Step-2 question type selector.
     */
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

    /**
     * Opens the EA element attribute selection modal from the Step-2 Gather Input link.
     */
    public void openAttributeModal() {
        WaitUtils.waitForClickable(gatherElementLink).click();
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
    }

    /**
     * True when the attribute modal offers a selectable checkbox for the given tagged-value
     * type. Unsupported types (Decimal, Float, URL, File, RefGUID, Const) are not listed at all.
     */
    public boolean isAttributeTypeSelectable(String type) {
        By row = attributeTypeRow(type);
        try {
            WebElement checkbox = WaitUtils.waitUntilVisible(row)
                    .findElement(By.cssSelector("input[type='checkbox']"));
            return checkbox.isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * True when the attribute modal lists a row for the given tagged-value type at all.
     */
    public boolean isAttributeTypeListed(String type) {
        return isElementDisplayed(attributeTypeRow(type));
    }

    /**
     * The question type generated for the question at the 1-based index.
     */
    public String getGeneratedQuestionType(int index) {
        By type = By.xpath("(//app-create-survey-step-two//div[contains(@class,'question-item')])["
                + index + "]//*[contains(@class,'question-type') or contains(@class,'type-badge')]");
        return WaitUtils.waitUntilVisible(type).getText().trim();
    }

    /**
     * The originating EA attribute name shown on the source badge of a generated question.
     */
    public String getQuestionSourceBadge(int index) {
        By badge = By.xpath("(//app-create-survey-step-two//div[contains(@class,'question-item')])["
                + index + "]//*[contains(@class,'source-badge') or contains(@class,'badge-source')]");
        return WaitUtils.waitUntilVisible(badge).getText().trim();
    }

    private By attributeTypeRow(String type) {
        return By.xpath("//ngb-modal-window//*[contains(@class,'attribute-row')"
                + " or self::tr][.//*[contains(@class,'type-badge')][normalize-space()='" + type + "']"
                + " or .//*[normalize-space()='" + type + "']]");
    }

    private By wizardControl(String control) {
        switch (control) {
            case "Template selector":
                return By.cssSelector("[data-test='survey-step1-template-dropdown']");
            case "Email notifications":
                return By.cssSelector("[data-test='survey-step1-email-toggle'] input, "
                        + "[data-test='survey-step1-email-toggle']");
            case "Add Question":
                return addQuestionLink;
            case "Gather Input":
                return gatherElementLink;
            case "Question type selector":
                return By.cssSelector("app-create-survey-step-two [data-test^='survey-step2-question-type']");
            case "Delete question":
                return By.cssSelector("app-create-survey-step-two .question-item "
                        + "[data-test^='survey-step2-delete-question'], "
                        + "app-create-survey-step-two .question-item .delete-question");
            default:
                throw new IllegalArgumentException("Unknown survey wizard control: " + control);
        }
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
                "//div[@role='heading' and .//span[contains(normalize-space(),'" + elementName + " (')]]");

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
