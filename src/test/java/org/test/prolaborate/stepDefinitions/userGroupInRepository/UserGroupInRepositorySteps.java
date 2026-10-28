package org.test.prolaborate.stepDefinitions.userGroupInRepository;

import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.UserGroupSteps;
import prolaborate.utils.WaitUtils;

import java.util.*;

import static java.util.Collections.sort;
import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;

public class UserGroupInRepositorySteps extends BaseSteps {

    @Then("Access should be denied for unauthorized user")
    public void accessShouldBeDeniedForUnauthorizedUser() {
        sleep(5000);

        String currentUrl = Objects.requireNonNull(getDriver().getCurrentUrl());
        String pageSource = Objects.requireNonNull(getDriver().getPageSource());

        boolean denied =
                currentUrl.contains("/Error/AccessDenied")
                        || pageSource.contains("Request Forbidden")
                        || pageSource.contains("Permission Denied!")
                        || pageSource.contains("not authorized")
                        || pageSource.contains("Review Not Found!")
                        || pageSource.contains("forbidden");

        assertTrue(denied, "Unauthorized access was not blocked. URL: " + getDriver().getCurrentUrl());
    }

    @And("User assigned all features to the user group")
    public void userAssignedAllFeaturesToTheUserGroup() {
        sleep();
        scroll(By.xpath("//fieldset/div[2]"));
        sleep();
        List<WebElement> AllCheckboxes = getDriver().findElements(By.xpath("//fieldset/div[2]//label"));
        int size = AllCheckboxes.size();
        System.out.println(size);
        for (int i = 0; i < size; i++) {
            WebElement checkbox = AllCheckboxes.get(i);
            // Check if the grandparent has class 'd-none'
            String aClass = checkbox.findElement(By.xpath("./../..")).getAttribute("class");
            assert aClass != null;
            if (aClass.equals("d-none")) {
                System.out.println("Checkbox is hidden, skipping index: " + i);
                continue;
            }
            checkbox.click();
        }
    }

    @Then("Edit User Group should be non editable except Default dashboard field")
    public void edit_user_group_should_be_non_editable_except_default_dashboard() {
        waitForAppReady();
        waitUntilVisible(By.xpath("//input[@placeholder='Enter a Name']"));
        // Name field
        WebElement nameField = getDriver().findElement(By.xpath("//input[@placeholder='Enter a Name']"));
        assertFalse(nameField.isEnabled(), "Name field should be disabled");

        // Users section (search / add users input if any)
        List<WebElement> userInputs = getDriver().findElements(By.xpath("//button[@data-edit='true']"));
        for (WebElement input : userInputs) {
            assertFalse(input.isEnabled(), "User field should be disabled");
        }

        // Admin access checkboxes
        List<WebElement> adminCheckboxes = getDriver().findElements(By.xpath("//fieldset//input[@type='checkbox']"));
        for (WebElement checkbox : adminCheckboxes) {
            assertFalse(checkbox.isEnabled(), "Admin permission checkbox should be disabled");
        }

        // Status toggle
        WebElement statusToggle = getDriver().findElement(By.xpath("//input[@id='requireStatus']"));
        assertFalse(statusToggle.isEnabled(), "Status toggle should be disabled");

        // Default Dashboard editable
        String defaultDashboard = getDriver().findElement(By.xpath("//ng-select[@aria-label='Select Default Dashboard']")).getAttribute("class");
        assert defaultDashboard != null;
        assertFalse(defaultDashboard.contains("ng-select-disabled"), "Default Dashboard field should be editable");
    }

    @Then("Add User Group dropdown should list all expected options")
    public void addUserGroupDropdownShouldListAllExpectedOptions() {
        waitForAppReady();
        By xpath = By.xpath("//div[@class='dropdown']//a/span[text()]");
        waitUntilVisible(xpath);
        List<WebElement> dropdownItems = getDriver().findElements(xpath);
        List<String> actualItems = dropdownItems.stream()
                .map(e -> e.getText().trim())
                .toList();
        List<String> expectedItems = Arrays.asList(
                "Add New User Group",
                "Add Existing User Group"
        );

        assertEquals(actualItems, expectedItems, "Add User Group dropdown items are not as expected");

    }

