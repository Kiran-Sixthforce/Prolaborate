package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.*;

import java.time.Duration;
import java.util.*;
import java.util.stream.Collectors;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.isDisplayed;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForCommonLoader;

/**
 * Create Survey wizard, Manage Surveys table and Survey Detail steps for TC-SURV-N044,
 * N069, N071, N077, N078, N079, N082, N083, N084, N085, N088, N090, N096, N100.

 * Kept separate from {@link SurveyManagerSteps} so the shipped survey glue is left untouched;
 * Cucumber scans the whole {@code stepDefinitions} package, so no runner change is needed.

 * Reuse-first: every click, input, dropdown, toggle, tab, table row action, breadcrumb and
 * alert assertion in the matching scenarios comes from the existing common steps. Only the
 * assertions with no reusable equivalent are defined here, and each one delegates to a page
 * object rather than carrying its own locator, except where noted.
 */
public class SurveyWizardSteps extends BaseSteps {

    // --- Create wizard: description, date validation, cancel prompt (N096, N077, N082) ---

    /**
     * The generic {@code User enter {string} into {string}} step resolves
     * {@code following::input[1]}; Description is a {@code <textarea>}, so it cannot reach it.
     * Delegates to the page method that already shipped for this reason.
     */
    @When("User enter survey description {string}")
    public void userEnterSurveyDescription(String description) {
        createSurveyPage().enterDescription(description);
    }

    /**
     * Enters a Survey Name of the given length for the max-length boundary checks. Kept as a
     * parameterized step so the feature does not have to carry five 250-to-501 character
     * literals; the field itself is the same one the generic
     * {@code User enter {string} into {string}} step drives.
     */
    @When("User enter a survey name of {int} characters")
    public void userEnterASurveyNameOfCharacters(int length) {
        String name = "A".repeat(Math.max(0, length));
        By nameInput = By.cssSelector("[data-test='survey-step1-name-input']");
        prolaborate.utils.WaitUtils.waitUntilVisible(nameInput).clear();
        getDriver().findElement(nameInput).sendKeys(name);
    }

    @Then("Survey {string} date error should be {string}")
    public void surveyFieldDateErrorShouldBe(String field, String expected) {
        assertEquals(createSurveyPage().getDateValidationError(field), expected,
                "Validation message mismatch for the '" + field + "' field");
    }

    @Then("Create Survey wizard should still be displayed")
    public void createSurveyWizardShouldStillBeDisplayed() {
        assertTrue(createSurveyPage().isPageDisplayed(),
                "User was navigated away from the Create Survey wizard");
    }

    // --- Non-draft edit locks (N078) ---

    @Then("Survey wizard control {string} should be disabled")
    public void surveyWizardControlShouldBeDisabled(String control) {
        assertTrue(createSurveyPage().isWizardControlDisabled(control),
                "Wizard control '" + control + "' is not disabled");
    }

    @Then("Survey wizard control {string} tooltip should be {string}")
    public void surveyWizardControlTooltipShouldBe(String control, String expected) {
        assertEquals(createSurveyPage().getWizardControlTooltip(control), expected,
                "Tooltip mismatch for the locked '" + control + "' control");
    }

    // --- Question type catalogue (N088) ---

    @Then("Question type selector should offer only:")
    public void questionTypeSelectorShouldOfferOnly(DataTable table) {
        List<String> offered = createSurveyPage().getQuestionTypeOptions();
        List<String> expected = table.asList();

        assertEquals(offered.size(), expected.size(),
                "Question type count mismatch. Offered: " + offered);
        assertTrue(offered.containsAll(expected),
                "Question type selector is missing " + expected + ". Offered: " + offered);
    }

    // --- Element attribute modal & smart generation (N083, N084) ---

    @When("User open the element attribute modal")
    public void userOpenTheElementAttributeModal() {
        createSurveyPage().openAttributeModal();
    }

    @Then("Attribute modal should offer the following tagged value types:")
    public void attributeModalShouldOfferTheFollowingTaggedValueTypes(DataTable table) {

        List<Map<String, String>> maps = table.asMaps(String.class, String.class);
        for (Map<String, String> row : maps) {

            String type = row.get("Type");
            boolean shouldBeOffer = Boolean.parseBoolean(row.get("Offer"));

            if (shouldBeOffer) {

                assertTrue(createSurveyPage().isAttributeTypeListed(type),
                        "Supported tagged value type '" + type + "' is not Listed");

            } else {

                assertFalse(createSurveyPage().isAttributeTypeListed(type),
                        "Unsupported tagged value type '" + type + "' should not be listed");
            }
        }
    }

