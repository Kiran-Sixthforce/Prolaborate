package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static prolaborate.core.driver.DriverManager.getDriver;

/**
 * Survey Detail → Responses tab: aggregated responses, the EA "Current Value" column and the
 * Apply to Model control, plus per-participant response viewing and the Export tooltip.
 * <p>
 * Split from {@link SurveyDetailPage} deliberately: Overview and Responses are two distinct
 * screens behind one route, and keeping both on one class would push it past the page-object
 * size guideline while mixing two unrelated locator sets. Overview reads stay on
 * {@code SurveyDetailPage}; everything scoped to the Responses tab lives here.
 * <p>
 * Reuse-first: switching to the tab uses the existing {@code User select {string} tab} step, the
 * Export button uses {@code User click "{button}" (button|icon)}, and applying a recommended
 * value stays on the shipped {@code User applies recommended value to model for source {string}
 * attribute {string}} step in {@code SurveyManagerSteps}. Only the reads with no reusable
 * equivalent live here.
 * <p>
 * Locator provenance: {@code app-survey-detail-responses} and the source/attribute block
 * addressing follow the shipped {@code SurveyManagerSteps} Apply-to-Model implementation. The
 * Current Value, Apply-button and participant-response selectors are PROVISIONAL — there is no
 * {@code .ai/dom} snapshot of the Responses tab. Recapture and correct these if they miss.
 */
public class SurveyResponsesPage extends BasePage {

    /**
     * Confirmed against the shipped SurveyWizardSteps Apply-to-Model implementation.
     */
    private final By responseCards = By.cssSelector(".response-card");

    /**
     * PROVISIONAL — no DOM snapshot of the Responses tab exists yet.
     */
    private final By currentValue = By.cssSelector(".resp-col--ea .resp-col-value");
    private final By applyButton = By.xpath(".//button[normalize-space()='Apply to Model']");
    private final By exportButton = By.xpath(
            "//button[normalize-space()='Export' or @aria-label='Export']");

    public SurveyResponsesPage(WebDriver driver) {
        super(driver);
    }

    // --- EA-linked question reads (N144, N265-N268, N274, N276, N277, N309, N318, N338) ---

    /**
     * Current EA value shown for an element-sourced question. Read after Apply to Model to
     * confirm the tagged value round-tripped, and before it to confirm read access.
     */
    public String getCurrentValue(String sourceElement, String attribute) {

        WebElement webElement = questionBlock(sourceElement, attribute);
        return webElement.findElement(currentValue).getText().trim();
    }

    /**
     * True when the question block exposes a Current Value column. Only EA-linked questions
     * (those with a source element) carry one; custom questions must not.
     */
    public boolean hasCurrentValueColumn(String questionText) {

        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();

        WebElement card = driver.findElements(responseCards).stream()
                .filter(c -> c.getText().contains(questionText))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException(
                        "Question not found on the Responses tab: " + questionText));

        boolean currentValuePresent = card.findElements(
                By.xpath(".//div[contains(@class,'resp-col-label') and normalize-space()='Current Value']")
        ).stream().anyMatch(WebElement::isDisplayed);

        System.out.println("Searching for question: " + questionText);
        System.out.println("Question found: " +
                card.findElement(By.cssSelector(".response-card-header")).getText().trim());
        System.out.println("Current Value column present: " + currentValuePresent);

