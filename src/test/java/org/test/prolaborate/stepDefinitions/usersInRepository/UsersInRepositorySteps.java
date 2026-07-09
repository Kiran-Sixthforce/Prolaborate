package org.test.prolaborate.stepDefinitions.usersInRepository;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.locators.RelativeLocator;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.DashboardSteps;
import org.test.prolaborate.stepDefinitions.common.UserGroupSteps;
import prolaborate.utils.ActionUtils;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.TableUtil;
import prolaborate.utils.WaitUtils;

import java.util.*;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.WaitUtils.*;

public class UsersInRepositorySteps extends BaseSteps {


    @Then("Added User should be available in Table")
    public void addedUserShouldBeAvailableInTable() {
        waitForAppReady();
        waitForCommonLoader();

        int email = TableUtil.getColumnIndex("Email");

        List<String> emails = new ArrayList<>();
        List<WebElement> emailsList = getDriver().findElements(By.xpath("//td["+email+"]//span[text()][1]"));
        for (WebElement mail : emailsList) {
            emails.add(mail.getText().trim());
        }

        System.out.println("List Of Email in Table - " + emails);
        assertTrue(emails.contains(ConfigReader.get("user.email")), "User not added\n--->TestCase Fail<---");
    }

    @Then("Added user should listed in Users table {string}")
    public void addedUserShouldListedInUsersTable(String expectedMail) {

        waitForCommonLoader();
        List<String> emails = new ArrayList<>();
        List<WebElement> emailsList = getDriver().findElements(By.xpath("//td[3]//span[text()][1]"));
        for (WebElement mail : emailsList) {
            emails.add(mail.getText().trim());
        }
        System.out.println("List Of Email in Table - " + emails);
        assertTrue(emails.contains(expectedMail), "User not added\n--->TestCase Fail<---");
    }

    @Then("Warning PopUp window should displayed for user is already exist in Prolaborate")
    public void warningPopUpWindowShouldDisplayedForUserIsAlreadyExistInProlaborate() {
        waitForCommonLoader();
        boolean confirmationPopUpWindow = getDriver().findElement(By.xpath("//app-confirmdialog")).isDisplayed();
        assertTrue(confirmationPopUpWindow, "Confirmation Window not displayed\nTestCase Fail");

        WebElement header = getDriver().findElement(By.xpath("//app-confirmdialog/div/h4"));
        assertEquals(header.getText(), "User already exists!");
        System.out.println("Confirmation PopUp window Header shown Properly");

        WebElement body = getDriver().findElement(By.xpath("//app-confirmdialog/div/p"));
        assertEquals(body.getText(), "The user you are trying to add already exists in an another repository. Do you wish to import the details?");
        System.out.println("Confirmation PopUp window Body content shown Properly");

    }

    @Then("Validation error message should be displayed under the email field {string} {string}")
    public void validationErrorMessageShouldBeDisplayedUnderTheEmailField(String expectedMessage, String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement emailFieldValidationMessage = getDriver().findElement(By.xpath("(//app-validation)[1]"));
        assertEquals(emailFieldValidationMessage.getText(), expectedMessage, "Validation Message is not shown Properly\n TestCase Fail");
    }

    @Then("User should not able to save {string}")
    public void user_should_not_able_to_save(String testCase) {
        System.out.println(testCase);
        String title = getDriver().getTitle();
        assertEquals(title, "Add User | Prolaborate", "User can able to save with existing active mail \n TestCase Fail");
    }

    @Then("^User and UserGroup dropdown in access permissions page should list \"([^\"]*)\" (User Group|User)$")
    public void userAndUserGroupDropdownInAccessPermissionsPageShouldList(String expectedText, String sessionName) {
        waitForCommonLoader();
        List<String> users = new ArrayList<>();
        accessPermissionPage().openUserOrGroupSelectorDropdown();
        By userSection = By.xpath("//div[contains(@class,'ng-optgroup') and normalize-space()='"+sessionName+"']");
        List<WebElement> usersName = getDriver().findElements(RelativeLocator.with(By.xpath("//div[@role='option']//span[1]")).below(userSection));
        for (WebElement user : usersName) {
            users.add(user.getText().trim());
        }
        System.out.println(users);
        assertTrue(users.contains(expectedText), "Expected "+sessionName+" not listed\n TestCase Fail" );
    }

    @Then("^User and UserGroup dropdown in access permissions page should not list \"([^\"]*)\" (User Group|User)$")
    public void userAndUserGroupDropdownInAccessPermissionsPageShouldNotList(String expectedText, String sessionName) {
        waitForCommonLoader();
        List<String> users = new ArrayList<>();
        accessPermissionPage().openUserOrGroupSelectorDropdown();
        By userSection = By.xpath("//div[contains(@class,'ng-optgroup') and normalize-space()='"+sessionName+"']");
        List<WebElement> usersName = getDriver().findElements(RelativeLocator.with(By.xpath("//div[@role='option']//span[1]")).below(userSection));
        for (WebElement user : usersName) {
            users.add(user.getText().trim());
        }
        System.out.println(users);
        assertFalse(users.contains(expectedText), "Expected "+sessionName+" listed\n TestCase Fail" );
    }

    @Then("User should be see active user groups in dropdown")
    public void user_should_be_see_active_user_groups_in_dropdown() {
        waitForCommonLoader();
        List<String> groupnamelist = new ArrayList<>();

        getDriver().findElement(By.xpath("//label[normalize-space(text())='User Group Membership']/following-sibling::app-select/ng-select")).click();

        sleep();
        List<WebElement> dropdownList = getDriver().findElements(By.xpath("//span[contains(@class,'select-option-label')]"));
        for (WebElement groups : dropdownList) {
            groupnamelist.add(groups.getText());
        }
        System.out.println(groupnamelist);

        sort(UserGroupSteps.groupName);
        sort(groupnamelist);

        assertEquals(groupnamelist, UserGroupSteps.groupName, "All Groups are not available\nTestCase Fail");
    }

    @Then("User should be see all dashboards in dashboard list dropdown")
    public void user_should_be_see_all_dashboards_in_dashboard_list_dropdown() {
        sleep();
        List<WebElement> list = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        List<String> dashboardlist = new ArrayList<>();
        for (WebElement webElement : list) {
            dashboardlist.add(webElement.getText());
        }
        System.out.println(dashboardlist);

        sort(DashboardSteps.repositoryDashboards.get("Test Repository"));
        sort(dashboardlist);

        assertEquals(dashboardlist, DashboardSteps.repositoryDashboards.get("Test Repository"), "All Dashboard are not available\nTestCase Fail");
    }