    @Then("Generated questions should be:")
    public void generatedQuestionsShouldBe(DataTable table) {
        List<Map<String, String>> rows = table.asMaps(String.class, String.class);

        List<WebElement> questionCards = getDriver().findElements(By.cssSelector(".questions-container .question-item"));

        assertEquals(questionCards.size(), rows.size(), "Generated question count does not match expected count");

        for (int i = 0; i < rows.size(); i++) {

            Map<String, String> expected = rows.get(i);

            String attribute = expected.get("Attribute");
            String expectedType = expected.get("Question Type");
            String expectedSource = expected.get("Source Badge");

            WebElement card = questionCards.get(i);

            String questionText = card.findElement(By.cssSelector("input[data-test^='survey-step2-question-input']")).getAttribute("value").trim();
            String source = card.findElement(By.cssSelector(".badge-source-element")).getText().trim()
                    .replace("Source:", "").trim();

            String actualType = getGeneratedQuestionType(card);

            System.out.println("Attribute       : " + attribute);
            System.out.println("Question        : " + questionText);
            System.out.println("Expected Type   : " + expectedType);
            System.out.println("Actual Type     : " + actualType);
            System.out.println("Expected Source : " + expectedSource);
            System.out.println("Actual Source   : " + source);

            assertTrue(questionText.toLowerCase().contains(attribute.toLowerCase()), "Attribute is not represented in generated question");
            assertEquals(actualType, expectedType, "Incorrect question type for attribute: " + attribute);
            assertEquals(source, expectedSource, "Incorrect source badge for attribute: " + attribute);
        }

    }

    private String getGeneratedQuestionType(WebElement card) {

        // Dropdown
        if (!card.findElements(By.cssSelector(".q-disabled-dropdown.ng-select-single")).isEmpty()) {
            return "Dropdown";
        }

        // Single Choice
        if (!card.findElements(By.cssSelector("div[role='radiogroup']")).isEmpty()) {
            return "Single Choice";
        }

        // Short Answer
        if (!card.findElements(By.cssSelector("input[placeholder^='Short answer']")).isEmpty()) {
            return "Short answer";
        }

        // Date
        if (!card.findElements(By.cssSelector("app-date-picker")).isEmpty()) {
            return "Date";
        }

        throw new RuntimeException("Unable to determine generated question type." + "Question: " + card.findElement(By.cssSelector(".q-body")).getText());
    }

    // --- Manage Surveys table (N079, N085, N100) ---

    @Then("Survey {string} should not be listed in the Manage Surveys table")
    public void surveyShouldNotBeListedInTheManageSurveysTable(String name) {
        waitForAppReady();
        waitForCommonLoader();
        assertFalse(manageSurveysPage().isSurveyListed(name),
                "Survey '" + name + "' should not be listed in this repository");
    }

    @Then("survey {string} status badge should use style {string}")
    public void surveyStatusBadgeShouldUseStyle(String surveyName, String style) {
        waitForAppReady();
        waitForCommonLoader();

        Map<String, Map<String, String>> expectedStatusDetails = new LinkedHashMap<>();

        expectedStatusDetails.put("closed", Map.of(
                "icon", "lock",
                "color", "rgba(51, 65, 85, 1)"
        ));

        expectedStatusDetails.put("active", Map.of(
                "icon", "circle-dot",
                "color", "rgba(4, 120, 87, 1)"
        ));

        expectedStatusDetails.put("scheduled", Map.of(
                "icon", "clock",
                "color", "rgba(29, 78, 216, 1)"
        ));

        expectedStatusDetails.put("draft", Map.of(
                "icon", "pencil",
                "color", "rgba(71, 85, 105, 1)"
        ));

        String statusStyle = style.toLowerCase();

        assertTrue(
                expectedStatusDetails.containsKey(statusStyle),
                "Unknown survey status style: " + style
        );

        String expectedIcon = expectedStatusDetails
                .get(statusStyle)
                .get("icon");

        String expectedColor = expectedStatusDetails
                .get(statusStyle)
                .get("color");

        int columnIndex = TableUtil.getColumnIndex("Status");

        WebElement container = getDriver().findElement(By.xpath(
                        "//tr[.//span[normalize-space(text())='" + surveyName + "']]" +
                                "/td[" + columnIndex + "]"));

        WebElement icon = container.findElement(By.xpath(".//*[name()='svg']"));

        assertTrue(
                icon.isDisplayed(),
                style + " icon is not displayed for survey: "
                        + surveyName + "\n--TestCase Fail--"
        );

        assertEquals(
                icon.getAttribute("data-icon"),
                expectedIcon,
                "Incorrect icon displayed for " + style
                        + " status\n--TestCase Fail--"
        );

        assertEquals(
                icon.getCssValue("color"),
                expectedColor,
                "Incorrect color displayed for " + style
                        + " status\n--TestCase Fail--"
        );

        System.out.println(
                surveyName + " survey status validated successfully"
                        + " | Style: " + style
                        + " | Icon: " + expectedIcon
                        + " | Color: " + expectedColor
        );
    }