    @Then("In Administrative Access Featured should be selected {string}")
    public void inAdministrativeAccessFeaturedShouldBeSelected(String selected) {
        waitForAppReady();
        waitForCommonLoader();
        scroll(By.xpath("//fieldset/div[2]"));
        sleep();
        List<WebElement> AllCheckboxes = getDriver().findElements(By.xpath("//fieldset/div[2]//input[@type='checkbox']"));
        for (WebElement allCheckbox : AllCheckboxes) {
            boolean checkBox = allCheckbox.isSelected();
            boolean checkBoxIsEnabled = allCheckbox.isEnabled();
            assertFalse(checkBoxIsEnabled, "Feature - " + allCheckbox.getAttribute("aria-label") + " Check Box is Enabled\n ---TestCase Fail---");
            if(checkBox){
                assertEquals(allCheckbox.getAttribute("aria-label"),selected);
                System.out.println("Feature - " + allCheckbox.getAttribute("aria-label") + " is Selected and Disabled");
            }
        }
        System.out.println("---TestCase Pass---");
    }

    @Then("Administrative Access section should be disabled")
    public void verifyAdministrativeAccessSectionIsDisabled() {

        WebElement fieldset = waitUntilVisible(By.xpath("//div[contains(@class,'checkbox-custom-checkbox-style')]//fieldset"));

        assertNotNull(fieldset.getAttribute("disabled"),
                "Administrative Access fieldset should be disabled");
        mouseHover(fieldset);
        String tooltipText = waitUntilVisible(By.tagName("ngb-tooltip-window")).getText();
        assertEquals(
                tooltipText.trim(),
                "User group name, access, and status can only be modified in the portal settings."
        );
    }

    @Then("Verify User Groups empty state page is displayed")
    public void verifyUserGroupsEmptyStatePage() {

        WebElement message = WaitUtils.waitUntilVisible(
                By.xpath("//h3[contains(text(),'User Groups make it easier to manage the experience of users')]")
        );
        assertTrue(message.isDisplayed(),
                "User Groups empty state message should be displayed");
    }

    @Then("Remove Confirmation window should be shown for User Group")
    public void removeConfirmationWindowShouldBeShownForUserGroup() {
        waitForCommonLoader();
        boolean confirmationPopUpWindow = getDriver().findElement(By.xpath("//app-confirmdialog")).isDisplayed();
        assertTrue(confirmationPopUpWindow, "Confirmation Window not displayed\nTestCase Fail");
        System.out.println("Confirmation Window Displayed\nTestCase Pass");

        WebElement header = getDriver().findElement(By.xpath("//app-confirmdialog/div/h4"));
        assertEquals(header.getText(), "Remove User Group");
        System.out.println("Confirmation PopUp window Header shown Properly");

        WebElement body = getDriver().findElement(By.xpath("//app-confirmdialog/div/p"));
        assertEquals(body.getText(), "Are you sure want to remove this user group?");
        System.out.println("Confirmation PopUp window Body content shown Properly");
    }

    @Then("Remove option should be disabled")
    public void removeOptionShouldBeDisabled() {
        String removeOption = waitUntilVisible(By.xpath("//span[normalize-space(text())='Remove']/parent::a")).getAttribute("class");
        assertTrue(removeOption.contains("disabled"), "Remove option is Enabled\n--->TestCase Fail<---");
        System.out.println("Remove option is Disabled\n--->TestCase Pass<---");
    }

    @Then("Tooltip should appears when hover the Remove option")
    public void tooltipShouldAppearsWhenHoverTheRemoveOption() {
        WebElement removeOption = waitUntilVisible(By.xpath("//span[normalize-space(text())='Remove']/parent::a"));
        mouseHover(removeOption);
        String Tooltip = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println("Tooltip message for Disabled Remove Button" + Tooltip);
        assertEquals(Tooltip, "Access granted via user group. Remove the user from the group to revoke access", "ToolTip message is not shown\n ---TestCase Fail---");
    }

    @Then("Tooltip should be appears when hover the check box of the {string} User")
    public void tooltipShouldBeAppearsWhenHoverTheCheckBoxOfTheUser(String userName) {
        WebElement checkBox = waitUntilVisible(By.xpath("//span[text()='"+userName+"']/ancestor::td/preceding-sibling::td//p-tablecheckbox"));
        mouseHover(checkBox);
        String Tooltip = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println("Tooltip message for Disabled Remove Button" + Tooltip);
        assertEquals(Tooltip, "Access granted via user group. Remove the user from the group to revoke access", "ToolTip message is not shown\n ---TestCase Fail---");
    }

