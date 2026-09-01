package prolaborate.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import prolaborate.utils.WaitUtils;

import java.util.List;
import java.util.stream.Collectors;

/**
 * Survey Templates page — reached with the existing
 * {@code User open "Templates" from the Survey sidebar} step
 * ({@code survey-sidebar-templates-link}). Shows a System Templates section listing the four
 * shipped templates and a Custom Templates section for templates saved from a survey.

 * Reuse-first: opening the page, the breadcrumb assertion
 * ({@code Breadcrumbs should shown {string}}), the Cancel / Use This Template buttons
 * ({@code {string} button should be visible}) and the delete confirmation
 * ({@code User click "Delete Anyway" in model window}) all reuse existing steps. Saving a
 * survey as a template is composed entirely from existing generic steps in the feature file
 * (row More menu -> dropdown -> name input -> Save), so no action method is needed here.

 * Locator provenance: {@code survey-manage-template-card} is confirmed from
 * {@code .ai/dom/manage-survey.html}; the page root, section headings and preview-modal
 * selectors are PROVISIONAL — there is no {@code .ai/dom} snapshot of the Templates page or
 * its preview modal. Recapture and correct if they miss.
 */
public class SurveyTemplatesPage extends BasePage {

    private final By systemSection   = By.xpath("//h4[normalize-space(text())='System Templates']");
    private final By customSection   = By.xpath("//h4[normalize-space(text())='Custom Templates']");
    private final By systemCards     = By.xpath("//div[@data-test='survey-templates-system-card']//h5");
    private final By customCards     = By.xpath("//div[@data-test='survey-templates-custom-card']//h5");

    // --- Preview modal ---

    private final By previewModal = By.cssSelector("ngb-modal-window .modal-content");

    private final By previewHeader = By.cssSelector("ngb-modal-window .modal-header h4[role='heading']");

    private final By previewMetadata = By.cssSelector("ngb-modal-window .modal-header + div[aria-label*='questions']");

    private final By previewRows = By.cssSelector("ngb-modal-window div.question-preview[role='group']");

    public SurveyTemplatesPage(WebDriver driver) {
        super(driver);
    }

    // --- Page state ---

    public boolean isSystemSectionDisplayed() {
        return isElementDisplayed(systemSection);
    }

    public boolean isCustomSectionDisplayed() {
        return isElementDisplayed(customSection);
    }

    /** Names of the templates listed under System Templates, in order. */
    public List<String> getSystemTemplateNames() {
        return cardNames(systemCards);
    }

    /** Names of the templates listed under Custom Templates, in order. */
    public List<String> getCustomTemplateNames() {
        return cardNames(customCards);
    }

    public boolean isTemplateListed(String name) {
        return isElementDisplayed(templateCard(name));
    }

    // --- Template actions ---

    /** Opens a template's preview modal by clicking its card. */
    public void openTemplatePreview(String name) {
        WaitUtils.waitForClickable(templateCard(name)).click();
        WaitUtils.waitForAppReady();
    }

    /**
     * True when a delete control is offered for the given template. System templates must not
     * expose one; custom templates must.
     */
    public boolean isDeleteAvailableForTemplate(String name) {
        return isElementDisplayed(deleteControl(name));
    }

    /** Clicks the per-template delete control; the confirm dialog is handled by an existing step. */
    public void deleteTemplate(String name) {
        WaitUtils.waitForClickable(deleteControl(name)).click();
    }

    /** How many times a template with the given name appears under Custom Templates. */
    public int countCustomTemplate(String name) {
        return (int) getCustomTemplateNames().stream()
                .filter(n -> n.equalsIgnoreCase(name))
                .count();
    }

    private By deleteControl(String name) {
        return By.xpath("//div[contains(@data-test,'survey-templates-') and h5[text()='"+name+"']]/span[@data-test='survey-templates-custom-delete-button']/fa-icon");
    }

    // --- Preview modal reads ---

    public boolean isPreviewDisplayed() {
        return isElementDisplayed(previewModal);
    }

    public String getPreviewHeaderText() {
        return WaitUtils.waitUntilVisible(previewHeader)
                .getText()
                .trim();
    }

    public String getPreviewMetadata() {
        return WaitUtils.waitUntilVisible(previewMetadata)
                .getText()
                .trim();
    }

    public String getPreviewMetadataAriaLabel() {
        return WaitUtils.waitUntilVisible(previewMetadata)
                .getAttribute("aria-label");
    }

    public int getPreviewQuestionCount() {
        WaitUtils.waitUntilVisible(previewModal);

        return driver.findElements(previewRows).size();
    }

    public List<String> getPreviewQuestionRows() {
        WaitUtils.waitUntilVisible(previewModal);

        return driver.findElements(previewRows)
                .stream()
                .map(e -> e.getAttribute("aria-label"))
                .filter(t -> t != null && !t.trim().isEmpty())
                .map(t -> t.replaceAll("\\s+", " ").trim())
                .collect(Collectors.toList());
    }

    // --- Private Helpers ---

    private List<String> cardNames(By cards) {
        WaitUtils.waitForAppReady();
        return driver.findElements(cards).stream()
                .map(e -> {
                    String label = e.getAttribute("aria-label");
                    if (label != null && !label.isEmpty()) {
                        // aria-label is "<Name> - <N> questions" on the shipped template cards
                        return label.split(" - ")[0].trim();
                    }
                    return e.getText().trim();
                })
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    private String templateCardXpath(String name) {
        return "//div[contains(@data-test,'survey-templates-')]//h5[text()='"+name+"']";
    }

    private By templateCard(String name) {
        return By.xpath(templateCardXpath(name));
    }

    private boolean isElementDisplayed(By locator) {
        try {
            return WaitUtils.waitUntilVisible(locator).isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}
