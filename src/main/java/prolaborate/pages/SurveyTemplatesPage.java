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
 * <p>
 * Reuse-first: opening the page, the breadcrumb assertion
 * ({@code Breadcrumbs should shown {string}}), the Cancel / Use This Template buttons
 * ({@code {string} button should be visible}) and the delete confirmation
 * ({@code User click "Delete Anyway" in model window}) all reuse existing steps. Saving a
 * survey as a template is composed entirely from existing generic steps in the feature file
 * (row More menu -> dropdown -> name input -> Save), so no action method is needed here.
 * <p>
 * Locator provenance: {@code survey-manage-template-card} is confirmed from
 * {@code .ai/dom/manage-survey.html}; the page root, section headings and preview-modal
 * selectors are PROVISIONAL — there is no {@code .ai/dom} snapshot of the Templates page or
 * its preview modal. Recapture and correct if they miss.
 */
public class SurveyTemplatesPage extends BasePage {

    // --- Locators (PROVISIONAL where noted) ---
    private final By pageRoot = By.cssSelector("app-survey-templates-page");
    private final By pageTitle = By.xpath("//app-title//span[@role='heading' and normalize-space()='Survey Templates']");
    private final By systemSection = By.xpath("//*[self::div or self::section][.//*[normalize-space()='System Templates']]");
    private final By customSection = By.xpath("//*[self::div or self::section][.//*[normalize-space()='Custom Templates']]");
    private final By systemCards = By.xpath("//*[.//*[normalize-space()='System Templates']]//div[contains(@class,'survey-card')]");
    private final By customCards = By.xpath("//*[.//*[normalize-space()='Custom Templates']]//div[contains(@class,'survey-card')]");

    // Preview modal
    private final By previewModal = By.cssSelector("ngb-modal-window .template-preview, ngb-modal-window app-survey-template-preview");
    private final By previewHeader = By.cssSelector("ngb-modal-window .modal-header");
    private final By previewRows = By.cssSelector("ngb-modal-window .template-preview-question, ngb-modal-window .question-item");

    public SurveyTemplatesPage(WebDriver driver) {
        super(driver);
    }

    // --- Page state ---

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    public boolean isTitleDisplayed() {
        return isElementDisplayed(pageTitle);
    }

    public boolean isSystemSectionDisplayed() {
        return isElementDisplayed(systemSection);
    }

    public boolean isCustomSectionDisplayed() {
        return isElementDisplayed(customSection);
    }

    /**
     * Names of the templates listed under System Templates, in order.
     */
    public List<String> getSystemTemplateNames() {
        return cardNames(systemCards);
    }

    /**
     * Names of the templates listed under Custom Templates, in order.
     */
    public List<String> getCustomTemplateNames() {
        return cardNames(customCards);
    }

    public boolean isTemplateListed(String name) {
        return isElementDisplayed(templateCard(name));
    }

    // --- Template actions ---

    /**
     * Opens a template's preview modal by clicking its card.
     */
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

    /**
     * Clicks the per-template delete control; the confirm dialog is handled by an existing step.
     */
    public void deleteTemplate(String name) {
        WaitUtils.waitForClickable(deleteControl(name)).click();
    }

    /**
     * How many times a template with the given name appears under Custom Templates.
     */
    public int countCustomTemplate(String name) {
        return (int) getCustomTemplateNames().stream()
                .filter(n -> n.equalsIgnoreCase(name))
                .count();
    }

    private By deleteControl(String name) {
        return By.xpath(templateCardXpath(name)
                + "//*[self::button or self::a or self::i]"
                + "[contains(@aria-label,'Delete') or normalize-space()='Delete'"
                + " or contains(@class,'delete')]");
    }

    // --- Preview modal reads ---

    public boolean isPreviewDisplayed() {
        return isElementDisplayed(previewModal);
    }

    /**
     * Header text of the preview modal — carries the template name, question count and primary type.
     */
    public String getPreviewHeaderText() {
        return WaitUtils.waitUntilVisible(previewHeader).getText().trim();
    }

    public int getPreviewQuestionCount() {
        WaitUtils.waitUntilVisible(previewModal);
        return driver.findElements(previewRows).size();
    }

    /**
     * Full text of each previewed question row (number, text, required marker and type badge).
     */
    public List<String> getPreviewQuestionRows() {
        WaitUtils.waitUntilVisible(previewModal);
        return driver.findElements(previewRows).stream()
                .map(e -> e.getText().replaceAll("\\s+", " ").trim())
                .filter(t -> !t.isEmpty())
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
        return "//div[contains(@class,'survey-card')][@aria-label=\"" + name + "\""
                + " or starts-with(@aria-label,\"" + name + " - \")"
                + " or .//*[normalize-space()=\"" + name + "\"]]";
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
