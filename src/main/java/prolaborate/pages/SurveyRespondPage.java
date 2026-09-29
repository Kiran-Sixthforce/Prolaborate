package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * Survey Respond page — the participant-facing screen reached from My Surveys or from
 * the header Surveys dropdown, used to answer, save progress and submit a survey.

 * Reuse-first: the Save Progress / Submit buttons use the generic
 * {@code User click "{button}" (button|icon)} step, navigation uses
 * {@code User open top menu {string}} + {@code User (select|unselect) from dropdown {string}},
 * and answering itself stays on the existing {@code User answers the survey:} DataTable step
 * in {@code SurveyManagerSteps} (that logic predates this page object and is left in place).

 * Only stage-scoped reads live here: the locators below need the response page's internal
 * structure (per-question card scoping, header badge, progress bar), so hoisting them into
 * step definitions would leak that structure — the same exception already applied to
 * {@link CreateSurveyPage}'s preview readers.

 * Locator provenance: the {@code .respond-questions .question-card}, {@code .q-body} and
 * {@code data-test="survey-respond-*"} selectors are confirmed against the shipped
 * {@code SurveyManagerSteps.answerQuestion(...)} implementation. The header badge, progress
 * bar and banner selectors are PROVISIONAL — there is no {@code .ai/dom} snapshot of the
 * respond page; recapture and correct these against the live app if they miss.
 */
public class SurveyRespondPage extends BasePage {

    private final By questionCards = By.cssSelector(".respond-questions .question-card");

    private final By headerBadge      = By.cssSelector(".respond-header .badge, .survey-header .badge");
    private final By progressLabel    = By.cssSelector(".respond-card .respond-progress-count");

    public SurveyRespondPage(WebDriver driver) {
        super(driver);
    }

    // --- Page state ---

    /** Text of the respond header badge (e.g. a due date, "Starts on ...", "Completed", "Closed"). */
    public String getHeaderBadgeText() {
        return WaitUtils.waitUntilVisible(headerBadge).getText().trim();
    }

    /** Progress bar label, e.g. "2 of 5 answered". */
    public String getProgressText() {
        return WaitUtils.waitUntilVisible(progressLabel).getText().trim();
    }

    // --- Answer reads ---

    /**
     * Current answer held by the question whose text matches, whatever control renders it.
     * Used to assert that partial answers survived Save Progress or a survey close.
     */
    public String getAnswer(String question) {

        WebElement card = getQuestionCard(question);

        // 1. Text input answers - editable mode
        List<WebElement> inputs = card.findElements(
                By.cssSelector("input[data-test^='survey-respond-answer-input']")
        );

        if (!inputs.isEmpty()) {
            String value = inputs.get(0).getAttribute("value");

            if (value != null && !value.trim().isEmpty()) {
                return value.trim();
            }
        }

        // 2. Textarea answers
        List<WebElement> areas = card.findElements(By.tagName("textarea"));

        if (!areas.isEmpty()) {
            String value = areas.get(0).getAttribute("value");

            if (value != null && !value.trim().isEmpty()) {
                return value.trim();
            }
        }

        // 3. Radio / checkbox answers
        List<WebElement> checked = card.findElements(
                By.cssSelector(
                        "input[type='radio']:checked, " +
                                "input[type='checkbox']:checked"
                )
        );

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

        // 4. Multi-select answers
        List<WebElement> chosen = card.findElements(
                By.cssSelector(".ng-select .ng-value-label")
        );

        if (!chosen.isEmpty()) {
            return chosen.stream()
                    .map(e -> e.getText().trim())
                    .collect(Collectors.joining(","));
        }

        // 5. Star rating
        List<WebElement> filledStars = card.findElements(
                By.cssSelector(
                        "[data-test^='survey-respond-star'].filled, " +
                                "[data-test^='survey-respond-star'].active"
                )
        );

        if (!filledStars.isEmpty()) {
            return String.valueOf(filledStars.size());
        }

        // 6. Read-only / retained answers
        List<WebElement> viewAnswers = card.findElements(
                By.cssSelector(".view-answer-box")
        );

        if (!viewAnswers.isEmpty()) {
            return viewAnswers.get(0).getText().trim();
        }

        return "";
    }

    public String getReadOnlyAnswer(String questionText) {

        WebElement card = getQuestionCard(questionText);

        // Short Answer / Paragraph / Date
        List<WebElement> answerBoxes =
                card.findElements(By.cssSelector(".view-answer-box"));

        if (!answerBoxes.isEmpty()) {
            return answerBoxes.get(0).getText().trim();
        }

        // Multiple Choice / Single Choice
        List<WebElement> selectedOptions =
                card.findElements(By.cssSelector(
                        "input[type='checkbox']:checked, " +
                                "input[type='radio']:checked"
                ));

        if (!selectedOptions.isEmpty()) {

            StringBuilder selected = new StringBuilder();

            for (WebElement option : selectedOptions) {

                String label = labelFor(card, option);

                if (selected.length() > 0) {
                    selected.append(",");
                }

                selected.append(label);
            }

            return selected.toString();
        }

        // Rating
        List<WebElement> filledStars =
                card.findElements(By.cssSelector(
                        "[data-test^='survey-respond-star'].star--filled"
                ));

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

    // --- Private Helpers ---

    private WebElement getQuestionCard(String questionText) {
        WaitUtils.waitForAppReady();
        return driver.findElements(questionCards)
                .stream()
                .filter(c ->
                        c.findElement(By.cssSelector(".q-body"))
                                .getText().trim().equals(questionText))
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

}
