package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.jsoup.Jsoup;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.core.driver.DriverManager;
import prolaborate.utils.MailUtil;

import java.util.List;
import java.util.Map;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.WaitUtils.*;

/**
 * Survey invitation / completion notification steps for TC-SURV-N047, N059, N060, N061,
 * N062, N065, N066.

 * Reuse-first: the survey email toggle uses the existing generic step
 * {@code User (enable|disable) the "{toggle}" toggle} via {@code Toggle.SURVEY_EMAIL_NOTIFICATIONS},
 * and the five per-event notification toggles were added as {@code Toggle} constants so they
 * reuse that same step rather than getting steps of their own. The invite message delegates to
 * the {@code CreateSurveyPage.enterInviteMessage} method that already shipped.

 * In-app notifications read through the {@code TopNavigationBar} component, which already owned
 * the header bell locator. Email assertions go through {@code MailUtil} (Mailpit) — no
 * workbook/mail parsing is done inline, per the skill's util rules.
 */
public class SurveyNotificationSteps extends BaseSteps {

    // --- Invite message (N061) ---

    /**
     * The invite message is a {@code <textarea>}, which the generic
     * {@code User enter {string} into {string}} step cannot reach — the page method exists for
     * exactly this reason.
     */
    @When("User enter invite message {string}")
    public void userEnterInviteMessage(String message) {
        createSurveyPage().enterInviteMessage(message);
    }

    // --- In-app notifications (N047, N059, N060, N062, N066) ---

    @Then("In-app notification {string} should be received")
    public void inAppNotificationShouldBeReceived(String text) {

        By locator = By.xpath("//a[@data-module='NotificationMenu'][1]//span[text()]");
        String notificationMessage = waitUntilVisible(locator).getText();
        assertEquals(notificationMessage, text, "No in-app notification containing ");
    }

    @Then("In-app notification {string} should not be received")
    public void inAppNotificationShouldNotBeReceived(String text) {

        By locator = By.xpath("//a[@data-module='NotificationMenu'][1]//span[text()]");

        List<WebElement> notifications = DriverManager.getDriver().findElements(locator);

        boolean notificationFound = notifications.stream()
                .anyMatch(element -> element.getText().trim().equals(text));

        assertFalse(
                notificationFound,
                "Unexpected in-app notification was received: " + text
        );
    }

    @Then("survey email notification should be received for {string} with the following details:")
    public void surveyEmailNotificationShouldBeReceivedFor(String recipient, DataTable dataTable) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        // Wait for email to arrive
        boolean mailReceived = MailUtil.waitForMailFor(recipient, 10);

        assertTrue(mailReceived,
                "Survey invitation email was not received for: " + recipient);

        String subject = MailUtil.getLatestMailSubjectFor(recipient);
        String body = MailUtil.getLatestMailBodyFor(recipient);

        String bodyText = Jsoup.parse(body).text()
                .replaceAll("\\*", "")
                .replaceAll("\\s+", " ")
                .replaceAll("\"\\s*([^\"\\n]+?)\\s*\"", "\"$1\"")
                .trim();

        System.out.println("Email Recipient: " + recipient);
        System.out.println("Email Subject: " + subject);
        System.out.println("Email Body: " + bodyText);

        Map<String, String> expectedValues =
                dataTable.asMap(String.class, String.class);