    @Then("Mandatory fields error message should displayed")
    public void mandatoryFieldsErrorMessageShouldDisplayed() {
        sleep();
        List<String> msg = new ArrayList<>();
        msg.add("Email is required");
        msg.add("Password is required");
        msg.add("First name is required");
        msg.add("Last name is required");
        sleep();
        List<WebElement> row1 = getDriver().findElements(By.xpath("(//app-validation)"));
        List<String> msgshowed = new ArrayList<>();
        for (WebElement webElement : row1) {
            msgshowed.add(webElement.getText());
        }
        System.out.println(msgshowed);
        assertEquals(msgshowed, msg, "Input Field Validation error message is not displayed\n TestCase Fail");
    }

    @When("User enter the email without specified domain")
    public void userEnterTheEmailWithoutSpecifiedDomain() {
        waitForCommonLoader();
        waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys("test");
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys("firstname");
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys("lastname");
        waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(ConfigReader.get("user.password"));
    }

    @Then("Email field error message should displayed for without domain")
    public void emailFieldErrorMessageShouldDisplayedForWithoutDomain() {
        sleep();
        String er = getDriver().findElement(By.xpath("(//app-validation)[1]")).getText();
        assertEquals(er, "Enter a valid Email ID. Include @ and . in the Email", "Error Message is not shown Properly\nTestCase Fail");
    }

    @When("User navigate to create Review -Add Contributors tab")
    public void user_navigate_to_create_Review_Add_Contributors_tab() {
        waitForAppReady();
        waitForCommonLoader();

        getDriver().findElement(By.xpath("//label[text()='Review Dates *']/following::button[2]")).click();// end date
        sleep();
        getDriver().findElement(By.xpath("//div[contains(@class,'today')]//following::div[2]")).click();// date
        getDriver().findElement(By.xpath("//span[text()='Next']")).click(); // next button
        sleep(3000);
        getDriver().findElement(By.xpath("//div[@class='p-checkbox-box']")).click();
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Next']")).click(); // next button
    }