    @Then("User should navigate to Add Existing User Group Page")
    public void userShouldNavigateToAddExistingUserGroupPage() {
        waitForAppReady();
        waitForCommonLoader();
        String pageTitle = getTitle();
        String pageHeader = getDriver().findElement(By.tagName("h3")).getText().trim();
        boolean page = pageTitle.equals("Add Existing User Group | Prolaborate");
        assertTrue(page && pageHeader.equals("Add Existing User Group"), "User not Navigate to Appropriate Page\n--->TestCase Fail<---");
        System.out.println("User Navigate to Appropriate Page \n--->TestCase Pass<---");
    }

    @Then("Add button should be disabled in Add Existing User Group Page")
    public void addButtonShouldBeDisabledInAddExistingUserGroupPage() {
        waitForCommonLoader();
        By xpath = By.xpath("//span[normalize-space(text())='Add']/parent::button");

        String beforeSelectWidget = getDriver().findElement(xpath).getAttribute("class");//add widget button
        assert beforeSelectWidget != null;
        assertTrue(beforeSelectWidget.contains("disabled"),"-->TestCase Fail<--\nAdd button is Enabled");
        System.out.println("Add Button is Disabled \n--->TestCase Pass<---");
    }

    @Then("Add button should be in enabled in Add Existing User Group Page")
    public void addButtonShouldBeInEnabledInAddExistingUserGroupPage() {
        waitForCommonLoader();
        By xpath = By.xpath("//span[normalize-space(text())='Add']/parent::button");

        String beforeSelectWidget = getDriver().findElement(xpath).getAttribute("class");//add widget button
        assert beforeSelectWidget != null;
        assertFalse(beforeSelectWidget.contains("disabled"),"-->TestCase Fail<--\nAdd button is Disabled");
        System.out.println("Add Button is Enabled \n--->TestCase Pass<---");
    }

    @Then("Verify Add Existing User Groups empty state page is displayed")
    public void verifyAddExistingUserGroupsEmptyStatePage() {

        WebElement message = WaitUtils.waitUntilVisible(
                By.xpath("//h3[contains(text(),'All the user groups are already available in this repository!')]")
        );
        assertTrue(message.isDisplayed(),
                "Add Existing User Groups empty state message should be displayed");
    }

    @Then("Unassociated User Groups should listed for repository {string}")
    public void unassociatedUserGroupsShouldListedForRepository(String repo) {
        waitForCommonLoader();
        Set<String> allGroups = UserGroupSteps.groupRepoMap.keySet();
        List<String> groupsWithAccess = UserGroupSteps.repoGroupMap.getOrDefault(repo, new ArrayList<>());

        List<String> groupsWithoutAccess = new ArrayList<>();

        for (String group : allGroups) {
            if (!groupsWithAccess.contains(group)) {
                groupsWithoutAccess.add(group);
            }
        }
        System.out.println(repo + " doesn't have group access - " + groupsWithoutAccess);

        List<WebElement> userGroupNameList = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));

        List<String> foundUserGroups = new ArrayList<>();
        for (WebElement userGroupName : userGroupNameList) {
            foundUserGroups.add(userGroupName.getText().trim());
        }
        System.out.println(foundUserGroups);
        sort(groupsWithoutAccess);
        sort(foundUserGroups);

        assertEquals(groupsWithoutAccess, foundUserGroups, "User group is Unavailable\n--->TestCase Fail<---");
        System.out.println("User Group is Available in Table\n--->TestCase Pass<---");
    }

    @Then("All check box in administrative access should be checked")
    public void allCheckBoxInAdministrativeAccessShouldBeChecked() {
        waitForAppReady();
        waitForCommonLoader();
        scroll(By.xpath("//fieldset/div[@class='row']"));
        sleep();
        List<WebElement> AllCheckboxes = getDriver().findElements(By.xpath("//fieldset//div[@class='row']//app-checkbox"));
        for (WebElement checkbox : AllCheckboxes) {

            if (checkbox.getAttribute("class").contains("d-none")) {
                System.out.println("Checkbox is hidden, skipped");
                continue;
            }
            WebElement input = checkbox.findElement(By.xpath(".//input[@type='checkbox']"));
            assertTrue(input.isSelected(), "Administrative access checkbox is not selected.");
        }
        System.out.println("---TestCase Pass---");
    }
}
