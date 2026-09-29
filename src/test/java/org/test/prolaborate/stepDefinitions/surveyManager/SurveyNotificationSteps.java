package org.test.prolaborate.stepDefinitions.surveyManager;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.MailUtil;

import static org.testng.Assert.assertEquals;
import static org.testng.Assert.assertFalse;
import static org.testng.Assert.assertTrue;
import static prolaborate.utils.WaitUtils.waitForAppReady;
import static prolaborate.utils.WaitUtils.waitForClickable;

/**
 * Survey invitation / completion notification steps for TC-SURV-N047, N059, N060, N061,
 * N062, N065, N066.
 *
 * Reuse-first: the survey email toggle uses the existing generic step
 * {@code User (enable|disable) the "{toggle}" toggle} via {@code Toggle.SURVEY_EMAIL_NOTIFICATIONS},
 * and the five per-event notification toggles were added as {@code Toggle} constants so they
 * reuse that same step rather than getting steps of their own. The invite message delegates to
 * the {@code CreateSurveyPage.enterInviteMessage} method that already shipped.
 *
 * In-app notifications read through the {@code TopNavigationBar} component, which already owned
 * the header bell locator. Email assertions go through {@code MailUtil} (Mailpit) — no
 * workbook/mail parsing is done inline, per the skill's util rules.
 */
public class SurveyNotificationSteps extends BaseSteps {

    /** Seconds to allow for an expected mail to arrive, and to settle before declaring none. */
    private static final int MAIL_TIMEOUT_SECONDS = 20;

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

    @When("User open the notification panel")
    public void userOpenTheNotificationPanel() {
        topNavigationBar().openNotificationPanel();
    }

    @Then("In-app notification {string} should be received")
    public void inAppNotificationShouldBeReceived(String text) {
        topNavigationBar().openNotificationPanel();
        assertTrue(topNavigationBar().hasNotificationContaining(text),
                "No in-app notification containing '" + text + "'. Received: "
                        + topNavigationBar().getNotificationTexts());
    }

    @Then("In-app notification {string} should not be received")
    public void inAppNotificationShouldNotBeReceived(String text) {
        topNavigationBar().openNotificationPanel();
        assertFalse(topNavigationBar().hasNotificationContaining(text),
                "An in-app notification containing '" + text + "' was received but should not be. "
                        + "Received: " + topNavigationBar().getNotificationTexts());
    }

    @Then("In-app notifications should be received by:")
    public void inAppNotificationsShouldBeReceivedBy(DataTable table) {
        for (String participant : table.asList()) {
            assertTrue(topNavigationBar().hasNotificationContaining(participant),
                    "No in-app notification found for '" + participant + "'");
        }
    }

    // --- Email notifications (N059, N060, N061, N065) ---

    @Then("Participant {string} should receive an invitation email")
    public void participantShouldReceiveAnInvitationEmail(String recipient) throws Exception {
        assertTrue(MailUtil.waitForMailFor(recipient, MAIL_TIMEOUT_SECONDS),
                "No invitation email was delivered to '" + recipient + "'");
    }

    @Then("No invitation email should be sent to {string}")
    public void noInvitationEmailShouldBeSentTo(String recipient) throws Exception {
        assertFalse(MailUtil.waitForMailFor(recipient, MAIL_TIMEOUT_SECONDS),
                "An invitation email was delivered to '" + recipient + "' but should not have been");
    }

    @Then("Invitation email to {string} should contain {string}")
    public void invitationEmailToShouldContain(String recipient, String expected) throws Exception {
        assertTrue(MailUtil.waitForMailFor(recipient, MAIL_TIMEOUT_SECONDS),
                "No invitation email was delivered to '" + recipient + "'");

        String body = MailUtil.getLatestMailBodyFor(recipient);
        assertTrue(body.contains(expected),
                "Invitation email to '" + recipient + "' does not contain '" + expected
                        + "'. Body: " + body);
    }

    @Then("Invitation email to {string} subject should be {string}")
    public void invitationEmailSubjectShouldBe(String recipient, String expected) throws Exception {
        assertEquals(MailUtil.getLatestMailSubjectFor(recipient), expected,
                "Invitation email subject mismatch for '" + recipient + "'");
    }

    /** Clears the Mailpit inbox so a per-recipient assertion starts from a known state. */
    @When("User clears the mail inbox")
    public void userClearsTheMailInbox() throws Exception {
        MailUtil.deleteAllMails();
    }

    // --- Notification settings (N066) ---

    /**
     * Opens the Surveys category of Notification Settings. The individual event switches are
     * driven afterwards by the existing generic toggle step via the {@code Toggle} constants
     * SURVEY_NOTIFY_*, so no per-event step exists here.
     */
    @When("User open Notification Settings")
    public void userOpenNotificationSettings() {
        topNavigationBar().clickProfileIcon();
        waitForClickable(org.openqa.selenium.By.xpath(
                "//*[self::a or self::button][normalize-space()='Notification Settings']")).click();
        waitForAppReady();
    }

    @When("User open the {string} notification category")
    public void userOpenTheNotificationCategory(String category) {
        waitForClickable(org.openqa.selenium.By.xpath(
                "//*[self::a or self::button or self::div][normalize-space()='" + category + "']")).click();
        waitForAppReady();
    }
}
