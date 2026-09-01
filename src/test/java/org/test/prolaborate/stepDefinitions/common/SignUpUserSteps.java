package org.test.prolaborate.stepDefinitions.common;

import io.cucumber.java.PendingException;
import io.cucumber.java.en.And;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.core.driver.DriverFactory;
import prolaborate.utils.MailUtil;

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

    @And("Create User with details and click Create Account")
    public void createUserWithDetailsAndClickCreateAccount() throws Exception {
        sleep();
        MailUtil.deleteAllMails();
        getDriver().findElement(By.xpath("//input[@id='firstName']")).sendKeys("Signup");
        getDriver().findElement(By.xpath("//input[@id='lastName']")).sendKeys("user");
        getDriver().findElement(By.id("email")).sendKeys("test@prolaborate.local");
        getDriver().findElement(By.id("Password")).sendKeys("Welcome@1234");
        getDriver().findElement(By.xpath("//button[text()='CREATE ACCOUNT']")).click();
        sleep();
        WebElement validationMessage = getDriver().findElement(By.xpath("//h4[text()=' Verify your email address']"));
        assertTrue(validationMessage.isDisplayed(), "SignUp Form is not setup properly\n--->TestCase Fail<---");
        System.out.println("Activation Link sent successfully to entered MailAddress");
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