    @Then("User should be see added user in Add Contributors tab")
    public void user_should_be_see_added_user_in_Add_Contributors_tab() {
        waitForCommonLoader();
        boolean user = getDriver().findElement(By.xpath("//div[contains(text(),'" + ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") + "')]")).isDisplayed();
        assertTrue(user, "User is not listed in Add Contributors tab\nTestCase Fail");
    }

    @Then("Invite user should be added in repository user invited collaborators list")
    public void invite_user_should_be_added_in_repository_user_invited_collaborators_list() {
        waitForAppReady();
        waitForCommonLoader();

        List<String> emails = new ArrayList<>();
        List<WebElement> emailsList = getDriver().findElements(By.xpath("//td[2]//span[text()][1]"));
        for (WebElement mail : emailsList) {
            emails.add(mail.getText().trim());
        }
        System.out.println("List Of Email in Table - " + emails);
        assertTrue(emails.contains("test@prolaborate.local"), "User not added\n--->TestCase Fail<---");
    }

    @Then("User should not listed in access control list in access permission page {string}")
    public void userShouldNotListedInAccessControlListInAccessPermissionPage(String expectedText) {
        waitForCommonLoader();
        String text = expectedText.equals("testuser") ? ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") : expectedText;
        List<String> users = new ArrayList<>();
        By userOrGroup = By.xpath("//td//p[1]");
        List<WebElement> list = getDriver().findElements(userOrGroup);
        for (WebElement user : list) {
            users.add(user.getText().trim());
        }
        System.out.println(users);
        assertFalse(users.contains(text), "User is Listed in access control list \n TestCase Fail");
    }

    @Then("Confirmation PopUp window should be displayed for Remove user from Repository")
    public void confirmationPopUpWindowShouldBeDisplayedForRemoveUserFromRepository() {
        waitForCommonLoader();
        boolean confirmationPopUpWindow = getDriver().findElement(By.xpath("//app-confirmdialog")).isDisplayed();
        assertTrue(confirmationPopUpWindow, "Confirmation Window not displayed\nTestCase Fail");
        System.out.println("Confirmation Window Displayed\nTestCase Pass");

        WebElement header = getDriver().findElement(By.xpath("//app-confirmdialog/div/h4"));
        assertEquals(header.getText(), "Remove User");
        System.out.println("Confirmation PopUp window Header shown Properly");

        WebElement body = getDriver().findElement(By.xpath("//app-confirmdialog/div/p"));
        assertEquals(body.getText(), "Are you sure you want to remove this user?");
        System.out.println("Confirmation PopUp window Body content shown Properly");
    }

    @Then("User should be not listed in users table {string}")
    public void userShouldBeNotListedInUsersTable(String userName) {
        waitForCommonLoader();
        List<String> names = new ArrayList<>();
        List<WebElement> namesList = getDriver().findElements(By.xpath("//td[2]//span[text()][1]"));
        for (WebElement name : namesList) {
            names.add(name.getText().trim());
        }
        System.out.println("List Of User in Table - " + names);
        assertFalse(names.contains(userName), "User not Removed\n--->TestCase Fail<---");
    }

    @When("User create one review with added user")
    public void user_create_one_review_with_added_user() {

        String testUser = ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname");

        waitForClickable(By.xpath("//label[text()='Review Dates *']/following::button[2]")).click();// end date
        waitForClickable(By.xpath("//div[contains(@class,'today')]//following::div[2]")).click();// date
        waitForClickable(By.xpath("//span[text()='Next']")).click(); // next button
        waitUntilVisible(By.xpath("//li[@aria-label='Enterprise Architecture Model']")).click();
        waitForClickable(By.xpath("//span[text()='Next']")).click(); // next button
        waitForCommonLoader();
        WebElement user = getDriver().findElement(By.xpath("//div[normalize-space(text())='" + testUser + "']"));
        ActionUtils.mouseHover(user);
        waitForClickable(By.xpath("//div[normalize-space(text())='" + testUser + "']/following::span[1]")).click();// add user in review

        waitForClickable(By.xpath("//button//span[text()='Add New Review']")).click();// create review
        waitForClickable(By.xpath("//span[text()='Open Reviews List']")).click();// open review list

    }

    @Then("Added user should be removed from the existing Review")
    public void added_user_should_be_removed_from_the_existing_Review() {
        sleep();
        String testUser = ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname");
        String contributorName = getDriver().findElement(By.xpath("//app-review-detail-view-charts-status-contributors//td[1]")).getText();
        assertNotEquals(testUser, contributorName, "User is not Removed from Review\n TestCase Fail");
    }

    @Then("User should redirected to default dashboard page {string}")
    public void userShouldRedirectedToDefaultDashboardPage(String expectedDashboardName) {
        waitForAppReady();

        waitUntilVisible(By.xpath("//h3[normalize-space()='"+expectedDashboardName+"']"));
    }

    @Then("User should redirected to Welcome to Prolaborate Page")
    public void userShouldRedirectedToWelcomeToProlaboratePage() {
        sleep();
        String pageTest1 = getDriver().findElement(By.xpath("//h3")).getText().trim();
        assertEquals(pageTest1, "Welcome to Prolaborate!", "User is not restricted to proper page\n<---TestCase Fail--->");

        String pageTest2 = getDriver().findElement(By.xpath("//h3/following-sibling::p")).getText().trim();
        assertEquals(pageTest2, "Please contact your administrator", "User is not restricted to proper page\n<---TestCase Fail--->");
    }

    @Then("Users should be removed from list in table {string}")
    public void users_should_be_removed_from_list_in_table(String usersName) {
        waitForCommonLoader();
        String[] expected = usersName.split(",");
        List<String> expectedList = new ArrayList<>(Arrays.asList(expected));
        List<String> names = new ArrayList<>();
        List<WebElement> namesList = getDriver().findElements(By.xpath("//td[2]//span[text()][1]"));
        for (WebElement name : namesList) {
            names.add(name.getText().trim());
        }
        System.out.println("List Of User in Table - " + names);
        for (String expect : expectedList) {
            assertFalse(names.contains(expect), "User not Removed\n--->TestCase Fail<---");
        }
    }

    @Then("Admin user should able to delete admin user {string}")
    public void admin_user_should_able_to_delete_admin_user(String user) {
        waitForAppReady();
        waitForCommonLoader();
        String checkbox = getDriver().findElement(By.xpath("//span[text()='" + user + "']/ancestor::td/preceding-sibling::td//p-tablecheckbox")).getAttribute("class");
        assert checkbox != null;
        assert !checkbox.isEmpty();
        assertFalse(checkbox.contains("disable"), "User not able to delete\n--->TestCase Fail<---");
    }

    @Then("Chosen dashboard should be show under default dashboard {string}")
    public void chosenDashboardShouldBeShowUnderDefaultDashboard(String dashboard) {
        sleep();
        String dashboardName = getDriver().findElement(By.xpath("//label[text()='Default Dashboard']//following::div[1]//i/following-sibling::span")).getText();
        System.out.println(dashboardName);
        assertEquals(dashboardName, dashboard, "TestCase Fail");
        System.out.println("chosen dashboard is visible in under dashboard\nTestCase pass");
    }

    @Then("Default time zone should be shown under the time zone")
    public void default_time_zone_should_be_shown_under_the_time_zone() {
        sleep();
        String timezone = getDriver().findElement(By.xpath("//input[@aria-label='Time Zone']")).getAttribute("value");// time zone field
        assertEquals(timezone, "UTC", "Default Time zone shown Incorrectly \nTestCase Fail");
        System.out.println("Default Time zone shown properly\nTestCase Pass ");

    }

    @Then("Email ID , First Name and Last Name of the user should be visible {string} {string} {string}")
    public void email_ID_First_Name_and_Last_Name_of_the_user_should_be_visible(String expectedFirstName,String expectedLastName,String expectedEmail) {

        WaitUtils.waitForCommonLoader();

        String actualFirstName = getDriver().findElement(By.xpath("//label[text()='First Name']/following::input[1]")).getAttribute("value");
        String actualLastName = getDriver().findElement(By.xpath("//label[text()='Last Name']/following::input[1]")).getAttribute("value");
        String actualEmail = getDriver().findElement(By.xpath("//label[text()='Email']/following::input[1]")).getAttribute("value");

        assertNotNull(actualEmail, "Email is NULL");
        assertFalse(actualEmail.isEmpty(), "Email is EMPTY");

        assertNotNull(actualFirstName, "First Name is NULL");
        assertFalse(actualFirstName.isEmpty(), "First Name is EMPTY");

        assertNotNull(actualLastName, "Last Name is NULL");
        assertFalse(actualLastName.isEmpty(), "Last Name is EMPTY");

        assertEquals(actualEmail, expectedEmail, "Email mismatch");
        assertEquals(actualFirstName, expectedFirstName, "First Name mismatch");
        assertEquals(actualLastName, expectedLastName, "Last Name mismatch");

        System.out.println("User details are displayed correctly\nTestCase pass");

    }

    @Then("Add Existing User Tab option should be available near Add User Tab {string}")
    public void add_Existing_User_Tab_option_should_be_available_near_Add_User_Tab(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean displayed = getDriver().findElement(By.xpath("//span[text()='Add Existing Users ']")).isDisplayed();
        assertTrue(displayed, "Add Existing Users Button Not Available\nTestCase Fail");
        System.out.println("Add Existing User tab is shown\nTestCase Pass");
    }

    @Then("Add Existing Users page should be shown {string}")
    public void add_Existing_Users_page_should_be_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        String pageTitle = getDriver().getTitle();
        String pageHeading = getDriver().findElement(By.xpath("//h3//span[@role='heading']")).getText();
        assertEquals(pageTitle, "Add Existing Users | Prolaborate");
        assertEquals(pageHeading, "Add Existing Users");
        System.out.println("User properly navigated to Add Existing Users Page\nTestCase Pass");
    }

    @Then("Search option should be shown {string}")
    public void search_option_should_be_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean searchInputField = getDriver().findElement(By.xpath("//app-datatables-common-filter//input[@placeholder='Search']")).isDisplayed();
        assertTrue(searchInputField, "Search Field is not available\nTestCase Fail");
        System.out.println("Search Field is Available\nTestCase Pass");
    }

