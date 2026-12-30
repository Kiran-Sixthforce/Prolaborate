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

    private final By pageRoot        = By.cssSelector("app-create-survey-page");
    private final By descriptionArea = By.cssSelector("[data-test='survey-step1-description-textarea']");

    private final By designRoot        = By.cssSelector("app-create-survey-step-two");
    private final By addQuestionLink   = By.cssSelector("[data-test='survey-step2-add-question-link']");
    private final By gatherElementLink = By.cssSelector("[data-test='survey-step2-gather-element-link']");

    private final By inviteMessage     = By.cssSelector("textarea[data-test='survey-step3-message-textarea']");

    private final By designQuestions      = By.cssSelector("app-create-survey-step-two .question-item");
    private final By designQuestionTitles = By.xpath("//input[contains(@data-test,'survey-step2-question-input-')]");

    public CreateSurveyPage(WebDriver driver) {
        super(driver);
    }

    public boolean isPageDisplayed() {
        return isElementDisplayed(pageRoot);
    }

    public void enterDescription(String description) {
        WaitUtils.waitUntilVisible(descriptionArea).clear();
        driver.findElement(descriptionArea).sendKeys(description);
    }

    public void enterInviteMessage(String message) {
        WaitUtils.waitUntilVisible(inviteMessage).clear();
        driver.findElement(inviteMessage).sendKeys(message);
    }

    public void searchInviteUser(String text,String type) {
        By userSearchInput = By.cssSelector("[data-test='survey-step3-"+type+"-search-input']");
        WaitUtils.waitUntilVisible(userSearchInput).clear();
        driver.findElement(userSearchInput).sendKeys(text);
    }

    public void clickAddForUser(String name) {

        WebElement user = getDriver().findElement(By.xpath("//div[normalize-space(text())='" + name + "']"));
        waitUntilVisible(By.xpath("//div[normalize-space(text())='" + name + "']"));
        ActionUtils.mouseHover(user);
        waitForClickable(By.xpath("//div[normalize-space(text())='" + name + "']/following::span[1]")).click();// add user in review
    }

    public int getQuestionCount() {
        WaitUtils.waitUntilVisible(designRoot);
        return driver.findElements(designQuestions).size();
    }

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

    public void updateQuestion(int questionNum, String text) {

        WebElement input = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-step2-question-input-"+questionNum+"']"));
        input.clear();
        input.sendKeys(text);

    }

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

    public List<String> getQuestionOrder() {
        return driver.findElements(designQuestionTitles).stream()
                .map(e -> e.getAttribute("value").trim())
                .collect(Collectors.toList());
    }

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

    public boolean isQuestionEditable(int index) {
        By qInput = By.xpath("(//app-create-survey-step-two//div[contains(@class,'question-item')]"
                + "//*[@contenteditable='true' or self::input or self::textarea])[" + index + "]");
        try {
            return WaitUtils.waitUntilVisible(qInput).isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    public void addParticipantGroup(String group) {
        By groupsTab = By.xpath("//app-create-survey-step-three//a[normalize-space()='User Groups']");
        WaitUtils.waitForClickable(groupsTab).click();
        searchInviteUser(group,"group");
        clickAddForUser(group);
    }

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

    public String getDateValidationError(String field) {
        String dataTest = "Start Date".equalsIgnoreCase(field)
                ? "startDate"
                : "endDate";
        By err = By.xpath("//*[@controlname='"+dataTest+"']//following-sibling::div[contains(@class,'form-error-msg')]");
        return WaitUtils.waitUntilVisible(err).getText().trim();
    }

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

    public void openAttributeModal() {
        WaitUtils.waitForClickable(gatherElementLink).click();
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
    }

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

    public boolean isTypeSelectorVisible(int questionNum) {
        return !driver.findElements(By.cssSelector(
                "ng-select[data-test='survey-step2-question-type-dropdown-" + questionNum + "']")).isEmpty();
    }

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

    public boolean isRequiredToggleEditable(int questionNum) {

        List<WebElement> toggles = driver.findElements(
                By.cssSelector("[data-test='survey-step2-required-toggle-"+questionNum+"']"));
        if (toggles.isEmpty()) {
            return false;
        }
        WebElement toggle = toggles.get(0);
        return toggle.isEnabled() && toggle.getAttribute("disabled") == null;
    }

    public void setQuestionRequired(int questionNum, boolean required) {

        WebElement toggle = WaitUtils.waitForClickable(By.cssSelector(
                "[data-test='survey-step2-required-toggle-"+questionNum+"']"));
        if (toggle.isSelected() != required) {
            ActionUtils.scroll(toggle);
            toggle.click();
        }
    }

    public void addOption(int questionNum, String value) {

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

    public void removeOption(int questionNum, String value) {
        List<WebElement> options = optionInputs(questionNum);
        for (int i = 0; i < options.size(); i++) {
            if (value.equals(options.get(i).getAttribute("value"))) {
                WebElement remove = getDriver().findElement(By.cssSelector(
                        "[data-test='survey-step2-option-remove-button-" + questionNum + "-" + (i + 1) + "']"));
                ActionUtils.scroll(remove);
                WaitUtils.waitForClickable(remove).click();
                return;
            }
        }
        throw new IllegalArgumentException(
                "Option '" + value + "' not found on question " + questionNum);
    }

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

    public boolean isDesignPreviewInputInteractive(String questionText) {
        WebElement card = driver.findElement(By.xpath(
                "//app-create-survey-step-two//div[contains(@class,'question-item')]"
                        + "[.//input[@value='" + questionText + "']]"));
        List<WebElement> previews = card.findElements(By.cssSelector(
                ".question-preview input, .question-preview textarea, .preview-control input"));
        return previews.stream()
                .anyMatch(e -> e.isEnabled() && e.getAttribute("readonly") == null);
    }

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

    public String getPreviewBadgeText() {
        return WaitUtils.waitUntilVisible(
                By.cssSelector("app-create-survey-step-four .badge")).getText().trim();
    }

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

    public boolean isPreviewHeaderOverflowing() {
        WebElement header = WaitUtils.waitUntilVisible(By.cssSelector("app-create-survey-step-four .survey-header h5"));

        Long scrollWidth = (Long) ((JavascriptExecutor) driver)
                .executeScript("return arguments[0].scrollWidth;", header);

        Long clientWidth = (Long) ((JavascriptExecutor) driver)
                .executeScript("return arguments[0].clientWidth;", header);

        return scrollWidth > clientWidth;
    }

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

    public String getTemplateGroupFor(String templateName) {
        waitForAppReady();
        WebElement option = WaitUtils.waitUntilVisible(By.xpath(
                "//ng-dropdown-panel//span[normalize-space()='" + templateName + "']"));

        WebElement group = option.findElement(By.xpath(
                "./preceding::div[@role='group'][1]/span[normalize-space()]"));
        return group.getText().trim();
    }

    public boolean isEditModeFor(String surveyName) {
        try {
            String value = WaitUtils.waitUntilVisible(
                    By.cssSelector("[data-test='survey-step1-name-input']")).getAttribute("value");
            return surveyName.equals(value == null ? "" : value.trim());
        } catch (Exception e) {
            return false;
        }
    }

    public List<String> getPickerNames() {
        WaitUtils.waitForAppReady();
        return driver.findElements(By.cssSelector(
                        "app-create-survey-step-three div[role='listitem'] div[aria-hidden='true']")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public List<String> getPickerSectionNames() {
        WaitUtils.waitForAppReady();
        return driver.findElements(By.cssSelector(
                        ".invite-panel a[data-test^='survey-step3-']")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isPickerEmptyStateShown() {
        return isElementDisplayed(By.xpath(
                "//app-create-survey-step-three"
                        + "//app-nodata"
                        + "//div[normalize-space()='No users match your search']"
        ));
    }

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

    public void searchElements(String nameOrAlias) {
        WebElement box = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-attr-element-search-input']"));
        box.clear();
        box.sendKeys(nameOrAlias);
    }

    public void filterElements(String type, String stereotype) {
        selectNgOption("[data-test='survey-attr-element-type-dropdown']", type);
        selectNgOption("[data-test='survey-attr-element-stereotype-dropdown']", stereotype);
    }

    public List<String> getElementResults() {
        WaitUtils.waitForCommonLoader();
        return driver.findElements(By.cssSelector(
                        "[data-test='survey-attr-element-table'] tbody tr td:nth-child(2)")).stream()
                .map(e -> e.getText().trim())
                .filter(t -> !t.isEmpty())
                .collect(Collectors.toList());
    }

    public String getElementSearchText() {
        String value = WaitUtils.waitUntilVisible(
                By.cssSelector("[data-test='survey-attr-element-search-input']")).getAttribute("value");
        return value == null ? "" : value.trim();
    }

    public List<String> getAttributeNamesForElement(String elementName) {
        expandElement(elementName);
        return driver.findElements(By.cssSelector(
                        "input[data-test='survey-attr-attribute-checkbox']")).stream()
                .map(e -> e.getAttribute("data-test-name"))
                .filter(n -> n != null && !n.trim().isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isAttributeListed(String attributeName) {
        waitForAppReady();
        waitForCommonLoader();
        return !driver.findElements(By.cssSelector(
                "input[data-test-name='" + attributeName + "']")).isEmpty();
    }

    public String getAttributeTypeBadge(String attributeName) {
        WebElement row = WaitUtils.waitUntilVisible(By.xpath(
                "//input[@data-test-name='" + attributeName + "']/ancestor::*[self::div][2]"));
        return row.findElement(By.cssSelector("[aria-label^='type:'], .type-badge")).getText().trim();
    }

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