        for (Map.Entry<String, String> entry : expectedValues.entrySet()) {

            String field = entry.getKey();
            String expectedValue = entry.getValue();

            switch (field) {

                case "Subject":
                    assertTrue(subject.contains(expectedValue),
                            "Email subject mismatch. Expected to contain: '" +
                                    expectedValue +
                                    "', Actual: '" + subject + "'"
                    );
                    break;

                case "Survey":
                case "Repository":
                case "Due Date":
                case "CustomMessage":
                    assertTrue(bodyText.contains(expectedValue),
                            "Email body does not contain expected " +
                                    field + ": '" + expectedValue + "'");
                    break;

                default:
                    throw new IllegalArgumentException(
                            "Unsupported email validation field: " + field
                    );
            }
        }
    }

    @Then("survey invitation email should be received for {string}")
    public void surveyInvitationEmailShouldBeReceivedFor(String recipient) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        boolean mailReceived = MailUtil.waitForMailFor(recipient, 10);

        assertTrue(mailReceived, "Survey invitation email was not received expectedly for: " + recipient);
    }

    @Then("survey invitation email should not be received for {string}")
    public void surveyInvitationEmailShouldNotBeReceivedFor(String recipient) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        boolean mailReceived = MailUtil.waitForMailFor(recipient, 10);

        assertFalse(mailReceived, "Survey invitation email was received unexpectedly for: " + recipient);
    }

    // --- Additions for testcase automation (N112, N129, N130, N148, N149, N293-N297,
    //     N311-N316, N321) ---
    //
    // Reuse-first: the five per-event toggles are driven by the existing generic
    // "User (enable|disable) the "{toggle}" toggle" step via the Toggle.SURVEY_NOTIFY_* constants,
    // in-app assertions stay on the shipped "In-app notification {string} should (not )?be
    // received", and Save uses the generic button step. Only the reads below are new.

    /**
     * Typed counterpart of the invitation-only steps above. Reminder, scope-modified and
     * co-author mails carry different subjects, so a single parameterised step covers them
     * rather than three near-duplicate steps. Values: invitation | reminder | scope-modified |
     * co-author.
     */
    @Then("survey {string} email should be received for {string}")
    public void surveyTypedEmailShouldBeReceivedFor(String mailType, String recipient) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        assertTrue(MailUtil.waitForMailFor(recipient, 10), "No survey email at all was received for: " + recipient);

        String subject = MailUtil.getLatestMailSubjectFor(recipient);
        String marker = subjectMarkerFor(mailType);

        assertTrue(subject.toLowerCase().contains(marker.toLowerCase()),
                "Expected a '" + mailType + "' survey email for " + recipient
                        + " (subject containing '" + marker + "') but the latest subject was: " + subject);
    }

    @Then("survey {string} email should not be received for {string}")
    public void surveyTypedEmailShouldNotBeReceivedFor(String mailType, String recipient) throws Exception {

        waitForAppReady();
        waitForCommonLoader();

        if (!MailUtil.waitForMailFor(recipient, 10)) {
            return;
        }

        String subject = MailUtil.getLatestMailSubjectFor(recipient);
        String marker = subjectMarkerFor(mailType);

        assertFalse(subject.toLowerCase().contains(marker.toLowerCase()),
                "A '" + mailType + "' survey email was received unexpectedly for " + recipient
                        + ". Subject: " + subject);
    }

    /** Subject keyword identifying each survey mail type. */
    private String subjectMarkerFor(String mailType) {
        return switch (mailType.toLowerCase()) {
            case "invitation"     -> "invited to a survey";
            case "reminder"       -> "reminder";
            case "scope-modified" -> "updated";
            case "co-author"      -> "co-author";
            case "completed"      -> "completed";
            default -> throw new IllegalArgumentException(
                    "Unsupported survey email type: " + mailType
                            + " (use invitation | reminder | scope-modified | co-author | completed)");
        };
    }

    // --- Notification Settings, Surveys section (N148, N149) ---

    @Then("Notification Settings Surveys section should list toggles:")
    public void notificationSettingsSurveysSectionShouldListToggles(DataTable dataTable) {

        waitForAppReady();
        waitForCommonLoader();

        for (String label : dataTable.asList()) {
            assertTrue(isDisplayed(surveyToggle(label)),
                    "Notification Settings Surveys section is missing the '" + label + "' toggle");
        }
    }

    @Then("Notification toggle {string} should be {string}")
    public void notificationToggleShouldBe(String label, String expectedState) {

        WebElement toggle = waitUntilVisible(surveyToggle(label));

        boolean actualState = toggle.isSelected();
        boolean expectedStateBoolean = expectedState.equalsIgnoreCase("on");

        assertEquals(
                actualState,
                expectedStateBoolean,
                "Notification toggle '" + label
                        + "' expected to be '" + expectedState
                        + "' but was '" + (actualState ? "on" : "off") + "'"
        );
    }

    private By surveyToggle(String label) {

        Map<String, String> toggleIds = Map.of(
                "Invited", "SurveyInvited",
                "Scope Modified", "SurveyScopeModified",
                "Completed", "SurveyCompleted",
                "Expiry Reminder", "SurveyExpiry",
                "Co-Author Added", "SurveyCoAuthor"
        );

        String id = toggleIds.get(label.trim());

        if (id == null) {
            throw new IllegalArgumentException(
                    "Unknown Survey notification toggle: " + label);
        }

        return By.id(id);
    }

    @When("User removes {string} from Co-Authors")
    public void userRemovesFromCoAuthors(String userName) {
        By loctor = By.xpath(
                "//ng-select[@data-test='survey-step1-coauthors-multiselect']" +
                        "//div[contains(@class, 'ng-value')]" +
                        "[.//span[text()='"+userName+"']]/span[contains(@class, 'ng-value-icon')]"
        );
        waitForClickable(loctor).click();
    }
}
