package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * Create Survey wizard (Survey Manager module) — models the wizard stepper and the
 * Step 1 "Basic Details" form as exposed by create-survey.html.
 *
 * Reuse-first: buttons (Next / Save Draft / Cancel) use the generic
 * {@code User click "{button}" (button|icon)} step; Survey Name uses
 * {@code User enter {string} into {string}} (field "Survey Name *"); the Template and
 * Co-Authors ng-selects use the component dropdown steps (Dropdown.TEMPLATE /
 * Dropdown.CO_AUTHORS); the Email Notifications toggle uses the toggle step
 * (Toggle.SURVEY_EMAIL_NOTIFICATIONS). Only genuinely non-reusable actions live here.
 */
public class CreateSurveyPage extends BasePage {

    // --- Locators ---
    private final By pageRoot        = By.cssSelector("app-create-survey-page");
    private final By wizardStages    = By.cssSelector("app-wizard .w-stage");
    private final By activeStage     = By.cssSelector("app-wizard .w-stage.active");
    private final By descriptionArea = By.cssSelector("[data-test='survey-step1-description-textarea'] textarea");
    private final By startDateInput  = By.cssSelector("[data-test='survey-step1-start-date-datepicker'] input");
    private final By endDateInput    = By.cssSelector("[data-test='survey-step1-end-date-datepicker'] input");
    private final By startDateToggle = By.cssSelector("[data-test='survey-step1-start-date-datepicker'] button");
    private final By endDateToggle   = By.cssSelector("[data-test='survey-step1-end-date-datepicker'] button");

    // Step 2 — Design (id 'cdk-drop-list-N' is CDK-generated; use the class instead)
    private final By designRoot        = By.cssSelector("app-create-survey-step-two");
    private final By surveyHeaderName  = By.cssSelector("app-create-survey-step-two .survey-header h5");
    private final By dueDateText       = By.cssSelector("app-create-survey-step-two .survey-header p");
    private final By noQuestionsMsg    = By.cssSelector("app-create-survey-step-two .preview-no-questions");
    private final By addQuestionLink   = By.cssSelector("[data-test='survey-step2-add-question-link']");
    private final By gatherElementLink = By.cssSelector("[data-test='survey-step2-gather-element-link']");

    // Step 3 — Invite (ngb-nav-* ids are dynamic; target tabs by data-test / aria-label)
    private final By inviteRoot        = By.cssSelector("app-create-survey-step-three");
    private final By inviteMessage     = By.cssSelector("[data-test='survey-step3-message-textarea'] textarea");
    private final By userSearchInput   = By.cssSelector("[data-test='survey-step3-user-search-input'] input");
    private final By availableUsersList= By.cssSelector("app-create-survey-step-three .invite-inner-content");
    private final By selectedHeader    = By.cssSelector("app-create-survey-step-three .invite-selected-header span[role='heading']");
    private final By noParticipantsMsg = By.cssSelector("app-create-survey-step-three .invite-selected-content .text-muted");

    // Step 4 — Preview (read-only enforced by the wrapping fieldset[disabled])
    private final By previewRoot       = By.cssSelector("app-create-survey-step-four");
    private final By previewFieldset   = By.cssSelector("app-create-survey-step-four fieldset.survey-design-page[disabled]");
    private final By previewBadge      = By.cssSelector("app-create-survey-step-four .badge-preview");
    private final By previewName       = By.cssSelector("app-create-survey-step-four .survey-header h5");
    private final By previewDueDate    = By.cssSelector("app-create-survey-step-four .survey-header p");
    private final By previewQuestions  = By.cssSelector("app-create-survey-step-four .question-item");

    public CreateSurveyPage(WebDriver driver) {
        super(driver);
    }

    // --- Wizard stepper ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    /** Label of the currently active wizard stage (e.g. "Basic Details"). */
    public String getActiveStageName() {
        return WaitUtils.waitUntilVisible(activeStage).getText().trim();
    }

    /** True when a wizard stage with the given label is present (e.g. "Preview"). */
    public boolean isStageDisplayed(String stageName) {
        By stage = By.xpath(
                "//app-wizard//div[contains(@class,'w-stage') and normalize-space()='" + stageName + "']");
        return isElementDisplayed(stage);
    }

    /** All wizard stage labels, in order. */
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

    /** Opens the End Date calendar popup. See {@link #openStartDatePicker()} for the deferral note. */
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

    /** Survey name shown in the Design-step header (carried over from Step 1). */
    public String getSurveyHeaderName() {
        return WaitUtils.waitUntilVisible(surveyHeaderName).getText().trim();
    }

    /** Due-date line in the Design-step header (e.g. "Due: 16/7/2026"). */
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

    /** Types into the available-users search box (no {@code <label>}, so the generic input step can't target it). */
    public void searchInviteUser(String text) {
        WaitUtils.waitUntilVisible(userSearchInput).clear();
        driver.findElement(userSearchInput).sendKeys(text);
    }

    /** True when the given user appears in the left (available) list. */
    public boolean isUserAvailableToInvite(String name) {
        return isElementDisplayed(availableUserRow(name));
    }

    /**
     * Clicks "Add" for a specific available user. The row-level {@code data-test} repeats per
     * user, so the generic button step (which would match every "Add") can't target one row.
     */
    public void clickAddForUser(String name) {
        By addBtn = By.xpath(
                "//div[contains(@class,'contributor-strip')][.//div[normalize-space()='" + name + "']]"
                        + "//app-button-theme[@data-test='survey-step3-user-add-button']//button");
        WaitUtils.waitForClickable(addBtn).click();
    }

    /** Full "Selected Participants (N)" header text. */
    public String getSelectedParticipantsHeader() {
        return WaitUtils.waitUntilVisible(selectedHeader).getText().trim();
    }

    /** Parsed participant count from the "Selected Participants (N)" header. */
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

    /** True when the whole preview is read-only, i.e. the wrapping fieldset carries @disabled. */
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

    /** All question texts in order (question number prefix and required '*' stripped). */
    public List<String> getPreviewQuestionTexts() {
        return driver.findElements(By.cssSelector(
                        "app-create-survey-step-four .question-item .preview-q-text")).stream()
                .map(e -> e.getText().replace("*", "").trim())
                .collect(Collectors.toList());
    }

    /** Question text for the 1-based question index (question number prefix and required '*' stripped). */
    public String getPreviewQuestionText(int index) {
        By q = By.xpath("(//app-create-survey-step-four//span[contains(@class,'preview-q-text')])[" + index + "]");
        return WaitUtils.waitUntilVisible(q).getText().replace("*", "").trim();
    }

    /** True when the 1-based question is marked required (has the '*' asterisk). */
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

    /** True when the answer control of the 1-based question is disabled (read-only). */
    public boolean isAnswerControlDisabled(int index) {
        By control = By.xpath(
                "(//app-create-survey-step-four//div[contains(@class,'preview-answer-area')])[" + index + "]"
                        + "//*[contains(@aria-label,' preview')]");
        return !WaitUtils.waitUntilVisible(control).isEnabled();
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