    @Then("Manage Surveys column {string} should not offer sort or filter control")
    public void manageSurveysColumnShouldNotOfferSortOrFilterControl(String column) {
        assertFalse(manageSurveysPage().hasSortOrFilterControl(column),
                "Column '" + column + "' offers a sort or filter control but should not");
    }

    // --- Survey Detail: responses & Apply to Model (N071, N090) ---

    @Then("Responses tab should not be available")
    public void responsesTabShouldNotBeAvailable() {
        waitForAppReady();
        assertFalse(surveyDetailPage().isResponsesTabAvailable(),
                "Responses tab is available but should not be for this user");
    }

    // --- Export timing (N044) ---

    /**
     * Clears any earlier copy so the export timing below measures a fresh download.
     * {@code FileUtil} owns the download folder, so no locator is involved.
     */
    @When("User clears the downloaded file {string}")
    public void userClearsTheDownloadedFile(String fileName) {
        assertTrue(FileUtil.deleteDownloadedFile(fileName),
                "Could not remove the previously downloaded '" + fileName + "'");
    }

    @Then("Downloaded file {string} should be available within {int} seconds")
    public void downloadedFileShouldBeAvailableWithinSeconds(String fileName, Integer seconds) {

        int timeout = seconds == null ? 60 : seconds;

        assertTrue(FileUtil.isFileDownloaded(fileName, timeout),
                "'" + fileName + "' was not downloaded within " + timeout + " seconds");
    }

    // --- Negative alert assertion (N069, N070) ---

    /**
     * Negative counterpart of the common {@code PB Alert message {string} should be displayed}.
     * Kept in the survey module per the skill's new-step placement rule; promote it to
     * {@code CommonUiSteps} only on request. The toast locator mirrors the one that common step
     * already uses, which is why the {@code By} lives here rather than on a page object.
     */
    @Then("PB Alert message {string} should not be displayed")
    public void pbAlertMessageShouldNotBeDisplayed(String message) {
        waitForAppReady();
        By toast = By.xpath("//app-toast//*[contains(normalize-space(),\"" + message + "\")]");
        assertFalse(isDisplayed(toast),
                "Alert message '" + message + "' was displayed but should not be");
    }

    @When("User select element {string}")
    public void userSelectElement(String elementName) {
        waitForAppReady();
        waitForCommonLoader();
        selectElement(elementName, null, null);
    }

    @When("User select element {string} with type {string} and stereotype {string}")
    public void userSelectElementWithTypeAndStereotype(String elementName, String type, String stereotype) {
        waitForAppReady();
        waitForCommonLoader();

        selectElement(elementName, type, stereotype);
    }

    public void selectElement(String elementName, String type, String stereotype) {

        if (type != null && !type.isBlank()) {
            selectType(type);
        }

        if (stereotype != null && !stereotype.isBlank()) {
            selectStereotype(stereotype);
        }

        searchElement(elementName);

        selectElementFromResults(elementName);
        getDriver().findElement(By.xpath("//span[normalize-space(text())='Clear filters']")).click();
    }

    private void searchElement(String elementName) {

        By searchInput = By.cssSelector("[data-test='survey-attr-search-input']");

        WebElement input = WaitUtils.waitUntilVisible(searchInput);

        input.clear();
        input.sendKeys(elementName);

        By searchButton = By.cssSelector("[data-test='survey-attr-search-button']");

        WaitUtils.waitForClickable(searchButton).click();
    }

    private void selectType(String type) {

        By typeDropdown = By.cssSelector("ng-select[data-test='survey-attr-type-multiselect']");

        WaitUtils.waitForClickable(typeDropdown).click();

        By typeOption = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + type + "']");

