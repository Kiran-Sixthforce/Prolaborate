package org.test.prolaborate.stepDefinitions.reviews;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.WaitUtils;

import java.time.Duration;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

import static org.test.prolaborate.stepDefinitions.common.CommonUiSteps.resolveDate;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class ReviewsSteps extends BaseSteps {

    @When("User open actions for review {string}")
    public void userOpenActionsForReview(String reviewName) {
        reviewPage().openReviewActions(reviewName);
    }

    @When("User add contributor {string}")
    public void userAddContributor(String name) {
        reviewPage().searchContributor(name);
        reviewPage().clickAddForContributor(name);
    }

    @When("User add contributor group {string}")
    public void userAddContributorGroup(String name) {
        reviewPage().addContributorGroup(name);
    }

    @When("User select role {string} for contributor {string}")
    public void userSelectRoleForContributor(String role, String contributorName) {
        reviewPage().selectContributorRole(contributorName, role);
    }

    @When("User mark contributor {string} as Moderator")
    public void userMarkContributorAsModerator(String contributorName) {
        reviewPage().markContributorAsModerator(contributorName);
    }

    @When("User select contributor {string}")
    public void userSelectContributor(String contributorName) {
        WaitUtils.waitForCommonLoader();
        reviewPage().selectContributor(contributorName);
    }

    @And("Open review {string}")
    public void openReview(String reviewName) {
        reviewPage().clickReview(reviewName);
    }

    @Then("Moderator checkbox for {string} should be checked")
    public void moderatorCheckboxForShouldBeChecked(String creatorName) {
        assertTrue(reviewPage().isContributorModeratorChecked(creatorName),
                "Moderator checkbox should be checked for : " + creatorName);
    }

    @Then("Moderator checkbox for {string} should not be editable")
    public void moderatorCheckboxForReviewCreatorShouldNotBeEditable(String creatorName) {
        waitForAppReady();
        assertFalse(reviewPage().isContributorModeratorEditable(creatorName),
                "Moderator checkbox should not be editable for : " + creatorName);
    }

    @Then("{string} should not be removable from review")
    public void shouldNotBeRemovableFromReview(String creatorName) {
        waitForAppReady();
        assertFalse(reviewPage().isContributorRemovable(creatorName),
                "Review creator should not be removable: " + creatorName);
    }

    @Then("Moderator checkbox tooltip should be displayed for {string}")
    public void moderatorCheckboxTooltipShouldBeDisplayedFor(String creatorName) {
        assertTrue(
                reviewPage().isModeratorTooltipDisplayed(creatorName),
                "Moderator checkbox tooltip should be displayed for : " + creatorName);
    }

    @Then("Remove icon tooltip should be displayed for {string}")
    public void removeIconTooltipShouldBeDisplayedFor(String creatorName) {
        assertTrue(
                reviewPage().isRemoveIconTooltipDisplayed(creatorName),
                "Remove icon tooltip should be displayed for : " + creatorName);
    }

    @Then("Contributors picker should list only following groups:")
    public void contributorsPickerShouldListOnlyFollowingGroups(DataTable table) {

        waitForAppReady();
        waitForCommonLoader();
        By groupsTab = By.xpath("//app-create-review-step-three-section//a[normalize-space()='Groups']");
        WaitUtils.waitForClickable(groupsTab).click();
        sleep();
        List<String> expected = table.asList();
        List<String> actual = reviewPage().getPickerNames();

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Picker should list '" + name + "'. Listed: " + actual);
        }
        assertEquals(actual.size(), expected.size(),
                "Picker should list exactly " + expected + " but listed " + actual);
    }

    @Then("Contributor {string} should have role {string}")
    public void contributorShouldHaveRole(String contributorName, String expectedRole) {
        String actualRole = reviewPage().getContributorRole(contributorName);

        assertEquals(actualRole, expectedRole,
                "Unexpected default role for contributor: " + contributorName);
    }

    @Then("Cannot Remove Role popup should be displayed")
    public void cannotRemoveRolePopupShouldBeDisplayed() {

        WaitUtils.waitUntilVisible(By.xpath("//h4[normalize-space()='Cannot Remove Role']"));
        WaitUtils.waitUntilVisible(By.xpath("//div[contains(@class,'modal-body')]" +
                "//div[normalize-space()='All the contributors should at least have one role assigned to them']"));
    }

    @Then("Change Status option should be displayed")
    public void changeStatusOptionShouldBeDisplayed() {
        By changeStatus = By.xpath("//app-bulk-action//a[contains(@class,'dropdown-toggle')]"
                + "[.//span[normalize-space()='Change Status']]");

        WaitUtils.waitUntilVisible(changeStatus);

    }

    @Then("Change Status option should not be displayed")
    public void changeStatusOptionShouldNotBeDisplayed() {

        By changeStatus = By.xpath("//app-bulk-action//a[contains(@class,'dropdown-toggle')]" +
                "[.//span[normalize-space()='Change Status']]");

        boolean displayed = getDriver()
                .findElements(changeStatus)
                .stream()
                .anyMatch(WebElement::isDisplayed);

        assertFalse(displayed, "Change Status option is displayed");
    }

    @Then("Contributor should list only:")
    public void contributorsShouldListOnly(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        assertEqualsNoOrder(table.asList(),reviewPage().getContributorNames());
    }

    @Then("Contributors picker should list only:")
    public void contributorsPickerShouldListOnly(DataTable table) {
        waitForAppReady();
        waitForCommonLoader();

        assertEqualsNoOrder(table.asList(),reviewPage().getPickerNames());
    }

    @And("User remove contributor from review {string}")
    public void userRemoveContributorFromReview(String name) {
        reviewPage().removeContributor(name);
    }

    @Then("Review created successfully message should be displayed with {string} total items and {string} contributors")
    public void reviewCreatedSuccessfullyMessageShouldBeDisplayedWithTotalItemsAndContributors(String totalItems,
                                                                                               String contributors) {

        reviewPage().verifyReviewCreatedSuccessfully(totalItems, contributors);
    }

    @Then("Validation message should be shown for filed in Invite Contributor PopUp {string}")
    public void validationMessageShouldBeShownForFiledInInviteContributorPopUp(String expectedMessage) {
        By validationMessage = By.xpath(
                "//ngb-modal-window//span[normalize-space(text())='" + expectedMessage + "']");

        WaitUtils.waitUntilVisible(validationMessage);
    }

    @Then("Review {string} should be listed")
    public void reviewShouldBeListed(String expectedReview) {
        waitForAppReady();
        waitForCommonLoader();

        List<String> reviewNames = reviewPage().getReviewNames();

        assertTrue(reviewNames.contains(expectedReview), "Review '" + expectedReview + "' is not listed. ");
    }

    @Then("Review {string} should not be listed")
    public void reviewShouldNotBeListed(String expectedReview) {
        waitForAppReady();
        waitForCommonLoader();
        List<String> reviewNames = reviewPage().getReviewNames();

        assertFalse(reviewNames.contains(expectedReview), "Review '" + expectedReview + "' is listed. ");
    }

    @Then("{string} date field should be disabled")
    public void dateFieldShouldBeDisabled(String dateField) {
        waitForAppReady();

        By fieldContainer = By.xpath("./ancestor::div[contains(@class,'form-group')][1]");

        WebElement dateInput = getDriver().findElement(reviewPage().getDateFieldLocator(dateField));
        WebElement container = dateInput.findElement(fieldContainer);
        assertTrue(container.getAttribute("class").contains("disable-section"),
                "Start Date field is not disabled");
    }

    @Then("Validation message {string} should be shown for {string} Date")
    public void validationMessageShouldBeShownForApprovalEndDate(String expectedMessage, String dateField) {

        By dateFieldLocator = reviewPage().getDateFieldLocator(dateField);
        By validationMessageLocator = By.xpath("./ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");
        WebElement dateFieldElement = waitUntilVisible(dateFieldLocator);

        String actualMessage = dateFieldElement.findElement(validationMessageLocator).getText().trim();

        assertEquals(actualMessage, expectedMessage);
    }

    @And("User selects the following review {string}")
    public void userSelectsTheFollowingReview(String reviewName) {

        String xpath = String.format(
                "//div[@role='button' and @aria-label='Review Name is %s']" +
                        "/ancestor::app-review-management-single-card[1]" +
                        "//input[starts-with(@data-test,'review-card-select-checkbox-')]",
                reviewName);

        waitForClickable(By.xpath(xpath)).click();
    }

    @Then("Review {string} status should be {string}")
    public void reviewStatusShouldBe(String reviewName, String expectedStatus) {
        waitForAppReady();
        waitForCommonLoader();
        String actualStatus = reviewPage().getReviewState(reviewName);

        assertEquals(actualStatus, expectedStatus,
                "Review state for 'Test' is incorrect");
    }

    @Then("{string} date of Review should be {string} shown in Field")
    public void dateOfReviewShouldBeShownInField(String dateField, String expectedDate) {
        waitForAppReady();
        waitForCommonLoader();

        LocalDate expected = resolveDate(expectedDate);

        String expectedValue = expected.format(
                DateTimeFormatter.ofPattern("dd/MM/yyyy")
        );

        By dateFieldLocator = reviewPage().getDateFieldLocator(dateField);

        String actualValue = getDriver().findElement(dateFieldLocator).getAttribute("value");

        assertEquals(actualValue, expectedValue, dateField + " is incorrect.");
    }

    @Then("Following review items should be list:")
    public void followingReviewItemsShouldBeList(DataTable dataTable) {

        List<String> expectedItems = dataTable.asList(String.class);

        List<String> actualItems = reviewPage().getReviewItemNames();

        System.out.println("Expected Review Items: " + expectedItems);
        System.out.println("Actual Review Items: " + actualItems);

        assertEquals(actualItems.size(), expectedItems.size(), "Review item count mismatch.");

        assertTrue(actualItems.containsAll(expectedItems), "Review item list mismatch.");
    }

    @Then("Review items list should be empty")
    public void reviewItemsListShouldBeEmpty() {

        List<String> actualItems = reviewPage().getReviewItemNames();

        System.out.println("Actual Review Items: " + actualItems);

        assertTrue(actualItems.isEmpty(),
                "Review items list should be empty, but found: " + actualItems);
        By msgLocator = By.cssSelector("app-create-review-step-two-right-section");
        String text = waitUntilVisible(msgLocator).getText();
        assertEquals(text, "Choose Review items to continue!");
    }

    @And("User remove item from review {string}")
    public void userRemoveItemFromReview(String name) {
        reviewPage().removeItem(name);
    }

    @Then("User {string} should be added to review")
    public void userShouldBeAddedToReview(String userName) {

        List<String> contributorNames = reviewPage().getReviewContributorNames();

        assertTrue(contributorNames.contains(userName), "User is not present in the review.");
    }

    @Then("User {string} should be removed from review")
    public void userShouldBeRemovedFromReview(String userName) {

        List<String> contributorNames = reviewPage().getReviewContributorNames();

        assertFalse(contributorNames.contains(userName), "User is still present in the review.");
    }

    @When("User clicks on review action dropdown")
    public void userClicksOnReviewActionDropdown() {

        WaitUtils.waitUntilVisible(By.cssSelector("[data-test='review-detail-menu-dropdown'] a[ngbdropdowntoggle]"));
        WaitUtils.waitForClickable(
                By.cssSelector("[data-test='review-detail-menu-dropdown'] a[ngbdropdowntoggle]")).click();
    }

    @Then("Invite Approver dialog should be displayed")
    public void inviteApproverDialogShouldBeDisplayed() {
        waitForCommonLoader();
        WebElement inviteApproverDialog = getDriver().findElement(
                By.xpath("//div[contains(@class,'invite-reviewers-dialog')]"));

        assertTrue(inviteApproverDialog.isDisplayed(), "Invite Approver dialog is not displayed");
    }

    @Then("Review Name mandatory validation message should be displayed")
    public void reviewNameMandatoryValidationShouldBeDisplayed() {
        String actualMessage = WaitUtils
                .waitUntilVisible(By.xpath("//input[@data-test='review-step1-name-input']" +
                        "/ancestor::div[contains(@class,'form-group')]//app-validation")).getText().trim();

        assertEquals(actualMessage, "Review Name should not be blank");

    }

    @And("User enter review description {string}")
    public void userEnterReviewDescription(String text) {
        reviewPage().enterDescription(text);
    }

    @Then("^Review Defaults settings should be (Enable|Disable)$")
    public void validateReviewDefaultsSettings(String expectedState) {
        waitForAppReady();
        waitForCommonLoader();
        WebElement fieldset = waitUntilVisible(By.cssSelector("app-review-settings-page fieldset"));

        boolean isDisabled = fieldset.getDomAttribute("disabled") != null;

        boolean expected = "Disable".equalsIgnoreCase(expectedState);

        assertEquals(isDisabled, expected,
                "Review Defaults settings are not in expected state: " + expectedState);


    }

    @Then("^The review \"([^\"]*)\" checkbox should be (Enable|Disable)$")
    public void theReviewCheckboxShouldBe(String reviewName, String expectedState) {

        By checkboxLocator = By.xpath(
                "//div[@role='button' and @aria-label='Review Name is " + reviewName + "']" +
                        "/ancestor::app-review-management-single-card[1]" +
                        "//input[starts-with(@data-test,'review-card-select-checkbox-')]"
        );

        WebElement checkbox = waitUntilVisible(checkboxLocator);

        boolean isEnabled = checkbox.isEnabled();
        boolean expected = "Enable".equalsIgnoreCase(expectedState);
        assertEquals(isEnabled, expected,
                "Expected review '" + reviewName + "' checkbox to be " + expectedState + ", but it is " + isEnabled + ".");
    }

    @Then("^Author name should be displayed as \"([^\"]*)\" for Review \"([^\"]*)\"$")
    public void authorNameShouldBeDisplayedAs(String expectedAuthor, String reviewName) {
        waitForAppReady();
        waitForCommonLoader();
        String actualAuthor = reviewPage().getReviewAuthor(reviewName);

        assertEquals(actualAuthor, expectedAuthor, "Author name is not displayed correctly");
    }

    @Then("Review days left should be displayed as {string} for Review {string}")
    public void reviewDaysLeftShouldBeDisplayedAs(String expectedDays, String reviewName) {
        waitForAppReady();
        waitForCommonLoader();
        String actualDays = reviewPage().getReviewDaysLeft(reviewName);

        assertEquals(actualDays, expectedDays, "Review days left is not displayed correctly");
    }

    @Then("My status should be displayed as {string} for Review {string}")
    public void myStatusShouldBeDisplayedAs(String expectedStatus, String reviewName) {
        waitForAppReady();
        waitForCommonLoader();
        String actualStatus = reviewPage().getMyStatus(reviewName);

        assertEquals(actualStatus, expectedStatus, "My status is not displayed correctly");
    }

    @Then("My status section should not be displayed for {string}")
    public void myStatusSectionShouldNotBeDisplayed(String reviewName) {
        assertFalse(
                reviewPage().isMyStatusDisplayed(reviewName),
                "My status section is displayed"
        );
    }

    @Then("All Reviews option should be selected by default")
    public void allReviewsOptionShouldBeSelectedByDefault() {
        waitForAppReady();
        assertTrue(reviewPage().isAllReviewsSelected(), "\"All Reviews\" option is not selected by default");
    }

    @When("^User (select|unselect) \"([^\"]*)\" in the Reviews filter$")
    public void userInTheReviewsFilter(String action, String filterOption) {
        System.out.println("User do: " + action + " - " + filterOption);
        reviewPage().selectReviewFilterOption(filterOption);
    }

    @Then("User should see the following options in the Reviews filter")
    public void userShouldSeeTheFollowingOptionsInTheReviewsFilter(DataTable dataTable) {

        List<String> actualOptions = reviewPage().getReviewFilterOptions();
        List<String> expectedOptions = dataTable.asList();

        System.out.println("Expected Review Filter Options: " + expectedOptions);
        System.out.println("Actual Review Filter Options  : " + actualOptions);

        assertEquals(actualOptions, expectedOptions, "Review filter options are not displayed correctly");
    }

    @Then("Action menu for {string} should not be visible")
    public void actionMenuForShouldNotBeVisible(String reviewName) {
        waitForAppReady();
        boolean empty = getDriver().findElements(reviewPage().reviewActionDropdown(reviewName)).isEmpty();
        assertTrue(empty, "Action menu is visible for : " + reviewName);
    }

    @Then("Action menu for {string} should be visible")
    public void actionMenuForShouldBeVisible(String reviewName) {
        waitForAppReady();
        waitForCommonLoader();
        boolean empty = getDriver().findElements(reviewPage().reviewActionDropdown(reviewName)).isEmpty();
        assertFalse(empty, "Action menu is not visible for : " + reviewName);
    }

    @Then("Review action dropdown button should not be visible")
    public void reviewActionDropdownButtonShouldNotBeVisible() {
        waitForAppReady();
        waitForCommonLoader();
        boolean empty = getDriver().findElements(By.cssSelector("[data-test='review-detail-menu-dropdown'] a[ngbdropdowntoggle]")).isEmpty();
        assertTrue(empty, "Action Dropdown button is visible");
    }

    @Then("Review action dropdown button should be visible")
    public void reviewActionDropdownButtonShouldBeVisible() {
        waitForAppReady();
        waitForCommonLoader();
        boolean empty = getDriver().findElements(By.cssSelector("[data-test='review-detail-menu-dropdown'] a[ngbdropdowntoggle]")).isEmpty();
        assertFalse(empty, "Action Dropdown button is not visible");
    }


    @Then("All Review Contents tab should be selected by default")
    public void allReviewContentsTabShouldBeSelectedByDefault() {

        WebElement allReviewContents =
                waitUntilVisible(reviewPage().getReviewDetailsTabLocator("all review contents"));
        assertEquals(allReviewContents.getAttribute("aria-selected"), "true");
    }

    @Then("All diagrams added to the review should be displayed")
    public void allDiagramsAddedToTheReviewShouldBeDisplayed() {
        assertTrue(reviewPage().areAllReviewDiagramsDisplayed(),
                "All diagrams added to the review should be displayed");
    }

    @Then("Each diagram should display its name and diagram type")
    public void eachDiagramShouldDisplayItsNameAndDiagramType(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Map<String, String> expectedDiagramDetails = new LinkedHashMap<>();

        for (Map<String, String> row : dataTable.asMaps()) {
            expectedDiagramDetails.put(
                    row.get("diagramNames").trim(),
                    row.get("diagramTypes").trim()
            );
        }

        Map<String, String> actualDiagramDetails = reviewPage().getDisplayedDiagramNamesAndTypes();

        assertEquals(actualDiagramDetails, expectedDiagramDetails,
                "Displayed diagram names and types do not match the expected values");
    }

    @Then("Diagrams count should match the actual number of diagrams added to the review")
    public void diagramsCountShouldMatchActualNumberOfDiagrams() {
        waitForAppReady();
        waitForCommonLoader();
        assertEquals(reviewPage().getDisplayedDiagramsCount(),
                reviewPage().getActualReviewDiagramsCount(),
                "Displayed diagrams count should match the actual number of diagrams added"
        );
    }

    @Then("Items count should match the actual number of items included in the review")
    public void itemsCountShouldMatchActualNumberOfItems() {
        assertEquals(
                reviewPage().getDisplayedItemsCount(),
                reviewPage().getActualReviewItemsCount(),
                "Displayed items count should match the actual number of items included"
        );
    }

    @Then("Displayed diagrams should belong to the selected review")
    public void displayedDiagramsShouldBelongToSelectedReview(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Set<String> expectedDiagramNames = dataTable.asMaps().stream()
                .map(row -> row.get("diagramNames"))
                .filter(Objects::nonNull)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toSet());

        assertTrue(reviewPage().doDisplayedDiagramsBelongToSelectedReview(expectedDiagramNames),
                "Displayed diagrams do not match the selected review");
    }

    @Then("Displayed items should belong to the selected review")
    public void displayedItemsShouldBelongToSelectedReview(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Set<String> expectedItemNames = dataTable.asMaps().stream()
                .map(row -> row.get("itemNames"))
                .filter(Objects::nonNull)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .collect(Collectors.toSet());

        assertTrue(reviewPage().doDisplayedItemsBelongToSelectedReview(
                        expectedItemNames),
                "Displayed items do not match the selected review"
        );
    }

    @Then("Diagrams count should match in tab label {string}")
    public void diagramsCountShouldMatchInTabLabel(String expectedCount) {
        waitForAppReady();
        assertEquals(reviewPage().getDisplayedDiagramsCount(), Integer.parseInt(expectedCount),
                "Diagrams tab count does not match the expected count");
    }

    @Then("Items count should match in tab label {string}")
    public void itemsCountShouldMatchInTabLabel(String expectedCount) {

        assertEquals(reviewPage().getDisplayedItemsCount(), Integer.parseInt(expectedCount),
                "Items tab count does not match the expected count");
    }

    @Then("^(Review|Approval) Completion Status card should contain progress and Completed legend labels$")
    public void reviewCompletionStatusCardShouldContainProgressAndCompletedLegendLabels(String cardType) {
        waitForAppReady();

        String chartType = cardType.equalsIgnoreCase("Review") ? "donut-chart" : "pie-chart";

        By chart = By.xpath("(//div[normalize-space()='"+cardType+" Completion Status'])[1]" +
                "/following-sibling::div//div[@data-test='"+chartType+"']");

        By progressLegendLabel = By.xpath(".//*[contains(@class,'highcharts-legend-item')]" +
                "//*[normalize-space(text())='In Progress']");

        By completedLegendLabel = By.xpath(".//*[contains(@class,'highcharts-legend-item')]" +
                "//*[normalize-space(text())='Completed']");

        WebElement container = getDriver().findElement(chart);
        boolean progressDisplayed = container.findElements(progressLegendLabel).stream()
                .anyMatch(WebElement::isDisplayed);

        boolean completedDisplayed = container.findElements(completedLegendLabel).stream()
                .anyMatch(WebElement::isDisplayed);

        assertTrue(progressDisplayed && completedDisplayed, "Legend Labels are not Displayed");
    }

    @Then("Review Completion Status widget should displayed")
    public void reviewCompletionStatusCardShouldWidgetShouldDisplayed() {
        waitForAppReady();
        waitUntilVisible(By.xpath("(//div[normalize-space()='Review Completion Status'])[1]" +
                "/following-sibling::div//div[@data-test='donut-chart']"));
    }

    @Then("Approval Completion Status widget should displayed")
    public void approvalCompletionStatusWidgetShouldDisplayed() {
        waitForAppReady();
        waitUntilVisible(By.xpath("(//div[normalize-space()='Approval Completion Status'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']"));
    }

    @Then("^(Completed|InProgress) count should be \"([^\"]*)\" in (Review|Approval) Completion Status Chart$")
    public void countShouldBeInCompletionStatusChart(String status, String expectedCount, String cardType) {
        waitForAppReady();
        waitForCommonLoader();

        String chartType = cardType.equalsIgnoreCase("Review") ? "donut-chart" : "pie-chart";
        String needStatus = status.equalsIgnoreCase("InProgress") ? "In Progress" : "Completed";

        By chart = By.xpath("(//div[normalize-space()='"+cardType+" Completion Status'])[1]" +
                "/following-sibling::div//div[@data-test='"+chartType+"']");
        By countLabel = By.xpath(".//*[@data-test='chart-label' and @data-test-name='"+needStatus+"']");

        WebElement container = getDriver().findElement(chart);
        String actualCount = container.findElements(countLabel)
                .stream()
                .map(WebElement::getText)
                .findFirst()
                .orElse("");

        assertEquals(Integer.parseInt(actualCount), Integer.parseInt(expectedCount), "Count does not match");
    }

    @Then("In Progress legend hover should highlight its chart segment in Review Completion Status card")
    public void inProgressLegendHoverShouldHighlightItsChartSegmentInReviewCompletionStatusCard() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement legend = waitUntilVisible(By.xpath("//div[@data-test='donut-chart']" +
                "//*[contains(@class,'highcharts-legend-item')]//*[normalize-space(text())='In Progress']"));
        ActionUtils.mouseHover(legend);

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        WebElement completedPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Completed'][data-test-chart-type='donut']"));

        WebElement inProgressPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='In Progress'][data-test-chart-type='donut']"));

        wait.until(d -> "0.2".equals(completedPart.getAttribute("opacity")));

        assertTrue(inProgressPart.getAttribute("class").contains("highcharts-point-hover"),
                "In Progress chart segment should be highlighted");
    }

    @Then("Completed legend hover should highlight its chart segment in Review Completion Status card")
    public void completedLegendHoverShouldHighlightItsChartSegmentInReviewCompletionStatusCard() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement legend = waitUntilVisible(By.xpath("//div[@data-test='donut-chart']" +
                "//*[contains(@class,'highcharts-legend-item')]//*[normalize-space(text())='Completed']"));
        ActionUtils.mouseHover(legend);

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        WebElement inProgressPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='In Progress'][data-test-chart-type='donut']"));


        WebElement completedPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Completed'][data-test-chart-type='donut']"));

        wait.until(d -> "0.2".equals(inProgressPart.getAttribute("opacity")));

        assertTrue(completedPart.getAttribute("class").contains("highcharts-point-hover"),
                "Completed chart segment should be highlighted");

    }

    @And("In progress chart section click in Review Completion Status")
    public void inProgressChartSectionClickInReviewCompletionStatus() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement inProgressPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-label'][data-test-name='In Progress'][data-test-chart-type='donut']"));
        ActionUtils.mouseHover(inProgressPart);
        waitForClickable(inProgressPart).click();
    }

    @Then("All review items should be marked as approved or reviewed")
    public void allReviewItemsShouldBeMarkedAsApprovedOrReviewed() {
        waitForAppReady();
        assertTrue(reviewPage().areAllReviewItemsApproved(true), "All review items should be marked as approved");
    }

    @Then("All review items should not be marked as approved or reviewed")
    public void allReviewItemsShouldNotBeMarkedAsApprovedOrReviewed() {

        assertTrue(reviewPage().areAllReviewItemsApproved(false), "All review items should not display the green approved tick");
    }

    @And("^(Approve|NotApprove|NotReject|Reject|Review|NotReview) artifact \"([^\"]*)\"$")
    public void approveArtifact(String action, String artifactName) {
        waitForAppReady();
        waitForCommonLoader();
        reviewPage().approveOrReviewIndividual(artifactName, action);
    }

    @And("User expand review item {string}")
    public void userExpandReviewItem(String itemName) {
        waitForClickable(By.xpath("//div[@data-test='review-item-open-link' and normalize-space()='" + itemName + "']/ancestor::li[1]//div[@data-test='review-item-expand-button']")).click();
    }

    @Then("All review items should be rejected")
    public void allReviewItemsShouldBeRejected() {
        waitForAppReady();
        By itemsLocator = By.cssSelector("[data-test='review-item-open-link']");
        waitUntilVisible(itemsLocator);
        List<WebElement> items = getDriver().findElements(itemsLocator);

        assertFalse(items.isEmpty());

        for (WebElement item : items) {
            WebElement row = item.findElement(By.xpath("./ancestor::li[1]"));
            ActionUtils.scroll(row);
            boolean currentState = !row.findElements(By.cssSelector(
                    ".check-icon-width > div:first-child fa-icon.text-danger svg[data-icon='xmark']")).isEmpty();
            assertTrue(currentState, "Item is not rejected");
        }

    }

    @And("User click review item {string} in {string} tab")
    public void userClickReviewItem(String itemName, String tabName) {
        waitForAppReady();
        waitForCommonLoader();
        By locator;

        if (tabName.equalsIgnoreCase("Diagrams")) {
            locator = By.cssSelector("a[aria-label='Diagram Name Is " + itemName + "']");
        } else {
            locator = By.xpath(
                    "//div[@data-test='review-item-open-link' and normalize-space()='" + itemName + "']");
        }
        ActionUtils.scroll(locator);
        waitUntilVisible(locator);
        waitForClickable(locator).click();
    }

    @Then("^Review item \"([^\"]*)\" should be (Approved|Reviewed)$")
    public void reviewItemShouldBe(String itemName, String expectedState) {

        By itemsLocator = By.xpath(
                "//div[@data-test='review-item-open-link' and normalize-space()='" + itemName + "']");
        WebElement item = waitUntilVisible(itemsLocator);
        WebElement row = item.findElement(By.xpath("./ancestor::li[1]"));
        ActionUtils.scroll(row);
        boolean currentState = !row.findElements(By.cssSelector(
                ".check-icon-width > div:first-child " + "fa-icon.text-success svg[data-icon='check'")).isEmpty();
        assertTrue(currentState, "Item is not " + expectedState);
    }

    @Then("Approve action should be displayed successfully in Item Info page")
    public void approveActionShouldBeDisplayedSuccessfully() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement buttonLocator = waitUntilVisible(By.xpath("//span[text()='Approve']/parent::button"));
        ActionUtils.scroll(buttonLocator);

        System.out.println(buttonLocator.getAttribute("class"));
        boolean state = buttonLocator.getAttribute("class").contains("success");


        assertTrue(state, "Approve button should be displayed on the Item Info page");
    }

    @Then("Review action should be displayed successfully in Item Info page")
    public void reviewActionShouldBeDisplayedSuccessfully() {
        waitForAppReady();
        waitForCommonLoader();

        WebElement buttonLocator = waitUntilVisible(By.xpath("//span[text()='Reviewed']/parent::button"));
        ActionUtils.scroll(buttonLocator);

        System.out.println(buttonLocator.getAttribute("class"));
        boolean state = buttonLocator.getAttribute("class").contains("success");


        assertTrue(state, "Review button should be displayed on the Item Info page");
    }

    @And("User click {string} tab in Review Details")
    public void userClickDiagramsTabInReviewDetails(String tabName) {
        waitForAppReady();
        waitForCommonLoader();

        WaitUtils.waitForClickable(reviewPage().getReviewDetailsTabLocator(tabName)).click();
    }

    @Then("Proper message should display for no data {string}")
    public void properMessageShouldDisplayForNoData(String expectedMessage) {

        waitForAppReady();
        waitForCommonLoader();
        By noDataLocator = By.cssSelector("app-nodata, .app-nodata, .app-nodata-block, app-nodata-block");
        waitUntilVisible(noDataLocator);
        List<WebElement> noDataElements = getDriver().findElements(noDataLocator);

//        List<WebElement> noDataElements = getDriver().findElements(
//                By.cssSelector("app-nodata, .app-nodata, .app-nodata-block"));

        assertFalse(noDataElements.isEmpty(), "No data message element was not found.");

        String actualMessage = noDataElements.get(0).getText().replaceAll("\\s+", " ").trim();

        assertEquals(expectedMessage, actualMessage, "No data message does not match.");
    }

    @Then("{string} tab should be displayed in Review Details")
    public void tabShouldBeDisplayedInReviewDetails(String tabName) {

        waitForAppReady();
        waitForCommonLoader();

        By locator = reviewPage().getReviewDetailsTabLocator(tabName);

        assertTrue(getDriver().findElements(locator).stream().anyMatch(WebElement::isDisplayed),
                "Review Details tab '" + tabName + "' should be displayed");
    }

    @Then("{string} tab should not be displayed in Review Details")
    public void tabShouldNotBeDisplayedInReviewDetails(String tabName) {

        waitForAppReady();
        waitForCommonLoader();

        By locator = reviewPage().getReviewDetailsTabLocator(tabName);

        assertTrue(getDriver().findElements(locator).stream().noneMatch(WebElement::isDisplayed),
                "Review Details tab '" + tabName + "' should be displayed");
    }

    @Then("Each diagram should display its Author")
    public void eachDiagramShouldDisplayItsAuthor(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Map<String, String> expectedDiagramDetails = new LinkedHashMap<>();

        for (Map<String, String> row : dataTable.asMaps()) {
            expectedDiagramDetails.put(
                    row.get("diagramNames").trim(),
                    row.get("diagramAuthor").trim()
            );
        }

        Map<String, String> actualDiagramDetails = reviewPage().getDisplayedDiagramNamesAndAuthor();

        assertEquals(actualDiagramDetails, expectedDiagramDetails,
                "Displayed diagram names and author do not match the expected values");
    }

    @And("User click {string} on the {string} Diagram toolbar in Review Diagrams Tab")
    public void userClicksOnActionToolbar(String action, String diagramName) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement actionButton = reviewPage().getDiagramAction(diagramName, action);
        actionButton.click();
        waitForAppReady();
    }

    @Then("Load More option should be disappeared once all loaded")
    public void loadMoreOptionShouldBeDisappearedOnceAllLoaded() {
        waitForAppReady();
        waitForCommonLoader();

        By locator = By.xpath("//button//span[normalize-space(text())='Load more']");

        int maxClicks = 50;

        for (int i = 0; i < maxClicks; i++) {
            List<WebElement> buttons = getDriver().findElements(locator);

            boolean visible = buttons.stream().anyMatch(WebElement::isDisplayed);

            if (!visible) return;

            WebElement button = buttons.stream().filter(WebElement::isDisplayed)
                    .findFirst()
                    .orElseThrow();

            ActionUtils.scroll(button);
            waitForClickable(locator).click();

            waitForAppReady();
            waitForCommonLoader();
        }

        assertTrue(getDriver().findElements(locator).stream().noneMatch(WebElement::isDisplayed),
                "Load More option is still displayed after "+ maxClicks + " clicks");

    }

    @Then("Each items should display its descriptions")
    public void eachItemsShouldDisplayItsDescriptions(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Map<String, String> expectedItemDescription = new LinkedHashMap<>();

        for (Map<String, String> row : dataTable.asMaps()) {
            expectedItemDescription.put(
                    row.get("itemNames").trim(),
                    Objects.toString(row.get("itemDescription"), "").trim()
            );
        }

        Map<String, String> actualItemDescription = reviewPage().getDisplayedItemDescription();
        System.out.println(actualItemDescription);
        System.out.println(expectedItemDescription);
        assertEquals(actualItemDescription, expectedItemDescription,
                "Displayed item names and Description do not match the expected values");
    }

    @Then("Items should display its descriptions")
    public void itemsShouldDisplayItsDescriptions(DataTable dataTable) {
        waitForAppReady();
        waitForCommonLoader();
        Map<String, String> expectedItemDescription = new LinkedHashMap<>();

        for (Map<String, String> row : dataTable.asMaps()) {
            expectedItemDescription.put(
                    row.get("itemNames").trim(),
                    Objects.toString(row.get("itemDescription"), "").trim()
            );
        }

        Map<String, String> actualItemDescription = reviewPage().getItemDescription();
        System.out.println(actualItemDescription);
        System.out.println(expectedItemDescription);
        assertEquals(actualItemDescription, expectedItemDescription,
                "Displayed item names and Description do not match the expected values");
    }

    @And("User click Show More option for item {string}")
    public void userClickShowMoreOptionForItem(String itemName) {

        By optionLocator = By.xpath(
                "//div[@data-test='review-item-open-link' " +
                        "and normalize-space()='" + itemName + "']" +
                        "/following-sibling::p[1]" +
                        "//button[normalize-space(.)='[Show More]']"
        );

        waitUntilVisible(optionLocator);
        waitForClickable(optionLocator).click();
    }

    @And("User click Show Less option for item {string}")
    public void userClickShowLessOptionForItem(String itemName) {

        By optionLocator = By.xpath(
                "//div[@data-test='review-item-open-link' " +
                        "and normalize-space()='" + itemName + "']" +
                        "/following-sibling::p[1]" +
                        "//button[normalize-space(.)='[Show Less]']"
        );

        waitUntilVisible(optionLocator);
        waitForClickable(optionLocator).click();
    }

    @Then("Tree view should be selected by default")
    public void treeViewShouldBeSelectedByDefault() {

        By locator = By.cssSelector("input[data-test='review-items-viewmode-toggle-tree'] + label");
        boolean contains = waitUntilVisible(locator).getAttribute("class").contains("active");

        assertTrue(contains, "Tree view is not active by default");
    }

    @And("Following packages should display their child items in tree view")
    public void validatePackageChildren(DataTable dataTable) {

        List<Map<String, String>> rows =
                dataTable.asMaps(String.class, String.class);

        for (Map<String, String> row : rows) {

            String packageName = row.get("packageName");

            List<String> expectedChildren = Arrays.asList(
                    row.get("expectedChildren").split(";")
            );

            List<String> actualChildren =
                    reviewPage().expandPackageAndGetChildNames(packageName);

            System.out.println("Expected - " + expectedChildren);
            System.out.println("Actual - " + actualChildren);

            assertEquals(
                    new LinkedHashSet<>(actualChildren),
                    new LinkedHashSet<>(expectedChildren),
                    "Child items mismatch for package: " + packageName
            );
        }
    }

    @When("^User click (list|tree) view option in Review Items tab$")
    public void userClickListViewOptionInReviewItemsTab(String action) {
        By locator = By.cssSelector("input[data-test='review-items-viewmode-toggle-" + action + "'] + label");
        waitUntilVisible(locator).click();
    }

    @And("User click Discussion icon for item {string}")
    public void userClickDiscussionIconForItem(String itemName) {
        waitForAppReady();
        waitForCommonLoader();
        By discussionLocator = By.xpath(
                "//div[@data-test='review-item-open-link' " +
                        "and normalize-space(.)='" + itemName + "']" +
                        "/ancestor::li[1]/div" +
                        "//app-discussion-count[@data-test='review-item-discussions-link']"
        );

        waitUntilVisible(discussionLocator);
        waitForClickable(discussionLocator).click();
    }

    @And("^User create (Low|Medium|High) priority discussion with text \"([^\"]*)\"$")
    public void userCreateDiscussionWithText(String priority, String discussionText) {
        waitForAppReady();
        artifactPropertiesPage().createDiscussion(discussionText, priority);
    }

    @Then("User should see discussion {string} for item {string}")
    public void userShouldSeeDiscussionForItem(String discussionText, String itemName) {

        assertTrue(artifactPropertiesPage().isDiscussionDisplayed(itemName, discussionText),
                "Discussion '" + discussionText
                        + "' was not displayed for item '" + itemName + "'");
    }

    @Then("Status of Review Discussions chart should shown No Discussion message")
    public void statusOfReviewDiscussionsChartShouldShownNoDiscussionMessage() {
        waitForAppReady();
        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");
        String msg = waitUntilVisible(discussionChart).getText().trim();
        assertEquals(msg, "No Discussion started yet! Start one to see Stats here");
    }

    @Then("Status of Review Discussions chart should appeared")
    public void statusOfReviewDiscussionsChartShouldAppeared() {
        waitForAppReady();
        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");
        By highchartsChart = By.xpath(".//highcharts-chart");

        WebElement container = getDriver().findElement(discussionChart);
        boolean displayed = container.findElements(highchartsChart)
                .stream()
                .anyMatch(WebElement::isDisplayed);

        assertTrue(displayed, "Status of Review Discussions chart is not displayed");

    }

    @Then("^(Open|Closed) Discussions count should be \"([^\"]*)\" in Status of Review Discussions chart$")
    public void countShouldBeInDiscussionsChart(String discussionType, String expectedCount) {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");
        By countLabel = By.xpath(".//*[@data-test='chart-label' and @data-test-name='"+discussionType+"']");

        WebElement container = getDriver().findElement(discussionChart);
        String actualCount = container.findElements(countLabel)
                .stream()
                .map(WebElement::getText)
                .findFirst()
                .orElse("");

        assertEquals(Integer.parseInt(actualCount), Integer.parseInt(expectedCount), "Count does not match");
    }

    @And("Open chart section click in Status of Review Discussions")
    public void openChartSectionClickInStatusOfReviewDiscussions() {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");

        WebElement container = getDriver().findElement(discussionChart);
        WebElement openDiscussionsPart = container.findElement(By.xpath(
                ".//*[@data-test='chart-label' and @data-test-name='Open']"));
        ActionUtils.mouseHover(openDiscussionsPart);
        waitForClickable(openDiscussionsPart).click();
    }

    @And("Close chart section click in Status of Review Discussions")
    public void closeChartSectionClickInStatusOfReviewDiscussions() {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");

        WebElement container = getDriver().findElement(discussionChart);
        WebElement closeDiscussionsPart = container.findElement(By.xpath(
                ".//*[@data-test='chart-label' and @data-test-name='Closed']"));
        ActionUtils.mouseHover(closeDiscussionsPart);
        waitForClickable(closeDiscussionsPart).click();
    }

    @And("User close the discussion {string} for item {string}")
    public void userCloseTheDiscussionForItem(String discussionText, String itemName) {
        waitForAppReady();

        By discussionCard = By.xpath("//app-single-discussion[.//a[normalize-space((.)='" + itemName + "')] " +
                "and .//div[contains(@class,'discussion-content') and normalize-space(.)='" + discussionText + "']]"
        );
        WebElement card = waitUntilVisible(discussionCard);

        WebElement actionDropdown = card.findElement(
                By.cssSelector("[data-test='discussion-card-action-dropdown']"));
        waitForClickable(actionDropdown).click();

        waitUntilVisible(By.cssSelector("a[data-test='discussion-action-close-link']")).click();

    }

    @Then("Open legend hover should highlight its chart segment in Status of Review Discussions")
    public void openLegendHoverShouldHighlightItsChartSegmentInStatusOfReviewDiscussions() {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");

        By legend = By.xpath(
                "//*[contains(@class,'highcharts-legend-item')]//*[normalize-space(text())='Open']");
        WebElement container = getDriver().findElement(discussionChart);
        ActionUtils.mouseHover(container.findElement(legend));

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        WebElement openPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Open'][data-test-chart-type='pie']"));

        assertTrue(openPart.getAttribute("class").contains("highcharts-point-hover"),
                "Open chart segment should be highlighted");

        WebElement closedPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Closed'][data-test-chart-type='pie']"));

        wait.until(d -> "0.2".equals(closedPart.getAttribute("opacity")));
    }

    @Then("Closed legend hover should highlight its chart segment in Status of Review Discussions")
    public void closedLegendHoverShouldHighlightItsChartSegmentInStatusOfReviewDiscussions() {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Status of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='pie-chart']");

        By legend = By.xpath(
                "//*[contains(@class,'highcharts-legend-item')]//*[normalize-space(text())='Closed']");
        WebElement container = getDriver().findElement(discussionChart);
        ActionUtils.mouseHover(container.findElement(legend));

        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(5));

        WebElement openPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Open'][data-test-chart-type='pie']"));

        wait.until(d -> "0.2".equals(openPart.getAttribute("opacity")));

        WebElement closedPart = getDriver().findElement(By.cssSelector(
                "[data-test='chart-node'][data-test-name='Closed'][data-test-chart-type='pie']"));

        assertTrue(closedPart.getAttribute("class").contains("highcharts-point-hover"),
                "Open chart segment should be highlighted");
    }

    @Then("^(Low|Medium|High) Discussions count should be \"([^\"]*)\" in Priority of Review Discussions$")
    public void discussionsCountShouldBeInPriorityOfReviewDiscussions(String priority, String expectedCount) {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Priority of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='donut-chart']");
        By countLabel = By.xpath(".//*[@data-test='chart-label' and @data-test-name='" + priority + "']");

        WebElement container = getDriver().findElement(discussionChart);
        String actualCount = container.findElements(countLabel)
                .stream()
                .map(WebElement::getText)
                .findFirst()
                .orElse("");

        assertEquals(Integer.parseInt(actualCount), Integer.parseInt(expectedCount), "Count does not match");
    }

    @Then("^(Low|Medium|High) legend hover should highlight its chart segment in Priority of Review Discussions$")
    public void LegendHoverShouldHighlightItsChartSegmentInPriorityOfReviewDiscussions(String HighlightedPriority) {

        waitForAppReady();
        waitForCommonLoader();

        reviewPage().validateLegendHoverHighlight(HighlightedPriority);
    }

    @And("^(Low|Medium|High) Priority chart section click in Priority Review Discussions$")
    public void priorityChartSectionClickInPriorityOfReviewDiscussions(String priority) {
        waitForAppReady();
        waitForCommonLoader();

        By discussionChart = By.xpath("(//div[normalize-space()='Priority of Review Discussions'])[1]" +
                "/following-sibling::div//div[@data-test='donut-chart']");

        WebElement container = getDriver().findElement(discussionChart);
        WebElement chartPart = container.findElement(By.xpath(
                ".//*[@data-test='chart-label' and @data-test-name='" + priority + "']"));
        ActionUtils.mouseHover(chartPart);
        waitForClickable(chartPart).click();
    }

    @Then("Review Days count should be displayed {string}")
    public void reviewDaysCountShouldBeDisplayed(String expectedDaysCount) {

        By countLocator = By.cssSelector("h3 .text-danger");
        String daysCount = waitUntilVisible(countLocator).getText().trim();
        assertEquals(daysCount, expectedDaysCount, "Incorrect Days count is shown");

    }

    @Then("Review Days count should not be displayed")
    public void reviewDaysCountShouldNotBeDisplayed() {
        waitForAppReady();
        By countLocator = By.cssSelector("h3 .text-danger");

        boolean displayed = getDriver()
                .findElements(countLocator)
                .stream()
                .anyMatch(WebElement::isDisplayed);

        assertFalse(displayed, "Change Status option is displayed");
    }

    @Then("Review Status should be displayed {string}")
    public void reviewStatusShouldBeDisplayed(String expectedStatus) {

        By statusLocator = By.cssSelector("h3 .ms-2");
        String daysCount = waitUntilVisible(statusLocator).getText().trim();
        assertEquals(daysCount, expectedStatus, "Incorrect Status is shown");

    }

    @Then("User validates Status of {string} table in Review Stats page")
    public void validateStatusTables(String tableName, DataTable dataTable) {

        waitForAppReady();
        waitForCommonLoader();
        System.out.println("Validating in "+tableName+" Table");
        List<Map<String, String>> expectedRows = dataTable.asMaps(String.class, String.class);

        By tableLocator = By.xpath("//table[.//th]");

        WebElement table = getDriver().findElement(tableLocator);

        List<String> actualHeaders = table.findElements(By.xpath(".//thead//th"))
                .stream()
                .map(e -> e.getText().trim())
                .toList();

        List<String> expectedHeaders = new ArrayList<>(expectedRows.get(0).keySet());

        assertEquals(actualHeaders, expectedHeaders, "Table headers mismatch");

        List<WebElement> actualRows = table.findElements(By.xpath(".//tbody/tr[td]"));

        assertEquals(actualRows.size(), expectedRows.size(), "Table row count mismatch");

        for (int i = 0; i < expectedRows.size(); i++) {

            Map<String, String> expected = expectedRows.get(i);

            List<WebElement> cells = actualRows.get(i).findElements(By.xpath("./td"));

            assertEquals(cells.size(), expectedHeaders.size(), "Column count mismatch in row " + (i + 1));

            for (int j = 0; j < expectedHeaders.size(); j++) {

                String columnName = expectedHeaders.get(j);
                String expectedValue = expected.get(columnName).trim();
                String actualValue = cells.get(j).getText().trim();

                assertEquals(actualValue, expectedValue, "Mismatch in row " + (i + 1)
                        + ", column: " + columnName
                        + ", element: " + cells.get(0).getText().trim());
            }
        }
    }

    @Then("^User validates review date ranges for (Moderator|Approver|Reviewer) view$")
    public void validateReviewDateRangesForView(String view, DataTable dataTable) {

        waitForAppReady();
        waitForCommonLoader();

        List<Map<String, String>> expectedRanges =
                dataTable.asMaps(String.class, String.class);

        for (Map<String, String> expected : expectedRanges) {

            String type = expected.get("Type").trim();

            String expectedStart = resolveExpectedDate(
                    expected.get("Start Date").trim()
            );

            String expectedEnd = resolveExpectedDate(
                    expected.get("End Date").trim()
            );

            String iconName = getDateIcon(view, type);

            By dateRange = By.xpath(
                    "//app-label-date//div[contains(@class,'d-inline-block')]"
                            + "[.//span[contains(@class,'start-date')]"
                            + "//fa-icon/*[@data-icon='" + iconName + "']]"
            );

            List<WebElement> matchingRanges = getDriver().findElements(dateRange);

            assertEquals(matchingRanges.size(), 1,
                    "Expected exactly one " + type
                            + " date range for " + view + " view");

            WebElement range = matchingRanges.get(0);

            String actualStart = extractDate(
                    range.findElement(By.cssSelector(".start-date")).getText()
            );

            String actualEnd = extractDate(
                    range.findElement(By.cssSelector(".end-date")).getText()
            );

            assertEquals(actualStart, expectedStart,
                    type + " start date mismatch in " + view + " view");

            assertEquals(actualEnd, expectedEnd,
                    type + " end date mismatch in " + view + " view");
        }
    }

    private String resolveExpectedDate(String date) {
        LocalDate resolvedDate = resolveDate(date);

        return resolvedDate.format(
                DateTimeFormatter.ofPattern("dd-MM-yyyy")
        );
    }

    private String getDateIcon(String view, String type) {

        if ("Moderator".equalsIgnoreCase(view)) {
            if ("Approver".equalsIgnoreCase(type)) return "user-check";
            if ("Reviewer".equalsIgnoreCase(type)) return "user-tie";
        }

        if ("Approver".equalsIgnoreCase(view) || "Reviewer".equalsIgnoreCase(view)) {
            if ("Review".equalsIgnoreCase(type)) return "clock";
        }

        throw new IllegalArgumentException("Unsupported view/type combination: " + view + " / " + type);
    }

    private String extractDate(String text) {

        java.util.regex.Matcher matcher = java.util.regex.Pattern
                .compile("\\d{2}-\\d{2}-\\d{4}")
                .matcher(text);

        assertTrue(matcher.find(), "No valid date found in: " + text);

        return matcher.group();
    }

    @Then("User validates Summary popup with following details")
    public void validateSummaryPopup(DataTable dataTable) {

        Map<String, String> expected =
                dataTable.asMaps(String.class, String.class).get(0);

        Map<String, String> actual = reviewPage().getSummaryPopupDetails();

        assertEquals(actual.get("Tab"), expected.get("Tab"), "Summary tab mismatch");

        assertEquals(actual.get("Days Left"), expected.get("Days Left"), "Days Left mismatch");

        assertEquals(actual.get("Status"), expected.get("Status"), "Review status mismatch");

        assertEquals(actual.get("Completion"), expected.get("Completion") + " Completed",
                "Completion percentage mismatch");

        assertEquals(actual.get("Progress"), expected.get("Progress").replace("%", "").trim(),
                "Progress bar percentage mismatch");

        assertEquals(actual.get("Reviewed"), "Reviewed (" + expected.get("Reviewed") + ")",
                "Reviewed count mismatch");

        assertEquals(actual.get("Not Yet Reviewed"),
                "Not Yet Reviewed (" + expected.get("Not Yet Reviewed") + ")",
                "Not Yet Reviewed count mismatch");

        assertEquals(actual.get("Open"), "Open (" + expected.get("Open") + ")",
                "Open discussions count mismatch");

        assertEquals(actual.get("Closed"), "Closed (" + expected.get("Closed") + ")",
                "Closed discussions count mismatch");

        assertEquals(actual.get("My Discussions"), "My Discussions (" + expected.get("My Discussions") + ")",
                "My discussions count mismatch");
    }

    @Then("User validates Approver Summary popup with following details")
    public void validateApproverSummaryPopup(DataTable dataTable) {

        Map<String, String> expected =
                dataTable.asMaps(String.class, String.class).get(0);

        Map<String, String> actual =
                reviewPage().getApproverSummaryDetails();

        for (Map.Entry<String, String> entry : expected.entrySet()) {

            String field = entry.getKey();
            String expectedValue = entry.getValue();
            String actualValue = actual.get(field);

            assertNotNull(actualValue,
                    "Field not found in Approver Summary: " + field);

            assertEquals(actualValue, expectedValue,
                    "Approver Summary mismatch for field: " + field);
        }
    }

    @When("User clicks {string} column value for item {string} in Status of Review Items table")
    public void userClicksColumnValueForItemInStatusOfReviewItemsTable(String columnName, String itemName) {
        waitForAppReady();
        waitForCommonLoader();
        reviewPage().clickStatusOfReviewItemsColumnValue(itemName, columnName);
    }

    @Then("Approved Contributors list should be shown in modal dialog window for {string} item")
    public void approvedContributorsListShouldBeShownInModalDialogWindowForItem(String itemName, DataTable table) {
        waitForAppReady();
        String header = waitUntilVisible(By.xpath("//ngb-modal-window//h4")).getText();
        assertEquals(header, itemName + " - Approved");

        List<String> expected = table.asList();

        List<WebElement> list = getDriver().findElements(
                By.cssSelector("div[data-test^='review-status-modal-row']"));
        List<String> texts = list.stream()
                .map(WebElement::getText)
                .toList();

        assertEquals(texts, expected);
    }

    @Then("Rejected Contributors list should be shown in modal dialog window for {string} item")
    public void rejectedContributorsListShouldBeShownInModalDialogWindowForItem(String itemName, DataTable table) {
        waitForAppReady();
        String header = waitUntilVisible(By.xpath("//ngb-modal-window//h4")).getText();
        assertEquals(header, itemName + " - Rejected");

        List<String> expected = table.asList();

        List<WebElement> list = getDriver().findElements(
                By.cssSelector("div[data-test^='review-status-modal-row']"));
        List<String> texts = list.stream()
                .map(WebElement::getText)
                .toList();

        assertEquals(texts, expected);
    }

    @When("User clicks {string} column value for item {string} in Status of Contributors table")
    public void userClicksColumnValueForItemInStatusOfContributorsTable(String columnName, String contributorName) {
        waitForAppReady();
        waitForCommonLoader();
        reviewPage().clickStatusOfContributorsColumnValue(contributorName, columnName);
    }

    @Then("^(Contributors|Items) should be shown in modal dialog with header \"([^\"]*)\"$")
    public void listShouldBeShownInModalDialog(String listType, String expectedHeader, DataTable table) {

        waitForAppReady();

        String actualHeader = waitUntilVisible(By.xpath("//ngb-modal-window//h4")).getText();

        assertEquals(actualHeader, expectedHeader, "Modal header does not match");

        List<String> expected = table.asList();

        List<String> actual = getDriver().findElements(By.cssSelector("div[data-test^='review-status-modal-row']"))
                .stream()
                .map(WebElement::getText)
                .toList();

        assertEquals(actual, expected, listType + " does not match the expected list");
    }
    @Then("Review details page header should be {string}")
    public void reviewDetailsPageHeaderShouldBe(String expectedHeader) {
        waitForAppReady();
        By header = By.cssSelector("h3 span[role='heading']");

        boolean displayed = getDriver()
                .findElements(header)
                .stream()
                .anyMatch(WebElement::isDisplayed);

        assertTrue(displayed, "Page is not displayed");

        boolean equals = waitUntilVisible(header).getText().equals(expectedHeader);
        assertTrue(equals, "Page header is not displayed");
    }
}