    @Then("Validating search results shown properly based on username {string}")
    public void validating_search_results_shown_properly_based_on_username(String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement searchField = getDriver().findElement(By.xpath("//app-datatables-common-filter//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys("test user1");
        sleep();

        waitForCommonLoader();

        List<WebElement> userNames = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
        for (WebElement userName : userNames) {
            assertTrue(userName.getText().contains("test user1"), "Search Result not based on search\n--->TestCase Fail<---");
        }
    }

    @Then("Validating search results shown properly based on mail {string}")
    public void validating_search_results_shown_properly_based_on_mail(String testCase) {
        sleep();
        WebElement searchField = getDriver().findElement(By.xpath("//app-datatables-common-filter//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys("testuser2@mail.com");

        System.out.println(testCase);
        sleep(2000);

        String name = getDriver().findElement(By.xpath("//tr//td[2]")).getText();
        assertEquals(name, "test user2");
        System.out.println("Search result is shown properly\nTestCase Pass");
    }

    @Then("Validating search results shown properly based on type {string}")
    public void validating_search_results_shown_properly_based_on_type(String testCase) {
        sleep();
        WebElement searchField = getDriver().findElement(By.xpath("//app-datatables-common-filter//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys("Registered User");

        System.out.println(testCase);
        sleep(2000);

        String name = getDriver().findElement(By.xpath("//tr//td[2]")).getText();
        assertEquals(name, "test user1");
        System.out.println("Search result is shown properly\nTestCase Pass");
    }

    @Then("Validating search results shown based on search content contains {string}")
    public void validating_search_results_shown_based_on_search_content_contains(String testCase) {
        sleep();
        WebElement searchField = getDriver().findElement(By.xpath("//app-datatables-common-filter//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys("test");

        System.out.println(testCase);
        sleep();
        List<WebElement> name = getDriver().findElements(By.xpath("//tr//td[2]"));
        for (WebElement webElement : name) {
            String text = webElement.getText();
            assertTrue(text.contains("test"));
        }
        System.out.println("Search Result shown Properly\nTestCase Pass");
    }

    @Then("Validate username is not clickable")
    public void validate_username_is_not_clickable() {
        waitForAppReady();
        waitForCommonLoader();
        waitForClickable(By.xpath("(//tr//td[2]//span[1]//span)[1]")).click();
    }

    @Then("Validate column search results is shown properly based on search \\(column {int}) \\(searchContent {int}) {string}")
    public void validate_column_search_results_is_shown_properly_based_on_search_column_searchContent_row(Integer index, Integer userNo, String testCase) {
        sleep();
        getDriver().navigate().refresh();
        sleep();
        WebElement s = getDriver().findElement(By.xpath("(//tr[1]//th[" + index + "]//div)[3]"));
        s.click();
        if (index == 2) {
            getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).sendKeys(ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") + userNo);
        } else if (index == 3) {
            getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).sendKeys(ConfigReader.get("user.firstname") + ConfigReader.get("user.lastname") + userNo + "@mail.com");
        }
        System.out.println(testCase);
        sleep(2000);
        String name = getDriver().findElement(By.xpath("//tr//td[" + index + "]")).getText();
        if (index == 2) {
            boolean equals = name.equals(ConfigReader.get("user.firstname") + " " + ConfigReader.get("user.lastname") + userNo);
            assertTrue(equals);
        } else if (index == 3) {
            boolean equals = name.equals(ConfigReader.get("user.firstname") + ConfigReader.get("user.lastname") + userNo + "@mail.com");
            assertTrue(equals);
        }
    }

    @Then("Validate type column search results is shown properly based on search \\(searchContent {string}) {string}")
    public void validate_type_column_search_results_is_shown_properly_based_on_search_searchContent(String searchContent, String testCase) {
        sleep();
        getDriver().navigate().refresh();
        sleep();
        WebElement s = getDriver().findElement(By.xpath("(//tr[1]//th[4]//div)[3]"));//filter option
        s.click();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).sendKeys(searchContent);
        System.out.println(testCase);
        sleep(2000);
        String name = getDriver().findElement(By.xpath("//tr//td[4]")).getText();
        assertEquals(name, searchContent);
        System.out.println("Search Properly working\nTestCase Pass");
    }

    @Then("Validate the user can able to change pagination value {string}")
    public void validate_the_user_can_able_to_change_pagination_value_rowNo(String testCase) {
        sleep();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//p-select")).click();
        getDriver().findElement(By.xpath("//span[text()=20]")).click();
        String displayedValue = getDriver().findElement(By.xpath("//p-select/span")).getText();
        assertEquals(displayedValue, "20");
        System.out.println("User can change the pagination value\nTestCase Pass");
    }

    @Then("Validate the user limit is reached {int} then balance user is shown in next page {string}")
    public void validate_the_user_limit_is_reached_then_balance_user_is_shown_in_next_page_rowNo(Integer numberOfUser, String testCase) {
        sleep();
        System.out.println(testCase);
        String[] dateParsed = getDriver().findElement(By.xpath("//p-paginator//span[1]")).getText().split(" ");
        int totalNumberOfUser = Integer.parseInt(dateParsed[5].trim());
        System.out.println("Total Number of users - " + totalNumberOfUser);
        int size = getDriver().findElements(By.xpath("//td[2]")).size();
        System.out.println("Number of user shown in page one - " + size);
        getDriver().navigate().refresh();
        assertTrue(size == numberOfUser && totalNumberOfUser != size);
        System.out.println("Entries Count is shown properly\nTestCase Pass");
    }

    @Then("Validate Next and previous should be shown {string}")
    public void validate_Next_and_previous_should_be_shown(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        boolean prevIcon = getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'prev')]")).isDisplayed();
        boolean nextIcon = getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'next')]")).isDisplayed();
        assertTrue(prevIcon && nextIcon);
        System.out.println("Next and previous button is shown\nTestCase Pass");
    }

    @Then("Validate next and previous button redirect to respective page {string}")
    public void validate_next_and_previous_button_redirect_to_respective_page(String testCase) {
        sleep();
        System.out.println(testCase);

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'next')]")).click();
        waitForCommonLoader();
        List<String> secondPageList = new ArrayList<>();
        List<WebElement> secondPage = getDriver().findElements(By.xpath("//h3//span[text()='Add Existing Users']//following::tbody//td[2]"));
        for (WebElement webElement : secondPage) {
            secondPageList.add(webElement.getText());
        }

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'prev')]")).click();
        waitForCommonLoader();
        List<String> firstPageList = new ArrayList<>();
        List<WebElement> firstPage = getDriver().findElements(By.xpath("//h3//span[text()='Add Existing Users']//following::tbody//td[2]"));
        for (WebElement webElement : firstPage) {
            firstPageList.add(webElement.getText());
        }
        assertNotEquals(firstPageList, secondPageList);
        System.out.println("Next previous page is properly redirected\ntestCase Pass");
    }

    @Then("Validate FirstPage FinalPage Option is shown {string}")
    public void validate_First_Page_Final_Page_Option_is_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean firstPageRedirectIcon = getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'first')]")).isDisplayed();
        boolean lastPageRedirectIcon = getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'last')]")).isDisplayed();
        assertTrue(lastPageRedirectIcon && firstPageRedirectIcon);
        System.out.println("first and last button is shown\nTestCase Pass");
    }

    @Then("Validate FirstPage FinalPage directs respective page when clicked {string}")
    public void validate_First_Page_Final_Page_directs_respective_page_when_clicked(String testCase) {
        sleep();
        System.out.println(testCase);

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'last')]")).click();
        sleep();
        List<String> lastPageList = new ArrayList<>();
        List<WebElement> lastPage = getDriver().findElements(By.xpath("//h3//span[text()='Add Existing Users']//following::tbody//td[2]"));
        for (WebElement element : lastPage) {
            lastPageList.add(element.getText());
        }
        String entriesShown = getDriver().findElement(By.xpath("//p-paginator//span[contains(@class,'p-paginator-current')]")).getText().trim();
        assertEquals(entriesShown, "Showing 21 to 30 of 30 entries");
        sleep();
        String aClass = getDriver().findElement(By.xpath("//span[contains(@class,'p-paginator-pages')]/button[@aria-label='3']")).getAttribute("class");
        assert aClass != null;
        boolean selectedPage = aClass.contains("selected");
        assertTrue(selectedPage);

        getDriver().findElement(By.xpath("//p-paginator//button[contains(@class,'first')]")).click();
        sleep();
        List<String> firstPageList = new ArrayList<>();
        List<WebElement> firstPage = getDriver().findElements(By.xpath("//h3//span[text()='Add Existing Users']//following::tbody//td[2]"));
        for (WebElement webElement : firstPage) {
            firstPageList.add(webElement.getText());
        }
        entriesShown = getDriver().findElement(By.xpath("//p-paginator//span[contains(@class,'p-paginator-current')]")).getText().trim();
        assertEquals(entriesShown, "Showing 1 to 10 of 30 entries");
        sleep();
        aClass = getDriver().findElement(By.xpath("//span[contains(@class,'p-paginator-pages')]/button[@aria-label='1']")).getAttribute("class");
        assert aClass != null;
        selectedPage = aClass.contains("selected");
        assertTrue(selectedPage);

        assertNotEquals(firstPageList, lastPageList);
        System.out.println("Last and First page is properly redirected\nTestCase Pass");

    }

    @When("User click column header {string}")
    public void UserClickColumnHeader(String columnHeader) {
        sleep();
        getDriver().findElement(By.xpath("//th//span[text()='" + columnHeader + "']")).click();
    }

    @Then("^Validate list should be ascending order in (User Name|Email|Type) column in Add Existing Users page \"([^\"]*)\"$")
    public void validate_list_should_be_ascending_order_in_column_in_Add_Existing_Users_Page(String action, String testCase, DataTable dataTable) {
        sleep();
        List<List<String>> rows = dataTable.asLists(String.class);
        List<String> values = rows.get(0); // [A, B, C, D]
        System.out.println(testCase);
        String[] Type = {"Prolaborate Admin", "Prolaborate Admin", "Registered User", "Registered User"};
        List<String> expectType = new ArrayList<>(Arrays.asList(Type));
        System.out.println(expectType);
        List<String> actualType = new ArrayList<>();
        List<Boolean> list = new ArrayList<>();

        switch (action) {
            case "User Name" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[2]"));
                for (int i = 0; i < nameList.size(); i++) {
                    boolean startsWith = nameList.get(i).getText().startsWith(values.get(i));
                    list.add(startsWith);
                }
                assertFalse(list.contains(false));
                System.out.println("List shows ASCENDING order\nTestCase Pass");

            }
            case "Email" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[3]"));
                for (int i = 0; i < nameList.size(); i++) {
                    boolean startsWith = nameList.get(i).getText().startsWith(values.get(i));
                    list.add(startsWith);
                }
                assertFalse(list.contains(false));
                System.out.println("List shows ASCENDING order\nTestCase Pass");

            }
            case "Type" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[4]"));
                for (WebElement webElement : nameList) {
                    String startsWith = webElement.getText();
                    actualType.add(startsWith);
                }
                assertEquals(actualType, expectType);
                System.out.println("List shows ASCENDING order\nTestCase Pass");
            }
        }

    }

    @Then("^Validate list should be descending order in (User Name|Email|Type) column in Add Existing Users page \"([^\"]*)\"$")
    public void validate_list_should_be_descending_order_in_column_in_Add_Existing_Users_Page(String action, String testCase, DataTable dataTable) {
        sleep();

        List<List<String>> rows = dataTable.asLists(String.class);
        List<String> values = rows.get(0); // [A, B, C, D]
        System.out.println(testCase);
        String[] Type = {"Registered User", "Registered User", "Prolaborate Admin", "Prolaborate Admin"};
        List<String> expectType = new ArrayList<>(Arrays.asList(Type));
        System.out.println(expectType);
        List<String> actualType = new ArrayList<>();
        List<Boolean> list = new ArrayList<>();

        switch (action) {
            case "User Name" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[2]"));
                for (int i = 0; i < nameList.size(); i++) {
                    boolean startsWith = nameList.get(i).getText().startsWith(values.get(i));
                    list.add(startsWith);
                }
                assertFalse(list.contains(false));
                System.out.println("List shows DESCENDING order\nTestCase Pass");

            }
            case "Email" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[3]"));
                for (int i = 0; i < nameList.size(); i++) {
                    boolean startsWith = nameList.get(i).getText().startsWith(values.get(i));
                    list.add(startsWith);
                }
                assertFalse(list.contains(false));
                System.out.println("List shows DESCENDING order\nTestCase Pass");

            }
            case "Type" -> {
                List<WebElement> nameList = getDriver().findElements(By.xpath("//tr//td[4]"));
                for (WebElement webElement : nameList) {
                    String startsWith = webElement.getText();
                    actualType.add(startsWith);
                }
                assertEquals(actualType, expectType);
                System.out.println("List shows DESCENDING order\nTestCase Pass");
            }
        }
    }

    @And("^Select AD (user|group)$")
    public void addADUser(String action) {
        WaitUtils.waitForAppReady();
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Advanced Search']")).click();
        if (action.equals("user")) {
            getDriver().findElement(By.xpath("//h4[text()='Advanced Search']//following::input[5]")).sendKeys("Autotestuser");
            getDriver().findElement(By.id("FormSubmitAdFilter")).click();
            sleep(2000);
            getDriver().findElement(By.xpath("//td[2]//span[text()='Autotestuser']//preceding::td[1]//input")).click(); // select user
        } else {
            getDriver().findElement(By.xpath("//h4[text()='Advanced Search']//following::input[5]")).sendKeys("AutotestGroup");
            getDriver().findElement(By.id("FormSubmitAdFilter")).click();
            sleep(2000);
            getDriver().findElement(By.xpath("//td[2]//span[text()='AutotestGroup']//preceding::td[1]//input")).click(); // select Group
        }
    }

    @And("^Select AD (user|group) \"([^\"]*)\"$")
    public void addADUser(String action, String needTOSelect) {
        WaitUtils.waitForAppReady();
        sleep();
        getDriver().findElement(By.xpath("//span[text()='Advanced Search']")).click();
        getDriver().findElement(By.xpath("//h4[text()='Advanced Search']//following::input[5]")).sendKeys(needTOSelect);
        getDriver().findElement(By.id("FormSubmitAdFilter")).click();
        sleep(2000);
        getDriver().findElement(By.xpath("//td[2]//span[text()='" + needTOSelect + "']//preceding::td[1]//input")).click(); // select user
    }

    @Then("Adding multiple number of users in portal \\(i = {int})")
    public void adding_multiple_number_of_users_in_portal_i(Integer numberOfUser) {
        sleep();
        for (int i = 1; i <= numberOfUser; i++) {
            getDriver().findElement(By.xpath("//span[text()='Add User']")).click();
            sleep();
            String userMail = ConfigReader.get("user.firstname") + ConfigReader.get("user.lastname");
            waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys(userMail + i + "@mail.com");
            waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys(ConfigReader.get("user.firstname"));
            waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys(ConfigReader.get("user.lastname")+ i);
            waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(ConfigReader.get("user.password"));
            sleep();
            getDriver().findElement(By.xpath("//span[text()='Save']")).click();
            sleep();
        }
    }

    @Then("Validate select all checkbox should be shown {string}")
    public void validate_select_all_checkbox_should_be_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement checkbox = getDriver().findElement(By.xpath("//p-tableheadercheckbox//p-checkbox"));
        System.out.println("select all check box is shown - " + checkbox.isDisplayed());
        String aClass = checkbox.getAttribute("class");
        assert aClass != null;
        System.out.println("select all check box is enabled - " + !aClass.contains("disable"));
        assertTrue(checkbox.isDisplayed() && !aClass.contains("disable"));
        System.out.println("Select All Check box is shown\nTestCase Pass");
    }

    @Then("Validate individual checkbox should be shown for users {string}")
    public void validate_individual_checkbox_should_be_shown_for_users(String testCase) {
        sleep();
        System.out.println(testCase);
        List<WebElement> checkboxes = getDriver().findElements(By.xpath("//tbody//p-checkbox"));
        assertFalse(checkboxes.isEmpty(), "No individual checkboxes found");

        for (WebElement checkbox : checkboxes) {
            assertTrue(checkbox.isDisplayed(), "Checkbox not displayed");

            String disabledAttr = checkbox.getAttribute("data-p-disabled");
            assertNotNull(disabledAttr, "data-p-disabled attribute missing");
            assertEquals(disabledAttr, "false", "Checkbox is disabled");
        }
        System.out.println("All individual user checkboxes are visible and enabled\nTestCase Pass");

    }

    @Then("All user should be selected and unselected by using table header checkbox")
    public void allUserShouldBeSelectedAndUnselectedByUsingTableHeaderCheckbox() {
        sleep();
        getDriver().findElement(By.xpath("//p-tableheadercheckbox//p-checkbox")).click();

        List<WebElement> checkboxes = getDriver().findElements(By.xpath("//tbody//p-checkbox/input"));
        for (WebElement checkbox : checkboxes) {
            assertTrue(checkbox.isSelected(), "Checkbox not Selected");
        }
        System.out.println("All individual user checkboxes are Selected\nTestCase Pass");

        getDriver().findElement(By.xpath("//p-tableheadercheckbox//p-checkbox")).click();

        checkboxes = getDriver().findElements(By.xpath("//tbody//p-checkbox/input"));
        for (WebElement checkbox : checkboxes) {
            assertFalse(checkbox.isSelected(), "Checkbox Selected");
        }
        System.out.println("All individual user checkboxes are Unselected\nTestCase Pass");

    }

    @Then("Validate user should be able to select individual user {string}")
    public void validate_user_should_be_able_to_select_individual_user(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);

        List<WebElement> checkboxes = getDriver().findElements(By.xpath("//tbody//p-checkbox"));

        checkboxes.get(0).click();
        sleep();

        for (int i = 0; i < checkboxes.size(); i++) {

            String checked = checkboxes.get(i).getAttribute("data-p-checked");

            assertNotNull(checked, "data-p-checked attribute missing");

            if (i == 0) {
                assertEquals(checked, "true", "First checkbox should be selected");
            } else {
                assertEquals(checked, "false", "Other checkboxes should NOT be selected");
            }
        }
        System.out.println("Only first checkbox is selected, others are not\nTestCase Pass");

    }

    @Then("Validate user should be able to unselect individual user {string}")
    public void validate_user_should_be_able_to_unselect_individual_user(String testCase) {
        sleep();
        System.out.println(testCase);

        getDriver().findElement(By.xpath("//p-tableheadercheckbox//p-checkbox")).click();

        List<WebElement> checkboxes = getDriver().findElements(By.xpath("//tbody//p-checkbox"));

        checkboxes.get(0).click();

        for (int i = 0; i < checkboxes.size(); i++) {

            String checked = checkboxes.get(i).getAttribute("data-p-checked");

            assertNotNull(checked, "data-p-checked attribute missing");

            if (i == 0) {
                assertEquals(checked, "false", "First checkbox should be Unselected");
            } else {
                assertEquals(checked, "true", "Other checkboxes should NOT be Unselected");
            }
        }
        System.out.println("Only first checkbox is Unselected, others are Selected\nTestCase Pass");

    }

    @Then("Validate selected user count option should be shown {string}")
    public void validate_selected_user_count_option_should_be_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement option = getDriver().findElement(By.xpath("//span[text()='Selected users:']/.."));
        assertTrue(option.isDisplayed(), "Selected User Label not displayed");
        System.out.println("Selected User Label displayed\nTestCase Pass");
    }

    @Then("Validate selected user count should be properly shown {string}")
    public void validate_selected_user_count_should_be_properly_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        WebElement tableHeaderCheckbox = getDriver().findElement(By.xpath("//p-tableheadercheckbox//p-checkbox"));
        By count = By.xpath("//span[text()='Selected users:']/following-sibling::strong");

        assertEquals(getDriver().findElement(count).getText(), "0");

        tableHeaderCheckbox.click(); // select all checkbox

        assertEquals(getDriver().findElement(count).getText(), "2");

        getDriver().findElement(By.xpath("(//tbody//p-checkbox/input)[1]")).click(); // unselect first checkbox

        assertEquals(getDriver().findElement(count).getText(), "1");
    }

    @Then("Add Existing User page should contain User Group Membership dropdown {string}")
    public void addExistingUserPageShouldContainUserGroupMembershipDropdown(String testCase) {
        sleep();
        System.out.println(testCase);
        boolean userGroupMembershipDropdown = getDriver().findElement(By.xpath("//span[text()='User Group Membership']/../following-sibling::app-select/ng-select")).isDisplayed();
        assertTrue(userGroupMembershipDropdown, "Dropdown is not Displayed");
        System.out.println("Dropdown is Displayed\nTestCase Pass");
    }

    @Then("User Group Membership dropdown should list the groups which is associated with repository {string}")
    public void userGroupMembershipDropdownShouldListTheGroupsWhichIsAssociatedWithRepository(String repositoryName) {
        sleep();
        getDriver().findElement(By.xpath("//span[text()='User Group Membership']/../following-sibling::app-select/ng-select//span[@class='ng-arrow-wrapper']")).click(); //dropdown Open

        sleep(4000);
        List<WebElement> groups = getDriver().findElements(By.xpath("//ng-dropdown-panel/div[@aria-label='Options List']//span[text()]"));
        List<String> actualList = new ArrayList<>();
        for (WebElement group : groups) {
            actualList.add(group.getText());
        }
        sort(UserGroupSteps.repoGroupMap.get(repositoryName));
        sort(actualList);
        System.out.println("Expected Groups : " + UserGroupSteps.repoGroupMap.get(repositoryName));
        System.out.println("Actual Groups List : " + actualList);
        assertEquals(actualList, UserGroupSteps.repoGroupMap.get(repositoryName));
        System.out.println("Dropdown list properly\nTestCase Pass");
    }

    @Then("Validate add users button should be shown {string}")
    public void validate_add_users_button_should_be_shown(String string) {
        sleep();
        System.out.println(string);
        boolean displayed = getDriver().findElement(By.xpath("//button//span[text()='Add Users']")).isDisplayed();
        assertTrue(displayed, "Add Users button not Displayed");
        System.out.println("Add User Button is Displayed\nTestCase Pass");
    }

    @Then("^(Users|Add Existing Users|Active Directory Groups) page table should contain added user \"([^\"]*)\"$")
    public void usersPageTableShouldContainAddedUser(String action, String expectedUserName) {
        sleep();
        waitForCommonLoader();
        int columnNumber = 2;
        if (action.equals("Active Directory Groups")) columnNumber = 1;
        System.out.println("Checking in " + action + " page");
        List<String> listedUsers = new ArrayList<>();
        By xpath = By.xpath("//td[" + columnNumber + "]//a//span[text()]");
        List<WebElement> usersList = getDriver().findElements(xpath);
        for (WebElement mail : usersList) {
            listedUsers.add(mail.getText().trim());
        }
        System.out.println("List Of User in Table - " + listedUsers);
        assertTrue(listedUsers.contains(expectedUserName), "User not Listed\n--->TestCase Fail<---");
        System.out.println("User Listed in Table\n--->TestCase Pass<---");
    }

    @Then("Validate user is listed with name {string}, email {string}, type {string} and status {string}")
    public void validate_user_is_listed_properly(String expectedName, String expectedEmail, String expectedType, String expectedStatus) {
        waitForCommonLoader();

        By userRow = By.xpath("//tbody//tr[td[normalize-space()='" + expectedEmail + "']]");

        WebElement row = waitUntilVisible(userRow);

        String actualName = row.findElement(By.xpath("./td["+TableUtil.getColumnIndex("User Name")+"]//a")).getText().trim();
        String actualEmail = row.findElement(By.xpath("./td["+TableUtil.getColumnIndex("Email")+"]")).getText().trim();
        String actualType = row.findElement(By.xpath("./td["+TableUtil.getColumnIndex("Type")+"]")).getText().trim();
        String actualStatus = row.findElement(By.xpath("./td["+TableUtil.getColumnIndex("Status")+"]")).getText().trim();


        assertEquals(actualName, expectedName, "User name mismatch");
        assertEquals(actualEmail, expectedEmail, "Email mismatch");
        assertEquals(actualType, expectedType, "User type mismatch");
        assertEquals(actualStatus, expectedStatus, "User status mismatch");

        System.out.println("User listed correctly: " + expectedEmail);
    }

    @When("User updates only first name to {string}")
    public void user_updates_only_first_name(String newFirstName) {

        By firstName = By.xpath("//input[@aria-label='First Name']");

        waitUntilVisible(firstName).clear();
        getDriver().findElement(firstName).sendKeys(newFirstName);
    }

    @When("User updates only last name to {string}")
    public void user_updates_only_last_name(String newLastName) {

        By lastName = By.xpath("//input[@aria-label='Last Name']");

        waitUntilVisible(lastName).clear();
        getDriver().findElement(lastName).sendKeys(newLastName);

    }

    @Then("Updated name should be visible in users profile {string}")
    public void updated_name_should_be_visible_in_users_profile(String expectedProfileName) {
        sleep();
        String profileName = getDriver().findElement(By.xpath("//td[normalize-space()='Name']/following-sibling::td")).getText().toLowerCase();
        assertEquals(profileName, expectedProfileName.toLowerCase());
        System.out.println("Profile Name Updated Properly\nTestCase Pass");
        sleep();
    }

    @When("User updates only email to {string}")
    public void user_updates_only_email(String newEmail) {

        By email = By.xpath("//input[@aria-label='Email']");

        waitUntilVisible(email).clear();
        getDriver().findElement(email).sendKeys(newEmail);

    }

    @Then("Updated mailId should be visible in users profile {string}")
    public void updated_mailId_should_be_visible_in_users_profile(String expectedEmail) {
        sleep();
        String email = getDriver().findElement(By.xpath("//td[normalize-space()='Email']/following-sibling::td")).getText().toLowerCase();
        assertEquals(email, expectedEmail.toLowerCase());
        System.out.println("Email Id Updated Properly\nTestCase Pass");
        sleep();
    }

    @Then("User should not able to edit the name and email")
    public void user_should_not_able_to_edit_the_name_and_email() {
        sleep();
        By firstNameField = By.xpath("//label[normalize-space()='First Name']/following::input[1]");
        By lastNameField = By.xpath("//label[normalize-space()='Last Name']/following::input[1]");
        By emailField = By.xpath("//label[normalize-space()='Email']/following::input[1]");
        String disabledAttr = waitUntilVisible(firstNameField).getAttribute("disabled");
        assertEquals(disabledAttr, "true", "field is editable but should be disabled");
        disabledAttr = waitUntilVisible(lastNameField).getAttribute("disabled");
        assertEquals(disabledAttr, "true", "field is editable but should be disabled");
        disabledAttr = waitUntilVisible(emailField).getAttribute("disabled");
        assertEquals(disabledAttr, "true", "field is editable but should be disabled");

    }

    @Then("Repository membership column should be shown {string}")
    public void repository_membership_column_should_be_shown(String testCase) {
        sleep();
        System.out.println(testCase);
        String displayed = getDriver().findElement(By.xpath("//tr/th[5]")).getText();
        assertEquals(displayed, "Repository Membership");
        System.out.println("Repository Membership column is shown\nTestCase Pass");

    }

    @Then("Repository Membership column should have Edit option for all users")
    public void repository_membership_column_should_have_edit_option_for_all_users() {

        waitForCommonLoader();
        // All table rows (excluding header)
        List<WebElement> rows = getDriver().findElements(By.xpath("//tbody/tr"));
        assertFalse(rows.isEmpty(), "No user rows found in Users table");

        for (WebElement row : rows) {

            WebElement repoMembershipCell = row.findElement(By.xpath("./td["+TableUtil.getColumnIndex("Repository Membership")+"]"));

            List<WebElement> editButtons = repoMembershipCell.findElements(By.xpath(".//a[normalize-space()='View']"));

            assertFalse(editButtons.isEmpty(), "Edit option not found in Repository Membership column");

            assertTrue(editButtons.get(0).isDisplayed(), "Edit option is not visible in Repository Membership column");

            assertTrue(editButtons.get(0).isEnabled(), "Edit option is not enabled in Repository Membership column");
        }

        System.out.println("Repository Membership column contains Edit option for all users\nTestCase Pass");
    }

    @When("Adding multiple number of users in portal for checking sort option \\(i = {int})")
    public void adding_multiple_number_of_users_in_portal_for_checking_sort_option_i(Integer numberOfUser, DataTable dataTable) {
        sleep();
        List<List<String>> rows = dataTable.asLists(String.class);
        List<String> values = rows.get(0); // [A, B, C, D]
        for (int i = 0; i <= numberOfUser; i++) {

            getDriver().findElement(By.xpath("//span[contains(text(),'Add User')]")).click();
            sleep();

            String userMail = ConfigReader.get("user.firstname") + ConfigReader.get("user.lastname");
            sleep();

            waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys(values.get(i) + userMail + "@mail.com");
            waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys(ConfigReader.get("user.firstname"));
            waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys(ConfigReader.get("user.lastname"));
            waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(ConfigReader.get("user.password"));

            if (i % 2 == 0) {
                getDriver().findElement(By.id("userIsAdmin")).click();
            }

            getDriver().findElement(By.xpath("//span[contains(text(),'Save')]")).click();
            sleep();
            getDriver().findElement(By.xpath("//span[contains(text(),'Add User')]"));
        }
    }

    @Then("The pagination should be by default {string} {string}")
    public void the_pagination_should_be_by_default(String expectedValue, String testCase) {
        sleep();
        System.out.println(testCase);
        String actualValue = getDriver().findElement(By.xpath("//p-select/span")).getText();
        assertEquals(actualValue,expectedValue);
        System.out.println("Pagination default value shown properly\nTestCase Pass");
    }

    @Then("Validate if user select pagination option {int},user list shown based on pagination {string}")
    public void validate_if_user_select_pagination_option_user_list_shown_based_on_pagination(Integer selectedRowsPerPage, String testCase) {
        sleep();
        System.out.println(testCase);

        getDriver().findElement(By.xpath("(//p-select//div)[2]")).click();
        getDriver().findElement(By.xpath("//span[text()=" + selectedRowsPerPage + "]")).click();
        sleep(3000);
        int listedRowInPage = getDriver().findElements(By.xpath("//td[2]")).size();
        System.out.println("Number of user shown in page one - " + listedRowInPage);

        assertEquals(listedRowInPage,selectedRowsPerPage);
        System.out.println("List is shown properly");

    }

    @Then("User enter the valid user credentials {string} {string}")
    public void user_enter_the_valid_user_credentials(String specialCharacter1, String specialCharacter2) {

        waitUntilVisible(By.xpath("//input[@placeholder='Enter Email of an user']")).sendKeys(ConfigReader.get("user.email"));
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the First Name of the user']")).sendKeys(ConfigReader.get("user.firstname")+specialCharacter1);
        waitUntilVisible(By.xpath("//input[@placeholder='Enter the Last Name of the user']")).sendKeys(ConfigReader.get("user.lastname")+specialCharacter2);
        waitUntilVisible(By.xpath("//input[@placeholder='Enter a Password']")).sendKeys(ConfigReader.get("user.password"));
    }

    @Then("List will be shown based on search with special character {string} {string} {string}")
    public void list_will_be_shown_based_on_search_with_special_character(String specialCharacter1, String specialCharacter2, String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        String expectedName = ConfigReader.get("user.firstname") + specialCharacter1 + " " + ConfigReader.get("user.lastname") + specialCharacter2;

        WebElement searchField = getDriver().findElement(By.xpath("//p-table//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys(expectedName);
        sleep();

        waitForCommonLoader();

        List<WebElement> Names = getDriver().findElements(By.xpath("//tr//td[2]"));
        for (WebElement name : Names) {
            assertEquals(name.getText().trim(),expectedName);
            System.out.println("List is shown based on search\nTestCase Pass");
        }
    }

    @Then("Proper message should shown for no match for search {string} {string}")
    public void Proper_message_should_shown_for_no_match_for_search(String expectedMessage, String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        WebElement searchField = getDriver().findElement(By.xpath("//p-table//input[@placeholder='Search']"));
        searchField.clear();
        searchField.sendKeys("error");
        sleep();

        waitForCommonLoader();
        String text = getDriver().findElement(By.xpath("//tbody/tr")).getText();
        assertEquals(text,expectedMessage);
        System.out.println("Message is shown properly\nTestCase Pass");
    }

    @Then("The following Users table headers should be sortable")
    public void theFollowingUsersTableHeadersShouldBeSortable(List<String> expectedHeadersWithSortOption) {
        waitForAppReady();

        List<String> actualHeadersWithSortOption = new ArrayList<>();

        List<WebElement> tableHeaders = getDriver().findElements(
                By.xpath("//th[.//p-sorticon]"));
        for (WebElement header : tableHeaders) {

            String headerText = header.getText().trim();

            if (!headerText.isEmpty()) {

                // Remove unwanted line breaks/spaces
                headerText = headerText.replaceAll("\\s+", " ");

                actualHeadersWithSortOption.add(headerText);

                System.out.println(headerText);
            }
        }

        assertEquals(
                actualHeadersWithSortOption,
                expectedHeadersWithSortOption,
                "Sort Option not shown properly\n---TestCase Fail---");
    }

    @When("Select the active directory domain")
    public void select_the_active_directory_domain() {
        sleep();
        String text = getDriver().findElement(By.xpath("//label[text()='Active Directory Domain']//following::ng-select[1]")).getText();
        sleep();
        if (text.contains("AD")) {
            System.out.println("Domain choosed - AD test");
        } else {
            accessPermissionPage().openUserOrGroupSelectorDropdown();
            getDriver().findElement(By.xpath("//span[text()='AD']")).click();
            System.out.println("Domain choosed - AD");
        }

    }

    @When("User click on {string}")
    public void user_click_on(String elementText) {
        WaitUtils.waitForAppReady();
        WaitUtils.waitForCommonLoader();
        WebElement element = getDriver().findElement(By.xpath("//span[contains(text(),'" + elementText + "')]"));
        element.click();
    }

    @Then("User click on {string} \\(indexValue is {int})")
    public void user_click_on_indexValue_is(String elementText, Integer indexValue) {
        sleep();
        getDriver().findElement(By.xpath("(//span[text()='" + elementText + "'])[" + indexValue + "]")).click();
    }

}