        return currentValuePresent;
    }

    public String getCurrentValue(String questionText) {

        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();

        WebElement card = driver.findElements(responseCards).stream()
                .filter(c -> c.getText().contains(questionText))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException(
                        "Question not found on the Responses tab: " + questionText));

        WebElement currentValue = card.findElement(
                By.xpath(".//div[contains(@class,'resp-col-label') and normalize-space()='Current Value']")
        ).findElement(
                By.xpath("./following-sibling::div[contains(@class,'resp-col-value')]")
        );

        String value = currentValue.getText().trim();

        System.out.println("Searching for question: " + questionText);
        System.out.println("Question found: " +
                card.findElement(By.cssSelector(".response-card-header"))
                        .getText().trim());
        System.out.println("Current Value: " + value);

        return value;
    }


    /**
     * True when the Apply to Model control is offered for the given EA-linked question. It is
     * hidden when the source element was deleted, the tagged value left the MDG profile, or no
     * recommended value exists.
     */
    public boolean isApplyToModelAvailable(String sourceElement, String attribute) {
        try {
            WebElement block = questionBlock(sourceElement, attribute);
            return !block.findElements(applyButton).isEmpty()
                    && block.findElement(applyButton).isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Message rendered in place of Apply to Model when the question's element is unavailable.
     */
    public String getApplyUnavailableMessage(String sourceElement, String attribute) {
        return questionBlock(sourceElement, attribute).findElement(By.cssSelector(
                "[data-test='survey-response-apply-message'], .apply-unavailable")).getText().trim();
    }

    // --- Participant response viewing (N123, N171, N172) ---

    /**
     * Opens one participant's individual answers from the aggregated Responses view.
     */
    public void openParticipantResponses(String participant) {
        WaitUtils.waitForClickable(By.xpath(
                "//app-survey-detail-responses//*[normalize-space()='" + participant + "']"
                        + "/ancestor::tr[1]//*[@title='View' or @aria-label='View'"
                        + " or normalize-space()='View']")).click();
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
    }

    /**
     * True when the opened participant answers render read-only (no editable control).
     */
    public boolean isParticipantResponseReadOnly() {
        WaitUtils.waitForAppReady();
        List<WebElement> editable = driver.findElements(By.cssSelector(
                "app-survey-detail-responses input:not([disabled]):not([readonly]),"
                        + " app-survey-detail-responses textarea:not([disabled]):not([readonly])"));
        return editable.isEmpty();
    }

    /**
     * True when the aggregated Responses view holds any answer for the given participant. Used
     * to assert that a participant's saved-progress draft is NOT visible to the author.
     */
    public boolean hasResponseFor(String participant) {
        WaitUtils.waitForAppReady();
        return !driver.findElements(By.xpath(
                "//app-survey-detail-responses//*[normalize-space()='" + participant + "']")).isEmpty();
    }

    // --- Export (N342) ---

    /**
     * Tooltip text describing the Export action, revealed on hover.
     */
    public String getExportTooltip() {
        WebElement button = WaitUtils.waitUntilVisible(exportButton);
        ActionUtils.mouseHover(button);
        String title = button.getAttribute("title");
        if (title != null && !title.trim().isEmpty()) {
            return title.trim();
        }
        String ariaLabel = button.getAttribute("aria-label");
        if (ariaLabel != null && !ariaLabel.trim().isEmpty()) {
            return ariaLabel.trim();
        }
        return WaitUtils.waitUntilVisible(
                By.cssSelector("ngb-tooltip-window, .tooltip-inner, [role='tooltip']")).getText().trim();
    }

    /**
     * True when the Export button can take keyboard focus.
     */
    public boolean isExportKeyboardFocusable() {
        WebElement button = WaitUtils.waitUntilVisible(exportButton);
        String tabIndex = button.getAttribute("tabindex");
        return !"-1".equals(tabIndex);
    }

    // --- Private Helpers ---

    /**
     * Response card for one element-sourced question, addressed by source element + attribute.
     * The {@code .response-card} / {@code .response-card-header} structure and the
     * {@code "Source: <element>"} header convention are confirmed against the shipped
     * {@code SurveyWizardSteps.findGeneratedResponseCard(...)} implementation.
     */
    private WebElement questionBlock(String sourceElement, String attribute) {

        List<WebElement> cards = driver.findElements(responseCards);

        for (WebElement card : cards) {

            String header = card.findElement(By.cssSelector(".response-card-header")).getText().trim();

            boolean sourceMatches = header.contains("Source: " + sourceElement);

            boolean attributeMatches = header.toLowerCase().contains(attribute.toLowerCase());

            if (sourceMatches && attributeMatches) return card;
        }
        throw new IllegalArgumentException(
                "Response card not found. Source: " + sourceElement + ", Attribute: " + attribute);

    }

    public Map<String, String> getUserAnswers() {

        List<WebElement> rows = driver.findElements(
                By.cssSelector(".modal-question-row"));

        Map<String, String> answers = new LinkedHashMap<>();

        for (WebElement row : rows) {

            String question = row.findElement(
                    By.cssSelector(".modal-q-label .ms-1")).getText().trim();

            String answer = "";

            List<WebElement> textAnswer = row.findElements(
                    By.cssSelector(".modal-answer-text"));

            if (!textAnswer.isEmpty()) {
                answer = textAnswer.get(0).getText().trim();
            } else {

                List<WebElement> badges = row.findElements(
                        By.cssSelector(".modal-answer-badge:not(.modal-answer-badge--inactive)"));

                if (!badges.isEmpty()) {
                    answer = badges.stream()
                            .map(e -> e.getText().trim())
                            .filter(s -> !s.isEmpty())
                            .collect(Collectors.joining(", "));
                } else {

                    List<WebElement> rating = row.findElements(
                            By.cssSelector("[aria-label^='Rate ']"));

                    if (!rating.isEmpty()) {
                        answer = rating.get(0)
                                .getAttribute("aria-label")
                                .replaceAll(".*Rate (\\d+) of (\\d+) stars.*", "$1");
                    }
                }
            }

            answers.put(question, answer);
        }

        return answers;
    }

    public String verifyNoResponsesYetForAllQuestions() {

        List<WebElement> cards = getDriver().findElements(By.cssSelector(".response-card"));

        if (cards.isEmpty()) return null;

        for (WebElement card : cards) {

            String question = card.findElement(By.cssSelector(".response-card-header")).getAttribute("aria-label");

            WebElement responsesColumn = card.findElement(
                    By.xpath(".//div[contains(@class,'resp-col')][.//div[normalize-space()='Responses']]"));

            return responsesColumn.getText().trim();
        }
        return null;
    }

    public void verifyDeletedUserIsShownAsArchivedUser(String expectedAnswer) {

        WebElement archivedResponse = getDriver().findElement(
                By.cssSelector("span[aria-label^='Responses: Archived User:']")
        );

        String actualAriaLabel = archivedResponse.getAttribute("aria-label");

        String expectedAriaLabel =
                "Responses: Archived User: " + expectedAnswer;

        if (!actualAriaLabel.equals(expectedAriaLabel)) {
            throw new AssertionError(
                    "Expected: " + expectedAriaLabel
                            + " but found: " + actualAriaLabel
            );
        }
    }


}
