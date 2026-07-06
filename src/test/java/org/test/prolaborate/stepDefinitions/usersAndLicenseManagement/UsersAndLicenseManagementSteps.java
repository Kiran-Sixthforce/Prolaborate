package org.test.prolaborate.stepDefinitions.usersAndLicenseManagement;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.TableUtil;

import java.util.ArrayList;
import java.util.List;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class UsersAndLicenseManagementSteps extends BaseSteps {


    private static List<String> portalSettingsMenu() {
        List<String> expectedAdminAccesses = new ArrayList<>();
        expectedAdminAccesses.add("Access Control Profiles");
        expectedAdminAccesses.add("Active Directory Single Sign On");
        expectedAdminAccesses.add("Email Templates");
        expectedAdminAccesses.add("Embeddable Link Defaults");
        expectedAdminAccesses.add("General Settings");
        expectedAdminAccesses.add("Health Checks");
        expectedAdminAccesses.add("Integrated Applications - Access Management");
        expectedAdminAccesses.add("Integrated Applications");
        expectedAdminAccesses.add("Manage Application Restrictions");
        expectedAdminAccesses.add("Mailer Configuration");
        expectedAdminAccesses.add("Monitor & Audit Console");
        expectedAdminAccesses.add("Notification Settings");
        expectedAdminAccesses.add("Personal Access Token");
        expectedAdminAccesses.add("Repositories");
        expectedAdminAccesses.add("Review Defaults");
        expectedAdminAccesses.add("SAML Single Sign On");
        expectedAdminAccesses.add("Sign Up Settings");
        expectedAdminAccesses.add("Theme Settings");
        expectedAdminAccesses.add("User and License Management");
        expectedAdminAccesses.add("User Group Management");
        return expectedAdminAccesses;
    }

    private static List<String> nonAdminAccess() {
        List<String> expectedNonAdminAccesses = new ArrayList<>();
        expectedNonAdminAccesses.add("Notification Settings");
        expectedNonAdminAccesses.add("Repositories");
        return expectedNonAdminAccesses;
    }

    @Then("User should get all admin access in menu")
    public void User_should_get_all_admin_access_in_menu() {
        waitForAppReady();
        List<String> actualAdminAccesses = new ArrayList<>();
        List<String> expectedAdminAccesses = portalSettingsMenu();
        waitUntilVisible(By.xpath("//h4[text()='Portal Settings']/..//following-sibling::div//a/div[1]"));
        List<WebElement> adminAccesses = getDriver().findElements(By.xpath("//h4[text()='Portal Settings']/..//following-sibling::div//a/div[1]"));
        assertEquals(adminAccesses.size(), portalSettingsMenu().size(), "Admin Accesses is not shown");
        for (WebElement access : adminAccesses) {

            System.out.println(access.getText());
            actualAdminAccesses.add(access.getText());
        }
        sort(actualAdminAccesses);
        sort(expectedAdminAccesses);
        assertEquals(actualAdminAccesses, expectedAdminAccesses, "Admin Accesses is not shown\n--TestCase Fail--");
        System.out.println("Admin Accesses is shown\n--TestCase Pass--");
    }

    @Then("User should not get all admin access in menu")
    public void User_should_not_get_all_admin_access_in_menu() {
        sleep();
        List<String> actualNonAdminAccesses = new ArrayList<>();
        List<String> expectedNonAdminAccesses = nonAdminAccess();
        List<WebElement> adminAccesses = getDriver().findElements(By.xpath("//h4[text()='Portal Settings']/..//following-sibling::div//a/div[1]"));
        assertEquals(adminAccesses.size(), nonAdminAccess().size(), "Admin Accesses is shown");
        for (WebElement access : adminAccesses) {
            System.out.println(access.getText());
            actualNonAdminAccesses.add(access.getText());
        }
        assertEquals(actualNonAdminAccesses, expectedNonAdminAccesses, "Admin Accesses is shown\n--TestCase Fail--");
        System.out.println("Non Admin Accesses is shown\n--TestCase Pass--");
    }

    @Then("^Status should be displayed (Active|Inactive) in table for user \"([^\"]*)\"$")
    public void Status_should_be_displayed_in_table_for_user(String expectedStatus, String userName) {
        waitForAppReady();
        waitForCommonLoader();

        int statusColumnIndex = TableUtil.getColumnIndex("Status");
        int userNameColumnIndex = TableUtil.getColumnIndex("User Name");

        String statusOfUser = getDriver().findElement(By.xpath("//span[text()='" + userName + "']//following::td[" + (statusColumnIndex - userNameColumnIndex) + "]")).getText();

        assertEquals(statusOfUser,expectedStatus, "Status is not shown properly\n--->TestCase Fail<---");

    }

    @Then("Error message should be displayed for trying login inactive user")
    public void Error_message_should_be_displayed_for_trying_login_inactive_user() {
        sleep();
        String msg = getDriver().findElement(By.xpath("//div[contains(@class,'validation')]")).getText().trim();
        System.out.println(msg);
        assertEquals(msg, "Account inactive. Please contact the administrator.");
        System.out.println("Error message shown\nTestcase pass");
    }

    @Then("Confirmation PopUp window should be displayed for Delete user from Portal")
    public void confirmationPopUpWindowShouldBeDisplayedForDeleteUserFromPortal() {
        waitForCommonLoader();
        boolean confirmationPopUpWindow = getDriver().findElement(By.xpath("//app-confirmdialog")).isDisplayed();
        assertTrue(confirmationPopUpWindow, "Confirmation Window not displayed\nTestCase Fail");
        System.out.println("Confirmation Window Displayed\nTestCase Pass");

        WebElement header = getDriver().findElement(By.xpath("//app-confirmdialog/div/h4"));
        assertEquals(header.getText(), "Delete User");
        System.out.println("Confirmation PopUp window Header shown Properly");

        WebElement body = getDriver().findElement(By.xpath("//app-confirmdialog/div/p"));
        assertEquals(body.getText(), "Are you sure you want to delete this user?");
        System.out.println("Confirmation PopUp window Body content shown Properly");

    }

    @Then("Edit User Group page should not list user {string}")
    public void editUserGroupPageShouldNotListUser(String userNames) {
        sleep();
        waitForCommonLoader();

        String[] expectedAbsentUsers = userNames.split(",");

        List<String> presentedUsers = new ArrayList<>();

        List<WebElement> listedUsers = getDriver().findElements(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[text()]"));

        for(WebElement presentedUser : listedUsers){
            presentedUsers.add(presentedUser.getText());
        }

        for(String absentUser : expectedAbsentUsers){
            assertFalse(presentedUsers.contains(absentUser),"AbsentUser available: "+absentUser);
        }
        System.out.println("Users properly listed\nTestCase Pass");
        System.out.println("Verified users are NOT listed: " + userNames+"\nTestCase Pass");
    }

    @Then("Validate the repository membership window is disappeared when click close button")
    public void validateTheRepositoryMembershipWindowIsDisappearedWhenClickCloseButtonRow() {
        sleep();
        By xpath = By.xpath("//ngb-modal-window");
        waitForInvisibility(xpath);
//        assertFalse(xpath.isDisplayed(), "Repository Membership Window appeared\n--->TestCase Fail<---");
        System.out.println("Repository Membership window disappeared");
    }

    @Then("Validate the user can able to login by temporary password {string}")
    public void validateTheUserCanAbleToLoginByTemporaryPasswordUserTempPasswordRow(String tempPassword) {
        sleep();
        loginPage().login(ConfigReader.get("user.email"),tempPassword);
        sleep();
        String pageSource = getDriver().getPageSource();
        assert pageSource != null;
        boolean setPassword = pageSource.contains("Set Password");
        assertTrue(setPassword, "Set Password Page is not Shown\n--->TestCase Fail<---");
        System.out.println("Set Password Page is shown \n--->TestCase Pass<---");
    }

    @Then("The toggle status of {string} in edit user page for {string} should be {string}")
    public void validateToggleStatusInEditUserPage(String toggleLabel, String user, String expectedState) {

        waitForCommonLoader();

        // Locate toggle input using label context
        WebElement toggle = waitUntilVisible(By.xpath("//label[normalize-space()='" + toggleLabel + "']/following-sibling::div//input[@type='checkbox']"));

        // Locate toggle text (Yes / No / Active / Inactive)
        WebElement toggleText = waitUntilVisible(By.xpath("//label[normalize-space()='" + toggleLabel + "']/parent::div//span[normalize-space(text())]"));

        boolean actualToggleState = toggle.isSelected();
        String actualTextState = toggleText.getText().trim();

        boolean expectedToggleState = expectedState.equalsIgnoreCase("Yes") || expectedState.equalsIgnoreCase("Active") || expectedState.equalsIgnoreCase("Unblock");

        System.out.println(toggleLabel + " Toggle for " + user + " : " + actualToggleState);
        System.out.println(toggleLabel + " Text for " + user + " : " + actualTextState);

        assertEquals(actualToggleState, expectedToggleState, toggleLabel + " toggle state mismatch for user: " + user);

        assertEquals(actualTextState, expectedState, toggleLabel + " toggle text mismatch for user: " + user);
    }

    @And("Open review {string}")
    public void openReview(String reviewName) {
//        getDriver().findElement(By.xpath("//app-review-management-cards-list//h4/span[normalize-space(text())='"+reviewName+"']")).click();
        waitUntilVisible(By.xpath("//div[starts-with(@class,'review-heading') and normalize-space(text())='"+reviewName+"']")).click();
    }
}