        WaitUtils.waitForClickable(typeOption).click();
    }

    private void selectStereotype(String stereotype) {

        By stereotypeDropdown = By.xpath(
                "//ng-select[@data-test='survey-attr-stereotype-multiselect']//span[@class='ng-arrow-wrapper']");

        WaitUtils.waitForClickable(stereotypeDropdown).click();

        By stereotypeOption = By.xpath("//ng-dropdown-panel//span[normalize-space()='" + stereotype + "']");

        WaitUtils.waitForClickable(stereotypeOption).click();
        WaitUtils.waitForClickable(stereotypeDropdown).click();

    }

    private void selectElementFromResults(String elementName) {

        By elementRow = By.xpath(
                "//tr[@data-test='survey-attr-element-row'][.//span[normalize-space()='"+elementName+"']]");

        WebElement row = WaitUtils.waitUntilVisible(elementRow);

        WebElement checkboxInput = row.findElement(By.cssSelector("input.p-checkbox-input"));

        ActionUtils.scroll(checkboxInput);

        if (!checkboxInput.isSelected()) {

            WebElement checkbox = row.findElement(
                    By.cssSelector("p-checkbox")
            );

            checkbox.click();
        }
    }

    @When("User select attributes for element {string}:")
    public void userSelectAttributesForElement(String elementName, List<String> attributes) {
        waitForAppReady();
        waitForCommonLoader();
        createSurveyPage().selectAttributesForElement(elementName,
                attributes);
    }

    @And("User applies recommended value to model for source {string} attribute {string}")
    public void userAppliesRecommendedValueToModel(String source, String attribute) {

        applyRecommendedValueToModel(source, attribute, null);
    }

    public void applyRecommendedValueToModel(String source, String attribute, String recommendedValue) {

        waitForCommonLoader();

        WebElement card = findGeneratedResponseCard(source, attribute);

        List<WebElement> recommendations = card.findElements(By.cssSelector(".resp-rec-value"));

        if (recommendations.isEmpty()) {
            throw new RuntimeException("No recommended value found for source: "
                            + source
                            + ", attribute: "
                            + attribute
            );
        }

        // Only one recommendation → directly Apply to Model
        if (recommendations.size() == 1) {

            System.out.println("Single recommendation found. " + "Applying directly.");

        } else {

            // Multiple recommendations → value must be provided
            if (recommendedValue == null || recommendedValue.isBlank()) {

                throw new RuntimeException(
                        "Multiple recommended values found for source: "
                                + source
                                + ", attribute: " + attribute
                                + ". Expected value must be provided."
                );
            }

            WebElement recommendation = recommendations.stream().filter(element ->
                                    element.getText()
                                            .trim()
                                            .equals(recommendedValue))
                            .findFirst()
                            .orElseThrow(() ->
                                    new RuntimeException(
                                            "Recommended value '"
                                                    + recommendedValue
                                                    + "' not found for source: "
                                                    + source
                                                    + ", attribute: "
                                                    + attribute
                                    ));

            ActionUtils.scroll(recommendation);
            WaitUtils.waitForClickable(recommendation).click();
        }

        WebElement applyButton = card.findElement(By.xpath(".//button[normalize-space()='Apply to Model']"));
        ActionUtils.scroll(applyButton);
        WaitUtils.waitForClickable(applyButton).click();
    }

    // --- Additions for testcase automation (N103, N137, N138, N139, N141, N142, N192, N193,
    //     N197, N204, N210, N231, N255-N258, N330, N339) ---
    //
    // Reuse-first: every click, input, dropdown, date and card interaction in these scenarios
    // comes from the existing common steps; only the wizard reads with no reusable equivalent
    // are added here, and each delegates to CreateSurveyPage.

    // --- Step 1: discard prompt, field persistence, placeholders, template grouping ---

    /** Negative counterpart of the shipped {@code Discard window should be appeared}. */
    @Then("Discard window should not be appeared")
    public void discardWindowShouldNotBeAppeared() {
        assertFalse(isDisplayed(By.xpath("//ngb-modal-window//*[contains(normalize-space(),'Discard')]")),
                "The discard-changes prompt must not appear when no data was entered");
    }

    @Then("Step 1 fields should be restored:")
    public void stepOneFieldsShouldBeRestored(DataTable table) {
        waitForAppReady();
        Map<String, String> expected = table.asMap(String.class, String.class);
        Map<String, String> actual = createSurveyPage().getStep1Values();

        for (Map.Entry<String, String> field : expected.entrySet()) {
            String found = actual.get(field.getKey());
            assertEquals(found, field.getValue(),
                    "Step 1 field '" + field.getKey() + "' was not restored. All values: " + actual);
        }
    }

    @Then("Survey wizard control {string} placeholder should be {string}")
    public void surveyWizardControlPlaceholderShouldBe(String control, String expected) {
        String actual = createSurveyPage().getControlPlaceholder(control);
        assertEquals(actual, expected,
                "Placeholder mismatch on the '" + control + "' control");
    }

    @Then("Template selector should group {string} under {string}")
    public void templateSelectorShouldGroupUnder(String template, String group) {
        waitForAppReady();
        waitForCommonLoader();
        String actual = createSurveyPage().getTemplateGroupFor(template).toLowerCase();
        assertTrue(actual.contains(group.toLowerCase()),
                "Template '" + template + "' sits under '" + actual + "', expected '" + group + "'");
    }

    // --- Step 3: participant picker ---

    @When("User search participants for {string}")
    public void userSearchParticipantsFor(String text) {
        createSurveyPage().searchInviteUser(text,"user");
    }

    @Then("Participant picker should list only:")
    public void participantPickerShouldListOnly(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> expected = table.asList();
        List<String> actual = createSurveyPage().getPickerNames();

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Picker should list '" + name + "'. Listed: " + actual);
        }
        assertEquals(actual.size(), expected.size(),
                "Picker should list exactly " + expected + " but listed " + actual);
    }

    @Then("Participant picker should show sections:")
    public void participantPickerShouldShowSections(DataTable table) {
        List<String> actual = createSurveyPage().getPickerSectionNames();
        for (String section : table.asList()) {
            assertTrue(actual.contains(section),
                    "Picker section '" + section + "' is missing. Found: " + actual);
        }
    }

    @Then("Participant picker should show the no-match empty state")
    public void participantPickerShouldShowTheNoMatchEmptyState() {
        assertTrue(createSurveyPage().isPickerEmptyStateShown(),
                "The participant picker should show its no-match empty state");
    }

    @Then("Participant {string} should have type {string}")
    public void participantShouldHaveType(String name, String type) {
        String actual = createSurveyPage().getParticipantType(name);
        assertEquals(actual, type,
                "Selected invitee '" + name + "' should be typed as '" + type + "'");
    }

    // --- Step 4: preview and summary ---

    @Then("Step 4 preview should be read-only")
    public void stepFourPreviewShouldBeReadOnly() {
        assertTrue(createSurveyPage().isPreviewReadOnly(),
                "Every Step 4 preview control must render read-only inside a disabled fieldset");
    }

    @Then("Step 4 preview badge should be {string}")
    public void stepFourPreviewBadgeShouldBe(String expected) {
        assertEquals(createSurveyPage().getPreviewBadgeText(), expected,
                "Step 4 preview badge mismatch");
    }

    @Then("Step 4 preview header should not overflow")
    public void stepFourPreviewHeaderShouldNotOverflow() {
        assertFalse(createSurveyPage().isPreviewHeaderOverflowing(),
                "A 250-character survey name must render in the preview header without breaking layout");
    }

    // --- Step 2 element modal: search, badges, attribute metadata ---

    @When("User filter elements by type {string} and stereotype {string}")
    public void userFilterElementsByTypeAndStereotype(String type, String stereotype) {
        waitForAppReady();
        waitForCommonLoader();
        createSurveyPage().filterElements(type, stereotype);
    }

    @Then("Element results should contain:")
    public void elementResultsShouldContain(DataTable table) {
        waitForCommonLoader();
        List<String> actual = createSurveyPage().getElementResults();
        for (String element : table.asList()) {
            assertTrue(actual.contains(element),
                    "Element '" + element + "' is not in the results. Found: " + actual);
        }
    }

    @Then("Element search filters should be cleared")
    public void elementSearchFiltersShouldBeCleared() {
        assertTrue(createSurveyPage().getElementSearchText().isEmpty(),
                "Clear Filters should reset the element search text");
    }

    @Then("Selected elements should be shown as badges:")
    public void selectedElementsShouldBeShownAsBadges(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        By selectedItemsLocator = By.xpath(
                "//*[contains(@class,'badge-tag')]"
        );

        List<String> badgeTexts = getDriver().findElements(selectedItemsLocator)
                .stream()
                .map(badge -> badge.getText().trim())
                .toList();

        for (String expected : table.asList()) {
            assertTrue(badgeTexts.contains(expected.trim()),
                    "Badge for '" + expected + "' is missing. Badges: " + badgeTexts);
        }
    }

    @Then("Attribute list should be identical for elements:")
    public void attributeListShouldBeIdenticalForElements(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> elements = table.asList();
        assertTrue(elements.size() >= 2,
                "Provide at least two elements to compare attribute lists");

        List<String> reference = createSurveyPage().getAttributeNamesForElement(elements.get(0));
        for (int i = 1; i < elements.size(); i++) {
            List<String> other = createSurveyPage().getAttributeNamesForElement(elements.get(i));
            assertEquals(other, reference,
                    "Elements of the same stereotype must expose an identical attribute list. '"
                            + elements.get(0) + "' -> " + reference + " but '"
                            + elements.get(i) + "' -> " + other);
        }
    }

    @Then("Attribute {string} should be listed")
    public void attributeShouldBeListed(String attribute) {
        waitForAppReady();
        waitForCommonLoader();
        assertTrue(createSurveyPage().isAttributeListed(attribute),
                "Tagged value '" + attribute + "' should be visible to this MDG access group");
    }

    @Then("Attribute {string} should not be listed")
    public void attributeShouldNotBeListed(String attribute) {
        assertFalse(createSurveyPage().isAttributeListed(attribute),
                "Tagged value '" + attribute + "' must be hidden from this MDG access group");
    }

    @Then("Attribute {string} should show type badge {string}")
    public void attributeShouldShowTypeBadge(String attribute, String badge) {
        waitForAppReady();
        waitForCommonLoader();
        String actual = createSurveyPage().getAttributeTypeBadge(attribute);
        assertTrue(actual.contains(badge),
                "Attribute '" + attribute + "' badge was '" + actual + "', expected '" + badge + "'");
    }

    @Then("Attribute summary should group attributes by element type:")
    public void attributeSummaryShouldGroupAttributesByElementType(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        Set<String> expected = table.asMaps().stream()
                .map(r -> String.join("|", r.get("elementType"), r.get("element"),
                        r.get("attribute"), r.get("dataType")))
                .collect(Collectors.toSet());

        Set<String> actual = getAttributeSummaryRows();

        assertEquals(actual, expected, "Attribute summary grouping mismatch");
    }

    public Set<String> getAttributeSummaryRows() {
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(10));
        By panels = By.cssSelector("div.accordion-item[id^='summary-panel-']");

        List<String> panelIds = wait
                .until(ExpectedConditions.presenceOfAllElementsLocatedBy(panels))
                .stream()
                .map(p -> p.getAttribute("id"))
                .toList();

        Set<String> rows = new HashSet<>();

        for (String id : panelIds) {
            WebElement toggle = wait.until(
                    ExpectedConditions.elementToBeClickable(By.id(id + "-toggle")));
            if ("false".equals(toggle.getAttribute("aria-expanded"))) {
                toggle.click();
            }

            // "show" is added once the panel has finished opening
            WebElement body = wait.until(ExpectedConditions.visibilityOfElementLocated(
                    By.cssSelector("#" + id + "-collapse.show")));

            // "Activity (1)" -> "Activity"
            String type = toggle.getText().replaceAll("\\s*\\(\\d+\\)\\s*$", "").trim();

            for (WebElement block : body.findElements(By.cssSelector(".accordion-body > div"))) {
                String element = block.findElement(
                        By.cssSelector("[role='heading'][aria-level='6']")).getText().trim();

                for (WebElement attr : block.findElements(By.cssSelector("div[aria-label]"))) {
                    String name = attr.findElement(By.cssSelector("span:not(.badge)")).getText().trim();
                    String dataType = attr.findElement(By.cssSelector("span.badge")).getText().trim();
                    rows.add(String.join("|", type, element, name, dataType));
                }
            }
        }
        return rows;
    }

    private WebElement findGeneratedResponseCard(String source, String attribute) {

        List<WebElement> cards = getDriver().findElements(By.cssSelector(".response-card"));

        return cards.stream()
                .filter(card -> {
                    String header = card.findElement(
                            By.cssSelector(".response-card-header")).getText().trim();

                    return header.contains("Source: " + source)
                            && header.toLowerCase()
                            .contains(attribute.toLowerCase());
                })
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException(
                                "Recommendation card not found. "
                                        + "Source: " + source
                                        + ", Attribute: " + attribute
                        )
                );
    }
}
