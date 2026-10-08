package org.test.prolaborate.stepDefinitions.reviews;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.WaitUtils;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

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

        if (displayed) {
            throw new AssertionError(
                    "Change Status option is displayed when no contributor is selected"
            );
        }
    }

    @Then("Contributor should list only:")
    public void contributorsShouldListOnly(DataTable table) {
        WaitUtils.waitForCommonLoader();
        List<String> expected = table.asList();
        List<String> actual = reviewPage().getContributorNames();

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Contributors should list '" + name + "'. Listed: " + actual);
        }
        assertEquals(actual.size(), expected.size(),
                "Contributors should list exactly " + expected + " but listed " + actual);
    }

    @Then("Contributors picker should list only:")
    public void contributorsPickerShouldListOnly(DataTable table) {
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
        List<String> expected = table.asList();
        List<String> actual = reviewPage().getPickerNames();

        for (String name : expected) {
            assertTrue(actual.contains(name),
                    "Picker should list '" + name + "'. Listed: " + actual);
        }
        assertEquals(actual.size(), expected.size(),
                "Picker should list exactly " + expected + " but listed " + actual);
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
        List<WebElement> reviews = getDriver().findElements(By.cssSelector("div[data-test^='review-card'][class^='review-heading']"));

        List<String> reviewNames = reviews.stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .toList();

        System.out.println("Reviews listed: " + reviewNames);

        assertTrue(reviewNames.contains(expectedReview), "Review '" + expectedReview + "' is not listed. ");
    }

    @Then("Review {string} should not be listed")
    public void reviewShouldNotBeListed(String expectedReview) {
        waitForAppReady();
        waitForCommonLoader();
        List<WebElement> reviews = getDriver().findElements(By.cssSelector("div[data-test^='review-card'][class^='review-heading']"));

        List<String> reviewNames = reviews.stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(name -> !name.isEmpty())
                .toList();

        System.out.println("Reviews listed: " + reviewNames);

        assertFalse(reviewNames.contains(expectedReview), "Review '" + expectedReview + "' is listed. ");
    }

    @Then("Review start date field should be disabled")
    public void reviewStartDateFieldShouldBeDisabled() {
        waitForAppReady();
        WebElement element = getDriver().findElement(By.xpath(
                "//input[@data-test='review-step1-start-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')][1]"));

        if (!element.getAttribute("class").contains("disable-section")) {
            throw new AssertionError("Start Date field is not disabled");
        }
    }

    @Then("Approval start date field should be disabled")
    public void approvalStartDateFieldShouldBeDisabled() {
        waitForAppReady();
        WebElement element = getDriver().findElement(By.xpath(
                "//input[@data-test='review-step1-approvestart-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')][1]"));

        if (!element.getAttribute("class").contains("disable-section")) {
            throw new AssertionError("Start Date field is not disabled");
        }
    }

    @Then("Validation message {string} should be shown for Approval End Date")
    public void validationMessageShouldBeShownForApprovalEndDate(String expectedMessage) {

        By approvalEndDateValidationMessage =
                By.xpath("//input[@data-test='review-step1-approveend-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");

        String actualMessage = waitUntilVisible(approvalEndDateValidationMessage).getText().trim();

        assertEquals(actualMessage, expectedMessage);
    }

    @Then("Validation message {string} should be shown for Approval Start Date")
    public void validationMessageShouldBeShownForApprovalStartDate(String expectedMessage) {

        By approvalStartDateValidationMessage =
                By.xpath("//input[@data-test='review-step1-approvestart-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");

        String actualMessage = waitUntilVisible(approvalStartDateValidationMessage).getText().trim();

        assertEquals(actualMessage, expectedMessage);
    }

    @Then("Validation message {string} should be shown for Review End Date")
    public void validationMessageShouldBeShownForReviewEndDate(String expectedMessage) {

        By reviewEndDateValidationMessage =
                By.xpath("//input[@data-test='review-step1-end-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");

        String actualMessage = waitUntilVisible(reviewEndDateValidationMessage).getText().trim();

        assertEquals(actualMessage, expectedMessage);
    }

    @Then("Validation message {string} should be shown for Review Start Date")
    public void validationMessageShouldBeShownForReviewStartDate(String expectedMessage) {

        By reviewStartDateValidationMessage =
                By.xpath("//input[@data-test='review-step1-start-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");

        String actualMessage = waitUntilVisible(reviewStartDateValidationMessage).getText().trim();

        assertEquals(actualMessage, expectedMessage);
    }

    @Then("Validation message should be shown when Approval End Date is earlier than Approval Start Date")
    public void validationMessageShouldBeShownWhenApprovalEndDateIsEarlierThanApprovalStartDate() {
        By approvalEndDateValidationMessage =
                By.xpath("//input[@data-test='review-step1-approveend-datepicker']" +
                        "/ancestor::div[contains(@class,'form-group')]" +
                        "//app-validation//span");
        String actualMessage = waitUntilVisible(approvalEndDateValidationMessage).getText().trim();
        assertEquals(actualMessage, "End date should not be less than Approve Start date");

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
        sleep();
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

        By dateFieldLocator = switch (dateField) {
            case "Review Start" -> By.cssSelector("input[data-test='review-step1-start-datepicker']");
            case "Review End" -> By.cssSelector("input[data-test='review-step1-end-datepicker']");
            case "Approval Start" -> By.cssSelector("input[data-test='review-step1-approvestart-datepicker']");
            case "Approval End" -> By.cssSelector("input[data-test='review-step1-approveend-datepicker']");
            default -> throw new IllegalArgumentException(
                    "Unsupported date field: " + dateField
            );
        };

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
        sleep(3000);
        WebElement fieldset = getDriver().findElement(By.cssSelector("app-review-settings-page fieldset"));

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
                "Expected review '" + reviewName + "' checkbox to be "+expectedState+", but it is "+isEnabled+".");
    }

    @Then("^Author name should be displayed as \"([^\"]*)\" for Review \"([^\"]*)\"$")
    public void authorNameShouldBeDisplayedAs(String expectedAuthor, String reviewName) {
        waitForAppReady();
        String actualAuthor = reviewPage().getReviewAuthor(reviewName);

        assertEquals(actualAuthor, expectedAuthor, "Author name is not displayed correctly");
    }

    @Then("Review days left should be displayed as {string} for Review {string}")
    public void reviewDaysLeftShouldBeDisplayedAs(String expectedDays, String reviewName) {
        waitForAppReady();
        String actualDays = reviewPage().getReviewDaysLeft(reviewName);

        assertEquals(actualDays, expectedDays, "Review days left is not displayed correctly");
    }

    @Then("My status should be displayed as {string} for Review {string}")
    public void myStatusShouldBeDisplayedAs(String expectedStatus, String reviewName) {
        waitForAppReady();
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
}
