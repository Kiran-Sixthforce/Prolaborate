package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.core.driver.DriverFactory;
import prolaborate.utils.MailUtil;

import java.util.Map;

import static org.testng.Assert.assertTrue;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.sleep;

public class SignUpUserSteps extends BaseSteps {

    String activationLink;

    @And("^User (Enable|Disable) Sign Up Settings$")
    public void userSignUpSettings(String action) {
        sleep();
        if (action.equals("Enable")) {
            getDriver().findElement(By.xpath("//app-switchbtn//label[normalize-space(text())='Enable']")).click();
        } else {
            getDriver().findElement(By.xpath("//app-switchbtn//label[normalize-space(text())='Disable']")).click();
        }
    }

    @And("Create User with details and click Create Account:")
    public void createUserWithDetailsAndClickCreateAccount(DataTable dataTable) throws Exception {

        Map<String, String> userDetails = dataTable.asMap(String.class, String.class);

        String firstName = userDetails.get("First Name");
        String lastName = userDetails.get("Last Name");
        String email = userDetails.get("Email");

        sleep();
        MailUtil.deleteAllMails();
        getDriver().findElement(By.id("firstName")).sendKeys(firstName);
        getDriver().findElement(By.id("lastName")).sendKeys(lastName);
        getDriver().findElement(By.id("email")).sendKeys(email);
        getDriver().findElement(By.id("Password")).sendKeys("Welcome@1234");

        getDriver().findElement(By.xpath("//button[text()='CREATE ACCOUNT']")).click();

        sleep();

        WebElement validationMessage = getDriver().findElement(By.xpath("//h4[text()=' Verify your email address']"));
        assertTrue(validationMessage.isDisplayed(), "SignUp Form is not setup properly\n--->TestCase Fail<---");

    }

    @And("Activate the invite user account")
    public void activateTheInviteUserAccount() throws Exception {

        activationLink = MailUtil.getActivationLink();
        if (activationLink == null || activationLink.isEmpty()) {
            throw new RuntimeException("CRITICAL ERROR: Activation link was not found in Mailpit. " +
                    "Check if the email was actually sent and if Mailpit is running at http://localhost:8025");
        }
        activationLink = activationLink.trim();
        activationLink = activationLink.replaceAll("['\"<>]", "");
        System.out.println("Activation Link: " + activationLink);
        getDriver().get(activationLink);
    }
}
