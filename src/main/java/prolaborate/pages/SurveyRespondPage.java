package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.WaitUtils;

import java.util.List;

/**
 * Survey Respond page — the participant-facing screen reached from My Surveys or from
 * the header Surveys dropdown, used to answer, save progress and submit a survey.
 * <p>
 * Reuse-first: the Save Progress / Submit buttons use the generic
 * {@code User click "{button}" (button|icon)} step, navigation uses
 * {@code User open top menu {string}} + {@code User (select|unselect) from dropdown {string}},
 * and answering itself stays on the existing {@code User answers the survey:} DataTable step
 * in {@code SurveyManagerSteps} (that logic predates this page object and is left in place).
 * <p>
 * Only stage-scoped reads live here: the locators below need the respond page's internal
 * structure (per-question card scoping, header badge, progress bar), so hoisting them into
 * step definitions would leak that structure — the same exception already applied to
 * {@link CreateSurveyPage}'s preview readers.
 * <p>
 * Locator provenance: the {@code .respond-questions .question-card}, {@code .q-body} and
 * {@code data-test="survey-respond-*"} selectors are confirmed against the shipped
 * {@code SurveyManagerSteps.answerQuestion(...)} implementation. The header badge, progress
 * bar and banner selectors are PROVISIONAL — there is no {@code .ai/dom} snapshot of the
 * respond page; recapture and correct these against the live app if they miss.
 */
public class SurveyRespondPage extends BasePage {

    // --- Locators (confirmed against SurveyManagerSteps.answerQuestion) ---
    private final By pageRoot = By.cssSelector("app-survey-respond-page, .respond-questions");
    private final By questionCards = By.cssSelector(".respond-questions .question-card");

    // --- Locators (PROVISIONAL — no DOM snapshot for this screen) ---
    private final By readOnlyFieldset = By.cssSelector(".respond-questions fieldset[disabled]");
    private final By headerBadge = By.cssSelector(".respond-header .badge, .survey-header .badge");
    private final By progressLabel = By.cssSelector(".respond-progress .progress-label, .respond-header .progress-text");
    private final By bannerMessage = By.cssSelector(".respond-banner, .respond-questions .alert, app-nodata-block p");
    private final By submitButton = By.xpath("//button[normalize-space()='Submit']");

    public SurveyRespondPage(WebDriver driver) {
        super(driver);
    }

    // --- Page state ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    /**
     * True when the response can no longer be edited — either the questions are wrapped in a
     * disabled fieldset (the pattern already used by the wizard Preview stage) or no Submit
     * control is offered. Used by the Completed / Closed read-only view checks.
     */
    public boolean isReadOnly() {
        if (isElementDisplayed(readOnlyFieldset)) {
            return true;
        }
        return !isElementDisplayed(submitButton);
    }

    /**
     * Text of the respond header badge (e.g. a due date, "Starts on ...", "Completed", "Closed").
     */
    public String getHeaderBadgeText() {
        return WaitUtils.waitUntilVisible(headerBadge).getText().trim();
    }

    /**
     * Progress bar label, e.g. "2 of 5 answered".
     */
    public String getProgressText() {
        return WaitUtils.waitUntilVisible(progressLabel).getText().trim();
    }

    /**
     * Banner / gate message shown instead of the answer form (e.g. survey not yet open).
     */
    public String getBannerMessage() {
        return WaitUtils.waitUntilVisible(bannerMessage).getText().trim();
    }

    public int getQuestionCount() {
        WaitUtils.waitForAppReady();
        return driver.findElements(questionCards).size();
    }

    // --- Answer reads ---

    /**
     * Current answer held by the question whose text matches, whatever control renders it.
     * Used to assert that partial answers survived Save Progress or a survey close.
     */
    public String getAnswer(String questionText) {
        WebElement card = getQuestionCard(questionText);

        List<WebElement> inputs = card.findElements(
                By.cssSelector("[data-test^='survey-respond-answer-input'] input, input"));
        if (!inputs.isEmpty()) {
            String value = inputs.get(0).getAttribute("value");
            if (value != null && !value.trim().isEmpty()) {
                return value.trim();
            }
        }

        List<WebElement> areas = card.findElements(By.tagName("textarea"));
        if (!areas.isEmpty()) {
            String value = areas.get(0).getAttribute("value");
            if (value != null && !value.trim().isEmpty()) {
                return value.trim();
            }
        }

        List<WebElement> checked = card.findElements(
                By.cssSelector("input[type='radio']:checked, input[type='checkbox']:checked"));
        if (!checked.isEmpty()) {
            StringBuilder selected = new StringBuilder();
            for (WebElement box : checked) {
                if (selected.length() > 0) {
                    selected.append(",");
                }
                selected.append(labelFor(card, box));
            }
            return selected.toString();
        }

        List<WebElement> chosen = card.findElements(By.cssSelector(".ng-select .ng-value-label"));
        if (!chosen.isEmpty()) {
            return chosen.get(0).getText().trim();
        }

        List<WebElement> filledStars = card.findElements(
                By.cssSelector("[data-test^='survey-respond-star'].filled, [data-test^='survey-respond-star'].active"));
        if (!filledStars.isEmpty()) {
            return String.valueOf(filledStars.size());
        }

        return "";
    }

    /**
     * Types free text into the Short Answer / Paragraph control of the given question.
     * The shipped {@code User answers the survey:} DataTable step cannot carry a
     * whitespace-only value (Cucumber trims table cells), so the whitespace-handling testcase
     * drives the field through here instead.
     */
    public void enterAnswer(String questionText, String value) {
        WebElement card = getQuestionCard(questionText);

        List<WebElement> areas = card.findElements(By.tagName("textarea"));
        WebElement field = areas.isEmpty()
                ? card.findElement(By.tagName("input"))
                : areas.get(0);

        field.clear();
        field.sendKeys(value);
    }

    /**
     * True when the given question is rendered on the respond page at all.
     */
    public boolean isQuestionDisplayed(String questionText) {
        try {
            return getQuestionCard(questionText).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    // --- Private Helpers ---

    private WebElement getQuestionCard(String questionText) {
        WaitUtils.waitForAppReady();
        return driver.findElements(questionCards).stream()
                .filter(c -> c.findElement(By.cssSelector(".q-body")).getText().trim().equals(questionText))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException(
                        "Question not found on the respond page: " + questionText));
    }

    private String labelFor(WebElement card, WebElement control) {
        String id = control.getAttribute("id");
        if (id != null && !id.isEmpty()) {
            List<WebElement> labels = card.findElements(By.cssSelector("label[for='" + id + "']"));
            if (!labels.isEmpty()) {
                return labels.get(0).getText().trim();
            }
        }
        return control.getAttribute("value") == null ? "" : control.getAttribute("value").trim();
    }

    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}
