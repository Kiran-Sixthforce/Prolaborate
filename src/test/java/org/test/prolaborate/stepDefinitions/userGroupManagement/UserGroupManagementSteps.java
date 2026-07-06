package org.test.prolaborate.stepDefinitions.userGroupManagement;

import io.cucumber.java.en.Then;
import org.jspecify.annotations.NonNull;
import org.openqa.selenium.*;
import org.openqa.selenium.support.Color;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.test.prolaborate.base.BaseSteps;
import org.test.prolaborate.stepDefinitions.common.*;
import org.testng.asserts.SoftAssert;
import prolaborate.utils.ConfigReader;
import prolaborate.utils.TableUtil;
import prolaborate.utils.WaitUtils;

import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.TimeUnit;

import static java.util.Collections.sort;
import static org.openqa.selenium.support.ui.ExpectedConditions.numberOfWindowsToBe;
import static org.testng.Assert.*;
import static prolaborate.base.BaseClass.getTitle;
import static prolaborate.core.driver.DriverManager.getDriver;
import static prolaborate.utils.ActionUtils.mouseHover;
import static prolaborate.utils.ActionUtils.scroll;
import static prolaborate.utils.WaitUtils.*;

public class UserGroupManagementSteps extends BaseSteps {

    SoftAssert softAssert = new SoftAssert();
    public String groupCreatedDateTime;


    private static @NonNull List<String> repositorySettingsMenu() {
        List<String> expectedRepositoryAccesses = new ArrayList<>();
        expectedRepositoryAccesses.add("Access Permissions");
        expectedRepositoryAccesses.add("Dashboards");
        expectedRepositoryAccesses.add("Integrated Application Projects");
        expectedRepositoryAccesses.add("Lifecycle Configurations");
        expectedRepositoryAccesses.add("Matrices");
        expectedRepositoryAccesses.add("Modeling Languages");
        expectedRepositoryAccesses.add("Repository Settings");
        expectedRepositoryAccesses.add("Resources Manager");
        expectedRepositoryAccesses.add("Reviews");
        expectedRepositoryAccesses.add("Sections");
        expectedRepositoryAccesses.add("Users");
        expectedRepositoryAccesses.add("User Groups");
        return expectedRepositoryAccesses;
    }

    @Then("Validate portal settings tab should be contain user group management option {string}")
    public void validatePortalSettingsTabShouldBeContainUserGroupManagementOption(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> PortalOptions = burgerMenuPage().getPortalSettingsOptionTexts();
        assertTrue(PortalOptions.contains("User Group Management"), "Option is not contained in Portal Settings\n--->TestCase Fail<---");
        System.out.println("Option is contained in Portal Settings for Admin user\n--->TestCase Pass<---");
    }

    @Then("Validate portal settings tab should not contain user group management option {string}")
    public void validatePortalSettingsTabShouldNotContainUserGroupManagementOption(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> PortalOptions = burgerMenuPage().getPortalSettingsOptionTexts();
        assertFalse(PortalOptions.contains("User Group Management"), "Option is displayed in Portal Settings\n--->TestCase Fail<---");
        System.out.println("Option is not contained in Portal Settings for NonAdmin user\n--->TestCase Pass<---");
    }

    @Then("Validate user group management page should contains breadcrumbs properly {string}")
    public void validateUserGroupManagementPageShouldContainsBreadcrumbsProperly(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String breadcrumbsText = getDriver().findElement(By.xpath("//app-breadcrumbs")).getText().trim();
        assertEquals(breadcrumbsText,("Portal Settings / User Group Management"), "Breadcrumbs not shown properly\n--->TestCase Fail<---");
        System.out.println("Breadcrumbs shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate create user group page should contains breadcrumbs properly {string}")
    public void validateCreateUserGroupPageShouldContainsBreadcrumbsProperly(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String breadcrumbsText = getDriver().findElement(By.xpath("//app-breadcrumbs")).getText().trim();
        assertEquals(breadcrumbsText,("Portal Settings / User Group Management / Create User Group"), "Breadcrumbs not shown properly\n--->TestCase Fail<---");
        System.out.println("Breadcrumbs shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate portal settings overview page should be appeared {string}")
    public void validatePortalSettingsOverviewPageShouldBeAppeared(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        sleep();
        String pageTitle = getTitle();
        String pageHeader = getDriver().findElement(By.tagName("h3")).getText().trim();
        boolean page = pageTitle.equals("Portal Settings | Prolaborate");
        assertTrue(page && pageHeader.equals("Portal Settings"), "Link is not properly redirecting\n--->TestCase Fail<---");
        System.out.println("Link is properly redirecting \n--->TestCase Pass<---");
    }

    @Then("Validate user should able to search and get User Group Management in menu {string}")
    public void validateUserShouldAbleToSearchAndGetUserGroupManagementInMenu(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        burgerMenuPage().searchInHeaderMenu("User Group Management");
        boolean title = burgerMenuPage().isUserGroupManagementSearchResultVisible();
        assertTrue(title, "User not able to search and get\n--->TestCase Fail<---");

        System.out.println("User able to search and get User Group Management\n--->TestCase Pass<---");
    }

    @Then("Validate user group management page should contain Create User Group button {string}")
    public void validateUserGroupManagementPageShouldContainCreateUserGroupButton(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement createUserGroupButton = getDriver().findElement(By.xpath("//button//span[text()='Create User Group']"));
        assertTrue(createUserGroupButton.isDisplayed(), "Create User Group button is not available\n--->TestCase Fail<---");
        System.out.println("Create User Group button is available \n--->TestCase Pass<---");
    }

    @Then("Validate user should navigate to create user group page {string}")
    public void validateUserShouldNavigateToCreateUserGroupPage(String testCase) {
        System.out.println(testCase);
        waitForCommonLoader();
        String pageTitle = getTitle();
        String pageHeader = getDriver().findElement(By.tagName("h3")).getText().trim();
        boolean page = pageTitle.equals("Create User Group | Prolaborate");
        assertTrue(page && pageHeader.equals("Create User Group"), "Create User Group page is not shown\n--->TestCase Fail<---");
        System.out.println("Create User Group page is shown \n--->TestCase Pass<---");
    }

    @Then("Validate create user group page should contain learn more link {string}")
    public void validateCreateUserGroupPageShouldContainLearnMoreLink(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        boolean learnMoreLink = getDriver().findElement(By.xpath("//a[contains(.,'Learn More')]")).isDisplayed();
        assertTrue(learnMoreLink, "Learn more link is not available\n--->TestCase Fail<---");
        System.out.println("Learn more link is available \n--->TestCase Pass<---");
    }

    @Then("Validate user should navigate to appropriate page {string}")
    public void validateUserShouldNavigateToAppropriatePage(String testCase) {
        System.out.println(testCase);
        waitForCommonLoader();
        WebDriverWait wait = new WebDriverWait(getDriver(), Duration.ofSeconds(20));
        assertTrue(wait.until(numberOfWindowsToBe(2)), "New Tab is not opened");
        ArrayList<String> tabs = new ArrayList<>(getDriver().getWindowHandles());
        getDriver().switchTo().window(tabs.get(1));
        String pageTitle = getTitle();
        String pageHeader = userGroupManagementPage().getLearnMorePageHeaderText();
        boolean page = pageTitle.equals("Manage Users and User Groups in Prolaborate");
        System.out.println("page header : " + pageHeader);
        assertTrue(page && pageHeader.equals("Manage Users and Users Group"), "Learn more ink is not properly redirected\n--->TestCase Fail<---");
        System.out.println("Learn more ink is properly redirected \n--->TestCase Pass<---");
    }

    @Then("^User Group should be listed in (User Group|User Group Management|Add Existing User Group) table \"([^\"]*)\"$")
    public void userGroupShouldBeListedInTable(String action, String expectUserGroupName) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println("Checking in " + action + " table");

        List<WebElement> userGroupNameList = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));

        List<String> foundUserGroups = new ArrayList<>();
        for (WebElement userGroupName : userGroupNameList) {
            foundUserGroups.add(userGroupName.getText().trim());
        }
        System.out.println(foundUserGroups);

        assertTrue(foundUserGroups.contains(expectUserGroupName), "User group is Unavailable\n--->TestCase Fail<---");
        System.out.println("User Group is Available in Table\n--->TestCase Pass<---");
    }

    @Then("User Group name input field should displayed error message {string}")
    public void userGroupNameInputFieldShouldDisplayedErrorMessage(String expectedError) {
        waitForCommonLoader();
        String fieldValidationMessage = userGroupManagementPage().getNameFieldValidationMessage();
        System.out.println("Validation message : " + fieldValidationMessage);
        assertEquals(fieldValidationMessage, expectedError, "Input field validation message is not shown\n--->TestCase Fail<---");
        System.out.println("Input field validation message is shown properly \n--->TestCase Pass<---");
    }

    @Then("Validate added users should be selected {string} {string}")
    public void validateAddedUsersShouldBeSelected(@NonNull String usersName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String[] expected = usersName.split(",");
        for (String nameOfGroup : expected) {
            boolean userCheckBox = Objects.requireNonNull(getDriver().findElement(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[text()=' " + nameOfGroup + " ']/following-sibling::span/button")).getAttribute("class")).contains("success");
            assertTrue(userCheckBox, "selected users not added\n--->TestCase Fail<---");
            System.out.println("users can able to add users in user group \n--->TestCase Pass<---");
        }
    }

    @Then("Validate users listed in Edit User Group page should be {string} {string}")
    public void validateUsersListedInEditUserGroupPageShouldBe(@NonNull String usersName, String testCase) {
        waitForAppReady();
        waitForCommonLoader();

        System.out.println(testCase);

        List<String> expected = new ArrayList<>();
        for (String user : usersName.split(",")) {
            expected.add(user.trim());
        }

        List<WebElement> selectedUsers = getDriver().findElements(By.xpath(
                "//div[contains(@class,'user-groups-user-list')]//ul//li[.//button[contains(@class,'success')]]//span[text()]"
        ));

        List<String> actual = new ArrayList<>();
        for (WebElement user : selectedUsers) {
            actual.add(user.getText().trim());
        }

        sort(expected);
        sort(actual);
        assertEquals(actual, expected, "Users listed in Edit User Group page are not as expected\n--->TestCase Fail<---");
        System.out.println("Users listed in Edit User Group page shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate user should have all repository menu access {string}")
    public void validateUserShouldHaveAllRepositoryMenuAccess(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> actualRepositoryAccesses = new ArrayList<>();
        List<String> expectedRepositoryAccesses = repositorySettingsMenu();
        List<WebElement> repositoryAccesses = getDriver().findElements(By.xpath("//h4[text()='Repository Configuration']/..//following-sibling::div//a/div[1]"));
        assertEquals(repositoryAccesses.size(), repositorySettingsMenu().size(), "Repository Accesses is not shown");
        for (WebElement repositoryAccess : repositoryAccesses) {
            System.out.println(repositoryAccess.getText());
            actualRepositoryAccesses.add(repositoryAccess.getText());
        }
        assertEquals(actualRepositoryAccesses, expectedRepositoryAccesses, "Repository Accesses is not shown\n--TestCase Fail--");
        System.out.println("Repository Accesses is shown\n--TestCase Pass--");
    }

    @Then("Validate user should not have all repository menu access {string}")
    public void validateUserShouldNotHaveAllRepositoryMenuAccess(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> actualRepositoryAccesses = new ArrayList<>();
        List<String> expectedRepositoryAccesses = new ArrayList<>();
        expectedRepositoryAccesses.add("Matrices");
        expectedRepositoryAccesses.add("Resources Manager");
        expectedRepositoryAccesses.add("Reviews");
        List<WebElement> repositoryAccesses = getDriver().findElements(By.xpath("//h4[text()='Repository Configuration']/..//following-sibling::div//a/div[1]"));
        for (WebElement repositoryAccess : repositoryAccesses) {
            actualRepositoryAccesses.add(repositoryAccess.getText());
        }
        System.out.println("Shown Repository Accesses - " + actualRepositoryAccesses);
        assertEquals(repositoryAccesses.size(), 3, "Repository Accesses is not shown properly\n--TestCase Fail--");
        assertEquals(actualRepositoryAccesses, expectedRepositoryAccesses, "Repository Accesses is not shown properly\n--TestCase Fail--");
        System.out.println("Repository Accesses is shown properly\n--TestCase Pass--");
    }

    @Then("Validate the Select All option is displayed {string}")
    public void validateTheSelectAllOptionIsDisplayed(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> SelectAll = getDriver().findElements(By.xpath("//div[contains(@class,'user-groups-data')]//button"));
        assertEquals(SelectAll.size(), 1);
        assertEquals(SelectAll.get(0).getText(), "Select All");
        assertTrue(SelectAll.get(0).isDisplayed());
        System.out.println("Select All options Available\n--->TestCase Pass<---");
    }

    @Then("Validate all the users check box should be selected {string}")
    public void validateAllTheUsersCheckBoxShouldBeSelected(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> usersCheckBox = getDriver().findElements(By.xpath("//ul//li//span//button"));
        for (WebElement checkBox : usersCheckBox) {
            String userCheckBox = checkBox.getAttribute("class");
            boolean checkBoxStatus = userCheckBox != null && userCheckBox.contains("success");
            assertTrue(checkBoxStatus, "All users not selected\n--->TestCase Fail<---");
        }
        System.out.println("All users selected\n--->TestCase Pass<---");
    }

    @Then("Validate all the user check box tooltip should be shown {string} {string}")
    public void validateAllTheUserCheckBoxTooltipShouldBeShown(String toolTipMessage, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> usersCheckBox = getDriver().findElements(By.xpath("//ul//li//span//button"));
        for (WebElement userCheckBox : usersCheckBox) {
            sleep();
            mouseHover(userCheckBox);
            sleep();
            String toolTipText = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText().trim();
            assertEquals(toolTipText, toolTipMessage, "Tool Tip message not shown properly\n--->TestCase Fail<---");
        }
        System.out.println("Tool Tip message shown properly\n--->TestCase Pass<---");

    }

    @Then("Validate all the users check box should be Unselected {string}")
    public void validateAllTheUsersCheckBoxShouldBeUnselected(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> usersCheckBox = getDriver().findElements(By.xpath("//ul//li//span//button"));
        boolean isAnySelected = false;
        for (WebElement checkBox : usersCheckBox) {
            String classValue = checkBox.getAttribute("class");
            if (classValue != null && classValue.contains("success")) {
                System.out.println("Check Box Selected");
                isAnySelected = true;
            }
            assertFalse(isAnySelected, "Some User is Selected\n--->TestCase Fail<---");
        }
        System.out.println("All users Unselected\n--->TestCase Pass<---");
    }

    @Then("Validate save and cancel button should be contain create user group page {string}")
    public void validateSaveAndCancelButtonShouldBeContainCreateUserGroupPage(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        assertTrue(userGroupManagementPage().isSaveButtonDisplayed() && userGroupManagementPage().isCancelButtonDisplayed(), "Save & Cancel buttons Unavailable\n--->TestCase Fail<---");
        System.out.println("Save & Cancel buttons Available\n--->TestCase Pass<---");
    }

    @Then("Validate Discard window should be appeared")
    public void validateDiscardWindowShouldBeAppeared() {
        WebElement discardWindow = getDriver().findElement(By.xpath("//ngb-modal-window//h4[text()='Unsaved Changes']"));
        assertTrue(discardWindow.isDisplayed(), "Discard window not displayed\n--TestCase Fail--");
        System.out.println("Discard window not displayed\n--TestCase Pass--");
    }

    @Then("Validate user should redirect to User Group Management page {string}")
    public void validateUserShouldRedirectToUserGroupManagementPage(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        boolean pageTitle = getTitle().equals("User Group Management | Prolaborate");
        boolean pageHeaderText = getDriver().findElement(By.tagName("h3")).getText().equals("User Group Management");
        assertTrue(pageTitle & pageHeaderText, "User NOT Redirect to User Group Management page  \n--->TestCase Fail<---");
        System.out.println("User Redirect to User Group Management page\n--->TestCase Pass<---");
    }

    @Then("validate all repositories should be shown in under repository access section {string}")
    public void validateAllRepositoriesShouldBeShownInUnderRepositoryAccessSection(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> repositoryNames = new ArrayList<>();
        List<WebElement> repositories = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body-items')]//div[contains(@class,'item-label')]"));
        for (WebElement repositoryName : repositories) {
            repositoryNames.add(repositoryName.getText());
        }
        boolean repositoriesInRepositoryAccessSection = repositoryNames.containsAll(RepositorySteps.repositoryName) && RepositorySteps.repositoryName.containsAll(repositoryNames);
        assertTrue(repositoriesInRepositoryAccessSection, "Repositories not available\n---TestCase Fail---");
        System.out.println("Repositories available\n---TestCase Pass---");
    }

    @Then("Validate checkbox should be available for each repository {string}")
    public void validateCheckboxShouldBeAvailableForEachRepository(String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        List<WebElement> repositories = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body-items')]//div[contains(@class,'item-label')]"));
        List<WebElement> repositoryCheckboxes = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body-items')]//div[contains(@class,'item-label')]//label/../preceding-sibling::input[@type='checkbox']"));
        assertEquals(repositories.size(), repositoryCheckboxes.size(), "Repositories checkbox not available \n TestCase Fail");
        System.out.println("Repositories checkbox available\n---TestCase Pass---");
    }

    @Then("Validate Default Dashboard should be Disabled when no repository is selected {string}")
    public void validateDefaultDashboardShouldBeDisabledWhenNoRepositoryIsSelected(String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        List<WebElement> DefaultDashboardDropdowns = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//ng-select"));
        for (WebElement dropdown : DefaultDashboardDropdowns) {
            boolean disabled = Objects.requireNonNull(dropdown.getAttribute("class")).contains("disabled");
            assertTrue(disabled, "Dropdown Is Enabled \n TestCase Fail");
        }
        System.out.println("Dropdown is Disabled\n---TestCase Pass---");

    }

    @Then("Validate repository is selected, the respective default dashboard dropdown should be enabled {string} {string}")
    public void validateRepositoryIsSelectedTheRespectiveDefaultDashboardDropdownShouldBeEnabled(@NonNull String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            boolean selected = repositoryName.findElement(By.xpath("./../preceding-sibling::input")).isSelected();
            if (selected && Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean enabled = !repositoryName.findElement(By.xpath("./../../../../following-sibling::div//ng-select")).getAttribute("class").contains("disabled");
                assertTrue(enabled);
                System.out.println(repositoryName.getText() + " is selected and respective dropdown is Enabled");
            } else {
                boolean disabled = repositoryName.findElement(By.xpath("./../../../../following-sibling::div//ng-select")).getAttribute("class").contains("disabled");
                assertTrue(disabled);
                System.out.println(repositoryName.getText() + " is not selected and respective dropdown is Disabled");
            }
        }
    }

    @Then("Validate dropdown should listed respective dashboard of selected repository {string} {string}")
    public void validateDropdownShouldListedRespectiveDashboardOfSelectedRepository(String repositoryName, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        WebElement repository = getDriver().findElement(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label[text()='" + repositoryName + "']"));
        repository.findElement(By.xpath("./../../../../following-sibling::div//ng-select")).click();
        List<String> dashboards = new ArrayList<>();
        List<WebElement> dropdownOptions = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement dropdownOption : dropdownOptions) {
            dashboards.add(dropdownOption.getText());
        }
        sort(dashboards);
        sort(DashboardSteps.repositoryDashboards.get(repositoryName));
        boolean equals = dashboards.equals(DashboardSteps.repositoryDashboards.get(repositoryName));
        assertTrue(equals, "Respective Repository Dashboards not listed\nTestCase Fail");
        System.out.println("Respective Repository Dashboards listed\n---TestCase Pass---");

    }

    @Then("Validate Associated repositories should be listed in repository page {string} {string}")
    public void validateAssociatedRepositoriesShouldBeListedInRepositoryPage(String repositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expected = repositories.split(",");
        List<String> expectedList = new ArrayList<>(Arrays.asList(expected));
        List<WebElement> listedRepositories = getDriver().findElements(By.xpath("//ng-dropdown-panel//span"));
        for (WebElement listedRepository : listedRepositories) {
            boolean contains = expectedList.contains(listedRepository.getText());
            assertTrue(contains, "Unassociated Repository is Listed\n TestCase Fail");
        }
        System.out.println("Associated Repository is Listed\n---TestCase Pass---");
    }

    @Then("Validate user should have selected repository menu access {string} {string}")
    public void validateUserShouldHaveSelectedRepositoryMenuAccess(String accesses, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String[] split = accesses.split(",");
        List<String> expectedAccesses = new ArrayList<>(Arrays.asList("Reviews", "Matrices", "Resources Manager"));
        for (String item : split) {
            expectedAccesses.add(item.trim());
        }
        System.out.println("Expected Accesses: " + expectedAccesses);

        List<String> actualAccesses = new ArrayList<>();

        List<WebElement> repositoryAccesses = getDriver().findElements(By.xpath("//h4[text()='Repository Configuration']/..//following-sibling::div//a/div[1]"));
        for (WebElement repositoryAccess : repositoryAccesses) {
            actualAccesses.add(repositoryAccess.getText());
        }
        System.out.println("Actual Accesses: " + actualAccesses);

        sort(expectedAccesses);
        sort(actualAccesses);

        assertEquals(actualAccesses, expectedAccesses, "Repository Accesses is not shown\n--TestCase Fail--");
        System.out.println("Repository Accesses is shown\n--TestCase Pass--");
    }

    @Then("Validate dashboard dropdown field should be contain remove option and its should be removed when clicking {string} {string} {string}")
    public void validateDashboardDropdownFieldShouldBeContainRemoveOptionAndItsShouldBeRemovedWhenClicking(String dashboardName, String repositoryName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement repository = getDriver().findElement(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label[text()='" + repositoryName + "']"));
        WebElement dashboardField = repository.findElement(By.xpath("./../../../../following-sibling::div//ng-select"));
        WebElement removeOption = dashboardField.findElement(By.xpath("./div/span"));
        assertTrue(removeOption.isDisplayed(), "Remove Option is not available \n--TestCase Fail-- ");
        removeOption.click();
        List<WebElement> selectedDashboard = dashboardField.findElements(By.xpath("./div/div/div//span"));
        assertEquals(selectedDashboard.size(), 0, "Selected Dashboard is not Removed \n--TestCase Fail-- ");
        System.out.println("Selected Dashboard is Removed\n--TestCase Pass--");
    }

    @Then("Validate {string} user group status column should be shown {string} {string}")
    public void validateUserGroupStatusColumnShouldBeShown(String GroupName, String expectedStatus, String testCase) {

        waitForAppReady();
        waitForCommonLoader();

        int statusColumnIndex = TableUtil.getColumnIndex("Status");
        int userNameColumnIndex = TableUtil.getColumnIndex("Group Name");

        String statusOfUser = getDriver().findElement(By.xpath("//span[text()='" + GroupName + "']//following::td[" + (statusColumnIndex - userNameColumnIndex) + "]")).getText();

        assertEquals(statusOfUser,expectedStatus, "Status is not shown properly\n--->TestCase Fail<---");

    }

    @Then("Status toggle should Available {string}")
    public void StatusToggleShouldAvailable(String TestCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(TestCase);
        WebElement requireStatus = getDriver().findElement(By.id("requireStatus"));
        assertTrue(requireStatus.isDisplayed(), "Status Toggle Not shown \n--TestCase Fail-- ");
        System.out.println("Status Toggle shown\n--TestCase Pass--");
    }

    @Then("Validate user group status toggle label should be {string} {string}")
    public void validateUserGroupStatusToggleLabelShouldBe(String labelText, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String statusLabelText = getDriver().findElement(By.xpath("//input[@id='requireStatus']//following::span[1]")).getText();
        assertEquals(statusLabelText, labelText, "User group status toggle label text not shown properly in Create User Group page \n--->TestCase Fail<---");
        System.out.println("User group status toggle label text shown properly in Create User Group page\n--->TestCase Pass<---");
    }

    @Then("Validate status toggle button in create user group page color should be shown based on Active and Inactive {string}")
    public void validateStatusToggleButtonInCreateUserGroupPageColorShouldBeShownBasedOnActiveAndInactive(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement statusToggle = getDriver().findElement(By.id("requireStatus"));
        CommonUiSteps obj = new CommonUiSteps();
        obj.updateToggle("enable", "Group Status");
        sleep(3000);
        String toggleColor = Color.fromString(statusToggle.getCssValue("background-color")).asHex();
        System.out.println(toggleColor);
        assertEquals(toggleColor, "#25a825", "Toggle button color shown Wrong in active state\n---TestCase Fail---");
        obj.updateToggle("disable", "Group Status");
        sleep(3000);
        toggleColor = Color.fromString(statusToggle.getCssValue("background-color")).asHex();
        System.out.println(toggleColor);
        assertEquals(toggleColor, "#ffffff", "Toggle button color shown Wrong in Inactive state\n---TestCase Fail---");
        System.out.println("Toggle button color shown correctly in Active and Inactive state\n---TestCase Pass---");
    }

    @Then("Validate all check box in administrative access should be checked and disabled {string}")
    public void validateAllCheckBoxInAdministrativeAccessShouldBeCheckedAndDisabled(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        scroll(getDriver().findElement(By.xpath("//fieldset/div[2]")));
        sleep();
        List<WebElement> AllCheckboxes = getDriver().findElements(By.xpath("//fieldset/div[2]//input[@type='checkbox']"));
        int size = AllCheckboxes.size();
        System.out.println(size);
        for (int i = 0; i < size; i++) {
            boolean checkBox = AllCheckboxes.get(i).isSelected();
            boolean checkBoxIsEnabled = AllCheckboxes.get(i).isEnabled();
            assertTrue(checkBox, "Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " is not selected\n ---TestCase Fail---");
            assertFalse(checkBoxIsEnabled, "Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " Check Box is Enabled\n ---TestCase Fail---");
            System.out.println("Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " is Selected and Disabled");
        }
        System.out.println("---TestCase Pass---");

    }

    @Then("Validate tooltip message should be shown in all check box when admin access checked {string}")
    public void validateTooltipMessageShouldBeShownInAllCheckBoxWhenAdminAccessChecked(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> allCheckboxes = getDriver().findElements(By.xpath("//fieldset/div[2]//label"));

        for (int i = 0; i < allCheckboxes.size(); i++) {
            WebElement checkbox = allCheckboxes.get(i);
            // Check if the grandparent has class 'd-none'
            String aClass = checkbox.findElement(By.xpath("./../..")).getAttribute("class");
            assert aClass != null;
            if (aClass.equals("d-none")) {
                System.out.println("Checkbox is hidden, skipping index: " + i);
                continue;
            }
            mouseHover(checkbox);
            sleep(500);

            String tooltip = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
            System.out.println("CheckBoxTooltip: " + tooltip);

            assertEquals(tooltip, "You cannot change these settings of Admin Groups",
                    "ToolTip message is not shown\n ---TestCase Fail---");

            System.out.println("Tooltip message is shown properly\n ---TestCase Pass---");
        }

    }

    @Then("All check box in administrative access should be Unchecked")
    public void allCheckBoxInAdministrativeAccessShouldBeUnchecked() {
        waitForCommonLoader();
        List<WebElement> AllCheckboxes = getDriver().findElements(By.xpath("//div[@class='ps-4 ng-star-inserted']//input"));
        int size = AllCheckboxes.size();
        System.out.println(size);
        for (int i = 0; i < size - 1; i++) {
            if (i == 6) {
                i++;
            }
            boolean checkBox = AllCheckboxes.get(i).isSelected();
            boolean checkBoxIsEnabled = AllCheckboxes.get(i).isEnabled();
            assertFalse(checkBox, "Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " is selected\n ---TestCase Fail---");
            assertTrue(checkBoxIsEnabled, "Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " Check Box is Disabled\n ---TestCase Fail---");
            System.out.println("Feature - " + AllCheckboxes.get(i).getAttribute("aria-label") + " is Not selected\n ---TestCase Pass---");
        }
    }

    @Then("Validate user should have all repository menu access except {string} {string}")
    public void validateUserShouldHaveAllRepositoryMenuAccessExcept(String removedAccess, String testCase) {
        waitForCommonLoader();
        System.out.println("Removed Access is " + removedAccess);
        System.out.println(testCase);
        List<String> actualRepositoryAccesses = new ArrayList<>();
        List<String> expectedRepositoryAccesses = repositorySettingsMenu();
        List<String> expected = expectedRepositoryAccesses.stream().filter(value -> !value.equals(removedAccess)).toList();
        System.out.println(expected);
        getDriver().findElement(By.id("dropdownManual")).click();
        List<WebElement> repositoryAccesses = getDriver().findElements(By.xpath("//h4[text()='Repository Configuration']/..//following-sibling::div//a/div[1]"));
        for (WebElement repositoryAccess : repositoryAccesses) {
            System.out.println(repositoryAccess.getText());
            actualRepositoryAccesses.add(repositoryAccess.getText());
        }
        assertEquals(actualRepositoryAccesses, expected, "Repository Accesses is not shown\n--TestCase Fail--");
        System.out.println("Repository Accesses is shown\n--TestCase Pass--");
    }

    @Then("Validate Tooltip should be appears when mouse hover the help icon of Administrative Access and Admin Access {string}")
    public void validateTooltipShouldBeAppearsWhenMouseHoverTheHelpIconOfAdministrativeAccessAndAdminAccess(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        scroll(getDriver().findElement(By.xpath("//fieldset/div[2]")));
        WebElement administrativeAccessHelpIcon = getDriver().findElement(By.xpath("//label[text()='Administrative Access']/following-sibling::app-helpicon"));
        WebElement adminAccessHelpIcon = getDriver().findElement(By.xpath("//label[text()='Admin Access']/following::app-helpicon[1]"));
        mouseHover(administrativeAccessHelpIcon);
        sleep(1500);
        String Tooltip = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println("Help Icon Of Administrative Access: " + Tooltip);
        assertEquals(Tooltip, "Users of this group will have access to the selected features.", "ToolTip message is not shown\n ---TestCase Fail---");
        mouseHover(adminAccessHelpIcon);
        sleep(1500);
        Tooltip = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText();
        System.out.println("Help Icon Of Admin Access: " + Tooltip);
        assertEquals(Tooltip, "By enabling this checkbox all the repository-related access is selected automatically", "ToolTip message is not shown\n ---TestCase Fail---");
        System.out.println("Tooltip message is shown properly\n ---TestCase Pass---");
    }

    @Then("Validate User should be available in user list in Repository level {string} {string}")
    public void validateUserShouldBeAvailableInUserListInRepositoryLevel(String UserMail, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> usersMail = new ArrayList<>();
        List<WebElement> list = getDriver().findElements(By.xpath("//td[3]//span[text()]"));
        for (WebElement webElement : list) {
            usersMail.add(webElement.getText());
        }
        System.out.println(usersMail);
        assertTrue(usersMail.contains(UserMail), "User not added\n--->TestCase Fail<---");
        System.out.println("User added successfully\n--->TestCase Pass<---");
    }

    @Then("^(Create|Edit) User Group page should list all expected users \"([^\"]*)\"$")
    public void createUserGroupPageShouldListAllExpectedUsers(String action, String testCase) {
        waitForAppReady();
        System.out.println(testCase);
        List<WebElement> listedUsers = getDriver().findElements(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[text()]"));
        List<String> usersInCreateUserGroupPage = new ArrayList<>();
        for (WebElement user : listedUsers) {
            usersInCreateUserGroupPage.add(user.getText().trim());
        }
        for (String a : UserSteps.userList) {
            assertTrue(usersInCreateUserGroupPage.contains(a), "create user group page users list not contains: " + a + "\n--->TestCase Fail<---");
        }
        System.out.println(usersInCreateUserGroupPage);
        System.out.println("create user group page users list contains all expected users\n--->TestCase Pass<---");
    }

    @Then("Validate create user group page select users list search field should working properly {string}")
    public void validateCreateUserGroupPageSelectUsersListSearchFieldShouldWorkingProperly(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("(//label[text()='Users']/following::input)[1]")).sendKeys("test user");
        List<WebElement> userList = getDriver().findElements(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[text()]"));
        for (WebElement user : userList) {
            boolean list = user.getText().trim().contains("test user");
            assertTrue(list, "search result not shown properly \n--->TestCase Fail<---");
        }
        System.out.println("search result shown properly\n--->TestCase Pass<---");

    }

    @Then("Validate added user should be added in group {string}")
    public void validateAddedUserShouldBeAddedInGroup(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String userCheckBox = getDriver().findElement(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[normalize-space()='test user']/following-sibling::span/button")).getAttribute("class");
        assert userCheckBox != null;
        assertTrue(userCheckBox.contains("success"), "User is not added in group \n--->TestCase Fail<---");
        System.out.println("User is added in group\n--->TestCase Pass<---");
    }

    @Then("Validate Prolaborate Super Admin user should be selected {string}")
    public void validateProlaborateSuperAdminUserShouldBeSelected(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> usersCheckBox = getDriver().findElements(By.xpath("//ul//li//span//button"));
        for (WebElement checkBox : usersCheckBox) {
            String userCheckBox = checkBox.getAttribute("class");
            boolean checkBoxStatus = userCheckBox != null && userCheckBox.contains("success");
            if (checkBoxStatus) {
                String userName = checkBox.findElement(By.xpath("./../preceding-sibling::span")).getText();
                assertEquals(userName, "Super Admin", "Some admin users are selected OR other type users are selected\n--->TestCase Fail<---");
                System.out.println("Prolaborate Super Admin user selected\n--->TestCase Pass<---");
            }
        }
    }

    @Then("Validate Super Admin check box should be uncheckable {string}")
    public void validateSuperAdminCheckBoxShouldBeUncheckable(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement superAdminCheckBox = getDriver().findElement(By.xpath("//ul//li/span[normalize-space(text())='Super Admin']/following-sibling::span/button"));
        boolean checkBoxStatus = superAdminCheckBox.isEnabled();
        assertFalse(checkBoxStatus, "Check box of Super Admin is Enabled\n--->TestCase Fail<---");
        System.out.println("Check box of Super Admin is Disabled\n--->TestCase Pass<---");
    }

    @Then("Validate Tooltip message should shown on uncheckable super admin check box {string}")
    public void validateTooltipMessageShouldShownOnUncheckableSuperAdminCheckBox(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement superAdminCheckBox = getDriver().findElement(By.xpath("//ul//li/span[normalize-space(text())='Super Admin']/following-sibling::span/button"));
        mouseHover(superAdminCheckBox);
        String toolTipText = getDriver().findElement(By.xpath("//ngb-tooltip-window")).getText().trim();
        assertTrue(toolTipText.equalsIgnoreCase("You cannot remove admin from Default group"), "Tool Tip message not shown properly\n--->TestCase Fail<---");
        System.out.println("Tooltip message is shown Properly\n--->TestCase Pass<---");
    }

    @Then("Validate users names on the Create User page should be displayed with their current status and user type {string}")
    public void validateUsersNamesOnTheCreateUserPageShouldBeDisplayedWithTheirCurrentStatusAndUserType(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> userDetails = new ArrayList<>();
        List<WebElement> usersList = getDriver().findElements(By.xpath("//div[contains(@class,'selected-users-list')]//li"));
        for (WebElement user : usersList) {
            String userName = user.findElement(By.xpath("./span[text()]")).getText();
            List<WebElement> elements = user.findElements(By.xpath("./small"));
            StringBuilder combinedText = new StringBuilder();
            for (WebElement element : elements) {
                combinedText.append(element.getText()).append(" ");
            }
            String formattedDetails = userName + " " + combinedText.toString().trim();
            System.out.println(formattedDetails);
            userDetails.add(formattedDetails);
        }
        assertEquals(userDetails, UserSteps.userDetailsForValidating, "Users list is not shown properly in Create user group page\n---TestCase Fail---");
        System.out.println("Users list is shown properly in Create user group page\n---TestCase Pass---");
    }

    @Then("Validate {string} user group check box should be disabled state {string}")
    public void validateUserGroupCheckBoxShouldBeDisabledState(String userGroupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        boolean checkBoxState = getDriver().findElement(By.xpath("//span[text()='" + userGroupName + "']//preceding::td[1]//input")).isEnabled();//checkbox of respective user group
        assertFalse(checkBoxState, "Checkbox of respective user group is not disabled\n--->TestCase Fail<---");
        System.out.println("Checkbox of respective user group is disabled\n--->TestCase Pass<---");
    }

    @Then("Validate {string} user group delete button should be disabled state {string}")
    public void validateUserGroupDeleteButtonShouldBeDisabledState(String userGroupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String deleteButtonState = null;
        List<WebElement> numberOfUsers = getDriver().findElements(By.xpath("//td[2]"));
        for (int i = 0; i < numberOfUsers.size(); i++) {
            boolean userNameEqual = numberOfUsers.get(i).getText().equals(userGroupName);
            if (userNameEqual) {
                int j = i + 1;
                deleteButtonState = getDriver().findElement(By.xpath("//tbody//tr[" + j + "]//span[text()='Delete']/..")).getAttribute("class");
            }
        }
        assert deleteButtonState != null;
        assertTrue(deleteButtonState.contains("disabled"), "Delete button of respective user group is not disabled\n--->TestCase Fail<---");
        System.out.println("Delete button of respective user group is disabled\n--->TestCase Pass<---");
    }

    @Then("Validate delete button should be shown for all Groups in the list {string}")
    public void validateDeleteButtonShouldBeShownForAlGroupsInTheList(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int actionsIndex = headers.indexOf("Actions") + 1;
        List<WebElement> deleteButtons = getDriver().findElements(By.xpath("//td[" + actionsIndex + "]//span[text()='Delete']"));
        List<WebElement> numberOfUsers = getDriver().findElements(By.xpath("//td[2]"));
        for (WebElement button : deleteButtons) {
            assertTrue(button.isDisplayed(), "User group delete button is not shown\n--->TestCase Fail<---");
        }
        assertEquals(numberOfUsers.size(), deleteButtons.size(), "User group delete button is not shown\n--->TestCase Fail<---");
        System.out.println("User group delete button is shown\n--->TestCase Pass<---");
    }

    @Then("Validate delete button should be in enable state for {string} {string}")
    public void validateDeleteButtonShouldBeInEnableState(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String deleteButton = getDriver().findElement(By.xpath("//span[text()='" + groupName + "']//following::span[text()='Delete'][1]/parent::button")).getAttribute("class");
        assertFalse(deleteButton.contains("disable"), "Delete button is not clickable\n--->TestCase Fail<---");//retain button validate for enable state
        System.out.println("Delete button is clickable\n--->TestCase Pass<---");
    }

    @Then("Validate delete confirmation popup should be shown {string}")
    public void validateDeleteConfirmationPopupShouldBeShown(String testCase) {
        System.out.println(testCase);
        WebElement confirmationDialogWindow = getDriver().findElement(By.xpath("//ngb-modal-window//app-confirmdialog"));
        assertTrue(confirmationDialogWindow.isDisplayed(), "Delete confirmation popup is not shown\n--->TestCase Fail<---");
        System.out.println("Delete confirmation popup is shown\n--->TestCase Pass<---");
    }

    @Then("Validate the confirmation popup message {string}")
    public void validateTheConfirmationPopupMessage(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement confirmationMessage1 = getDriver().findElement(By.xpath("(//ngb-modal-window//div//p)[1]"));
        WebElement confirmationMessage2 = getDriver().findElement(By.xpath("(//ngb-modal-window//div//p)[3]"));
        System.out.println(confirmationMessage1.getText());
        boolean warningMessage1 = confirmationMessage1.getText().equals("Are you sure you want to delete this User group?");
        boolean warningMessage2 = confirmationMessage2.getText().trim().equals("Note: All the access and other configurations will be lost.");
        assertTrue(warningMessage1 & warningMessage2, "Proper warning message is not shown\n--->TestCase Fail<---");
        System.out.println("Proper warning message is shown\n--->TestCase Pass<---");
    }

    @Then("validate delete window appears with cancel & delete button {string}")
    public void validateDeleteWindowAppearsWithCancelDeleteButton(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String cancelButton = getDriver().findElement(By.xpath("(//ngb-modal-window//button/span)[1]")).getText();// gets cancel button text
        String deleteButton = getDriver().findElement(By.xpath("(//ngb-modal-window//button/span)[2]")).getText();// gets delete button text
        System.out.println(cancelButton + deleteButton);
        assertEquals(cancelButton, "Cancel", "Cancel button does not appear\n--->TestCase Fail<---");
        assertEquals(deleteButton, "Delete", "Delete button does not appear\n--->TestCase Fail<---");
        System.out.println("Delete & cancel button is shown\n--->TestCase Pass<---");
    }

    @Then("Validate user group should be deleted from user group management list {string} {string}")
    public void validateUserGroupShouldBeDeletedFromUserGroupManagementList(String expectUserGroupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> userGroupNameList = getDriver().findElements(By.xpath("//app-portal-user-group-list//table//tbody//td[2]//a//span[text()]"));
        List<String> userGroupNames = new ArrayList<>();
        for (WebElement userGroupName : userGroupNameList) {
            userGroupNames.add(userGroupName.getText().trim());
        }
        System.out.println(userGroupNames);
        boolean a = userGroupNames.contains(expectUserGroupName);
        assertFalse(a, "User group is not deleted\n--->TestCase Fail<---");
        System.out.println("User Group is Delete from User Group Management\n--->TestCase Pass<---");
    }

    @Then("validate Delete button and user group checkbox should be disable state and UnClickable {string}")
    public void validateDeleteButtonAndUserGroupCheckboxShouldBeDisableStateAndUnClickable(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement deleteButton = getDriver().findElement(By.xpath("(//table//tr//td//a[.='testUserGroup']//following::td//span[.='Delete'])[1]/.."));
        WebElement checkBox = getDriver().findElement(By.xpath("//td[2]//span[text()='testUserGroup']//preceding::td[1]//input"));
        assertTrue(deleteButton.getAttribute("class").contains("disable"), "Delete Button is Enable\n---TestCase Fail---");
        assertFalse(checkBox.isEnabled(), "Check Box is Enable\n---TestCase Fail---");
        assertThrows(ElementClickInterceptedException.class, deleteButton::click);
        System.out.println("Delete Button is UnClickable\n---TestCase Pass---");
        sleep();
    }

    @Then("Validate Delete button and check box tooltip message should shown when disable state {string}")
    public void validateDeleteButtonAndCheckBoxTooltipMessageShouldShownWhenDisableState(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int actionsIndex = headers.indexOf("Actions") - 1;
        WebElement deleteButton = getDriver().findElement(By.xpath("//td[2]//a//span[text()='Administrators']/following::td[" + actionsIndex + "]//app-datatables-action//span[text()='Delete']"));
        WebElement userGroupCheckBox = getDriver().findElement(By.xpath("//td[2]//a//span[text()='Administrators']/preceding::td[1]//input"));

        mouseHover(deleteButton);
        String toolTipTextOfDeleteButton = waitUntilVisible(By.xpath("//ngb-tooltip-window")).getText().trim();
        assertEquals(toolTipTextOfDeleteButton,"The active User Group cannot be deleted! Other features make use of this User Group.");

        mouseHover(userGroupCheckBox);
        String toolTipTextOfUserGroupCheckBox = waitUntilVisible(By.xpath("//ngb-tooltip-window")).getText().trim();
        assertEquals(toolTipTextOfUserGroupCheckBox,"The active User Group cannot be deleted! Other features make use of this User Group.");

        System.out.println("Tool Tip message not shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate number of users selected should be shown {string}")
    public void validateNumberOfUsersSelectedShouldBeShown(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);

        getDriver().findElement(By.xpath("//p-tableheadercheckbox")).click();//select all check box

        List<Boolean> actualNumberOfCheckboxSelected = new ArrayList<>();

        List<WebElement> userGroupCheckboxes = getDriver().findElements(By.xpath("//td[1]//input"));
        for (WebElement userGroupCheckbox : userGroupCheckboxes) {
            boolean selectedCheckbox = userGroupCheckbox.isSelected() && userGroupCheckbox.isEnabled();//check box class attribute
            if (selectedCheckbox) {
                actualNumberOfCheckboxSelected.add(true);
            }
        }
        String[] shownNumber = getDriver().findElement(By.xpath("//app-bulk-action//span[text()='Selected']/..")).getText().split(" ");// shown number of selected checkbox
        System.out.println(shownNumber[0]);
        assertEquals(actualNumberOfCheckboxSelected.size(), Integer.parseInt(shownNumber[0]), "Selected number is shown Incorrectly\n--->TestCase Fail<---");
        System.out.println("Selected number is shown Correctly\n--->TestCase Pass<---");
    }

    @Then("Validate number of users selected should be not shown {string}")
    public void validateNumberOfUsersSelectedShouldBeNotShown(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//p-tableheadercheckbox")).click();//select all check box
        boolean displayed;
        try {
            WebElement actualNumberOfCheckboxSelected = getDriver().findElement(By.tagName("app-bulk-action"));
            displayed = actualNumberOfCheckboxSelected.isDisplayed();
        } catch (Exception e) {
            displayed = false;
        }
        assertFalse(displayed, "Selected number is shown\n--->TestCase Fail<---");
        System.out.println("Selected number is not shown \n--->TestCase Pass<---");
    }

    @Then("Validate delete confirmation popup window contains delete anyway button when user try to delete via checkbox {string}")
    public void validateDeleteConfirmationPopupWindowContainsDeleteAnywayButtonWhenUserTryToDeleteViaCheckbox(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String cancelButton = getDriver().findElement(By.xpath("(//ngb-modal-window//button/span)[1]")).getText();// gets cancel button text
        String deleteButton = getDriver().findElement(By.xpath("(//ngb-modal-window//button/span)[2]")).getText();// gets delete button text
        String noteText = getDriver().findElement(By.xpath("//app-confirmdialog//div[contains(@class,'modal-body')]//p[2]")).getText();// Note text
        System.out.println("Note text: " + noteText + "- shown " + noteText.contains(" Note: All the access and other configurations will be lost. "));
        System.out.println("Cancel Button is shown - " + cancelButton.equals("Cancel"));
        System.out.println("Delete Anyway Button is shown - " + deleteButton.equals("Cancel"));
        assertEquals(cancelButton, "Cancel", "Cancel button does not appear\n--->TestCase Fail<---");
        assertEquals(deleteButton, "Delete Anyway", "Delete Anyway button does not appear\n--->TestCase Fail<---");
        assertEquals(noteText, "Note: All the access and other configurations will be lost.", "Note text Unavailable\n--->TestCase Fail<---");
        System.out.println("Delete Anyway & cancel button is shown and Note Text is available\n--->TestCase Pass<---");
    }

    @Then("Validate User Group Management page Table Headers, Alignment and Sorting should be shown {string}")
    public void validateUserGroupManagementPageTableHeadersAlignmentAndSortingShouldBeShown(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        if (ConfigReader.get("application").equalsIgnoreCase("Prolaborate")) {
            List<String> expectedHeadersWithSortOption = List.of(new String[]{"Group Name", "Associated Repositories", "Created Date", "Status"});
            String[] expectedTableHeaders = {"Group Name", "Associated Repositories", "Created Date", "Status", "Actions"};
            List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th//span[text()]"));
            for (int i = 0; i < tableHeaders.size(); i++) {
                boolean header = tableHeaders.get(i).getText().equals(expectedTableHeaders[i]);
                assertTrue(header, "Header is Not Shown\n--TestCase Fail--");
            }
            System.out.println("All Headers is Shown\n--TestCase Pass--");
            List<String> actualSortWithHeader = new ArrayList<>();
            List<WebElement> sortIcon = getDriver().findElements(By.xpath("//th//p-sorticon"));
            for (WebElement sort : sortIcon) {
                String groupHeaderWithSortIcon = sort.findElement(By.xpath("./preceding-sibling::span")).getText().trim();
                actualSortWithHeader.add(groupHeaderWithSortIcon);
            }
            assertEquals(actualSortWithHeader, expectedHeadersWithSortOption, "Sort Option not shown Properly\n---TestCase Fail---");
            System.out.println("Sort Option is shown Properly\n---TestCase Pass---");
        } else {
            List<String> expectedHeadersWithSortOption = List.of(new String[]{"Group Name", "Associated Repositories", "License Type", "Created Date", "Status"});
            String[] expectedTableHeaders = {"Group Name", "Associated Repositories", "License Type", "Created Date", "Status", "Actions"};
            List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th//span[text()]"));
            for (int i = 0; i < tableHeaders.size(); i++) {
                boolean header = tableHeaders.get(i).getText().equals(expectedTableHeaders[i]);
                assertTrue(header, "Header is Not Shown\n--TestCase Fail--");
            }
            System.out.println("All Headers is Shown\n--TestCase Pass--");
            List<String> actualSortWithHeader = new ArrayList<>();
            List<WebElement> sortIcon = getDriver().findElements(By.xpath("//th//p-sorticon"));
            for (WebElement webElement : sortIcon) {
                String headerWithSort = webElement.findElement(By.xpath("./preceding-sibling::span")).getText().trim();
                actualSortWithHeader.add(headerWithSort);
            }
            assertEquals(actualSortWithHeader, expectedHeadersWithSortOption, "Sort Option not shown Properly\n---TestCase Fail---");
            System.out.println("Sort Option is shown Properly\n---TestCase Pass---");
        }
    }

    @Then("Validate user should be redirected to the edit user group page")
    public void validateUserShouldBeRedirectedToTheEditUserGroupPage() {
        waitForCommonLoader();
        String pageTitle = getTitle();
        String pageHeader = getDriver().findElement(By.tagName("h3")).getText();
        boolean page = pageTitle.equals("Edit User Group | Prolaborate");
        assertTrue(page && pageHeader.equals("Edit User Group"), "Edit User Group page is not shown\n--->TestCase Fail<---");
        System.out.println("Edit User Group page is shown \n--->TestCase Pass<---");
    }

    @Then("Validate User Group Management should shown in Recently Visited list on burger menu dropdown {string}")
    public void validateUserGroupManagementShouldShownInRecentlyVisitedListOnBurgerMenuDropdown(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String recentlyVisitedItem = burgerMenuPage().getRecentlyVisitedItemText();
        assertEquals(recentlyVisitedItem, "User Group Management", "Recently Visited is not shown properly\n--->TestCase Fail<---");
        System.out.println("Recently Visited is shown properly\n--->TestCase Pass<---");

    }

    @Then("Validate Number of selected user count should be shown when user click select all header check box {string}")
    public void validateNumberOfSelectedUserCountShouldBeShownWhenUserClickSelectAllHeaderCheckBox(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.tagName("p-tableheadercheckbox")).click();
        List<WebElement> rowCheckBoxes = getDriver().findElements(By.xpath("//td[1]//input"));
        int count = 0;
        for (WebElement checkBox : rowCheckBoxes) {
            if (checkBox.isSelected() & checkBox.isEnabled()) {
                count++;
            }
        }
        String selectedCount = getDriver().findElement(By.xpath("//app-bulk-action/div/div[1]")).getText();
        String Expected = count + " Selected";
        System.out.println("Selected count shown : " + selectedCount);
        System.out.println("Number of Groups Selected : " + count + " Selected");
        assertEquals(selectedCount, Expected, "Bulk select count not shown Properly\n---TestCase Fail---");
        System.out.println("Bulk select count shown Properly\n---TestCase Pass---");
    }

    @Then("Validate number of users selected should be shown based on individual selection {string}")
    public void validateNumberOfUsersSelectedShouldBeShownBasedOnIndividualSelection(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> userGroupCheckboxes = getDriver().findElements(By.xpath("//td[1]//input"));
        List<Boolean> actualNumberOfCheckboxSelected = new ArrayList<>();
        for (WebElement userGroupCheckbox : userGroupCheckboxes) {
            boolean selectedCheckbox = userGroupCheckbox.isSelected() && userGroupCheckbox.isEnabled();//check box class attribute
            if (selectedCheckbox) {
                actualNumberOfCheckboxSelected.add(true);
            }
        }
        String[] shownNumber = getDriver().findElement(By.xpath("//app-bulk-action//span[text()='Selected']/..")).getText().split(" ");// shown number of selected checkbox
        System.out.println(shownNumber[0]);
        assertEquals(actualNumberOfCheckboxSelected.size(), Integer.parseInt(shownNumber[0]), "Selected number is shown Incorrectly\n--->TestCase Fail<---");
        System.out.println("Selected number is shown Correctly\n--->TestCase Pass<---");
    }

    @Then("Validate non-admin user should not able to reach the Edit User Group page by using the admin users user group edit page URL {string}")
    public void validateNonAdminUserShouldNotAbleToReachTheEditUserGroupPageByUsingTheAdminUsersUserGroupEditPageURL(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().get(CommonUiSteps.copiedURl);
        sleep(3000);
        String errorMsg1 = getDriver().findElement(By.xpath("//h3")).getText().trim();
        assertEquals(errorMsg1, "Permission Denied!", "User is not restricted\n<---TestCase Fail--->");

        String errorMsg2 = getDriver().findElement(By.xpath("//h3/following-sibling::p")).getText().trim();
        assertEquals(errorMsg2, "You don't have permission to view the information. Please contact your administrator for assistance.", "User is not restricted\n<---TestCase Fail--->");
        System.out.println("\"User is restricted Configuration page\n<---TestCase Pass---> ");
    }

    @Then("Validate assigned default dashboard should be shown {string} {string}")
    public void validateAssignedDefaultDashboardShouldBeShown(String expectedDashboardName, String TestCase) {
        WaitUtils.waitForAppReady();
        waitForCommonLoader();
        System.out.println(TestCase);
        String dashboardName = getDriver().findElement(By.xpath("//h3")).getText();
        assertEquals(expectedDashboardName, dashboardName, "Assigned dashboard not shown\n<---TestCase Fail--->");
        System.out.println("Assigned Dashboard shown properly\n<---TestCase Pass---> ");
    }

    @Then("Repository {string} should be displayed in Associated Repositories column for group {string}")
    public void repositoryShouldBeDisplayedInAssociatedRepositoriesColumnForGroup(String RepositoryName, String GroupName) {
        waitForCommonLoader();
        WebElement columnValue = getDriver().findElement(By.xpath("//td[.//a[normalize-space()='"+GroupName+"']]//following::td[1]"));
        System.out.println("Displayed in Associated Repositories column of " + GroupName + " Group is - " + columnValue.getText());
        assertEquals(columnValue.getText(), RepositoryName, "Selected Repository is not shown\n--->TestCase Fail<---");
        System.out.println("Selected Repository is shown Associated Repositories column \n--->TestCase Pass<---");
    }

    @Then("Validate associated Repositories column of respective group should contain more link {string} {string}")
    public void validateAssociatedRepositoriesColumnOfRespectiveGroupShouldContainMoreLink(String GroupName, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        WebElement columnValue = getDriver().findElement(By.xpath("//td[contains(.,'" + GroupName + "')]/following-sibling::td[1]"));
        System.out.println("Displayed in Associated Repositories column of " + GroupName + " Group is - " + columnValue.getText());
        assertTrue(columnValue.getText().endsWith("+1 more"), "Associated Repositories column not contain more link when multiple repository is assigned\n--->TestCase Fail<---");
        System.out.println("Associated Repositories column contain more link when multiple repository is assigned\n--->TestCase Pass<---");
    }

    @Then("Validate associated repositories list popup window should be appeared when click more link {string} {string} {string}")
    public void validateAssociatedRepositoriesListPopupWindowShouldBeAppearedWhenClickMoreLink(String groupName, String repositories, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String[] expected = repositories.split(",");
        List<String> expectedList = new ArrayList<>(Arrays.asList(expected));
        List<String> actualList = new ArrayList<>();

        getDriver().findElement(By.xpath("//td[contains(.,'" + groupName + "')]/following-sibling::td[1]//a[contains(.,'more')]")).click();
        WebElement popUpWindow = getDriver().findElement(By.xpath("//ngb-modal-window"));
        assertTrue(popUpWindow.isDisplayed(), "Repository list PopUp Window not appeared\n--->TestCase Fail<---");
        List<WebElement> repositoriesList = getDriver().findElements(By.xpath("//ngb-modal-window//app-list-basic//span[text()]"));
        for (WebElement repository : repositoriesList) {
            String text = repository.getText();
            actualList.add(text);
        }
        sort(expectedList);
        sort(actualList);
        assertEquals(actualList, expectedList, "Repositories not Listed\n--->TestCase Fail<---");
        System.out.println("Associated Repositories Listed Properly \n--->TestCase Pass<---");

    }

    @Then("Validate edit icon should be shown in associated repositories column for all groups {string}")
    public void validateEditIconShouldBeShownInAssociatedRepositoriesColumnForAllGroups(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> rows = getDriver().findElements(By.xpath("//td[1]"));
        List<WebElement> editIcons = getDriver().findElements(By.xpath("//td[3]//fa-icon"));
        assert editIcons.size() == rows.size();
        for (WebElement editIcon : editIcons) {
            assertTrue(editIcon.isDisplayed(), "Edit Icon not Displayed\n--->TestCase Fail<---");

        }
        System.out.println("Edit Icon Displayed  \n--->TestCase Pass<---");
    }

    @Then("Validate Repository Membership window should be appeared for {string} {string}")
    public void validateRepositoryMembershipWindowShouldBeAppearedFor(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement popUpWindow = getDriver().findElement(By.xpath("//ngb-modal-window"));
        assertTrue(popUpWindow.isDisplayed(), "Repository Membership Window not appeared\n--->TestCase Fail<---");
        WebElement windowHeader = getDriver().findElement(By.xpath("//ngb-modal-window//h4"));
        softAssert.assertEquals(windowHeader.getText(), "Repository Membership - " + groupName, "Repository Membership Window not appeared properly\n--->TestCase Fail<---");
    }

    @Then("Validate Repository Membership window should contains cancel and save button {string}")
    public void validateRepositoryMembershipWindowShouldContainsCancelAndSaveButton(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> buttons = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'modal-footer')]//button"));
        String cancelButton = buttons.get(0).getText();// gets cancel button text
        String saveButton = buttons.get(1).getText();// gets Save button text
        softAssert.assertEquals(cancelButton, "Cancel", "Cancel button does not appear\n--->TestCase Fail<---");
        softAssert.assertEquals(saveButton, "Save", "Save button does not appear\n--->TestCase Fail<---");
        softAssert.assertTrue(buttons.get(0).isEnabled());
        softAssert.assertTrue(buttons.get(1).isEnabled());
        softAssert.assertAll();
        System.out.println("Delete & cancel button is shown\n--->TestCase Pass<---");
    }

    @Then("Validate all active repositories should be shown in Repository Membership window {string}")
    public void validateAllActiveRepositoriesShouldBeShownInRepositoryMembershipWindow(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> repositoryNames = new ArrayList<>();
        List<WebElement> repositories = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositories) {
            repositoryNames.add(repositoryName.getText());
        }
        boolean repositoriesInRepositoryMembershipWindow = repositoryNames.containsAll(RepositorySteps.repositoryName) && RepositorySteps.repositoryName.containsAll(repositoryNames);
        assertTrue(repositoriesInRepositoryMembershipWindow, "Repositories not available\n---TestCase Fail---");
        System.out.println("Repositories available\n---TestCase Pass---");
    }

    @Then("Validate each repository should have default dashboard dropdowns {string}")
    public void validateEachRepositoryShouldHaveDefaultDashboardDropdowns(String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            boolean displayed = repositoryName.findElement(By.xpath("./../../../following-sibling::div//ng-select")).isDisplayed();
            assertTrue(displayed);
            System.out.println(repositoryName.getText() + " is respective dropdown is available");
        }
    }

    @Then("Validate repository is selected, the respective default dashboard dropdown should be enabled in Repository Membership window {string} {string}")
    public void validateRepositoryIsSelectedTheRespectiveDefaultDashboardDropdownShouldBeEnabledInRepositoryMembershipWindow(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
            if (selected && Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean enabled = !repositoryName.findElement(By.xpath("./../../../following-sibling::div//ng-select")).getAttribute("class").contains("disabled");
                assertTrue(enabled);
                System.out.println(repositoryName.getText() + " is selected and respective dropdown is Enabled");
            } else {
                boolean disabled = repositoryName.findElement(By.xpath("./../../../following-sibling::div//ng-select")).getAttribute("class").contains("disabled");
                assertTrue(disabled);
                System.out.println(repositoryName.getText() + " is not selected and respective dropdown is Disabled");
            }
        }
    }

    @Then("Validate Dashboards should be shown based on Selected Repository in Repository membership window {string} {string}")
    public void validateDashboardsShouldBeShownBasedOnSelectedRepositoryInRepositoryMembershipWindow(String repositoryName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> dashboardsInDropdown = new ArrayList<>();
        getDriver().findElement(By.xpath("//ngb-modal-window//label[text()='" + repositoryName + "']/../../..//following-sibling::div//ng-select")).click();//user group membership dropdown
        sleep();
        List<WebElement> DropdownList = getDriver().findElements(By.xpath("//ng-dropdown-panel//span[text()]"));//dropdown list
        for (WebElement dropdown : DropdownList) {
            dashboardsInDropdown.add(dropdown.getText());
        }
        List<String> demoRepositoryDashboards = DashboardSteps.repositoryDashboards.get(repositoryName);
        boolean demoRepositoryDashboard = dashboardsInDropdown.equals(demoRepositoryDashboards);
        System.out.println("Demo Repository dashboards are shown Properly : " + demoRepositoryDashboard);

        assertTrue(demoRepositoryDashboard, "Dashboard list not Properly\n---TestCase Fail---");
        System.out.println("Dashboard is shown Properly Based on repository\n---TestCase Pass---");
    }

    @Then("Validate associated repository is selected in repository membership window {string} {string}")
    public void validateAssociatedRepositoryIsSelectedInRepositoryMembershipWindow(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
            } else {
                boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Associated Repository is selected\n--->TestCase Pass<---");

    }

    @Then("Validate associated repository is selected in Edit user page repository access section {string} {string}")
    public void validateAssociatedRepositoryIsSelectedInEditUserPageRepositoryAccessSection(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");

        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean selected = repositoryName.findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
            } else {
                boolean selected = repositoryName.findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Repositories are properly selected based on chosen\n--->TestCase Pass<---");

    }

    /**
     * @param actionEntity   which one we assigned dashboard or group
     * @param selectedEntity selected dashboard or group
     */
    @Then("^Validate assigned (dashboard|group) should be displayed in dropdown field of respective repository in repository membership window \"([^\"]*)\" \"([^\"]*)\" \"([^\"]*)\"$")
    public void validateAssignedDashboardShouldBeDisplayedInDropdownFieldOfRespectiveRepositoryInRepositoryMembershipWindow(String actionEntity, String selectedRepositories, String selectedEntity, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        String[] expectedDashboards = selectedEntity.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (int i = 0; i < repositoryNames.size(); i++) {
            if (Arrays.asList(expectedRepositories).contains(repositoryNames.get(i).getText())) {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
                List<WebElement> dropdownField = repositoryNames.get(i).findElements(By.xpath("./ancestor::div[contains(@class,'row')]//ng-select//span[contains(@class,'select-option-label')]"));
                for (WebElement selectedLabel : dropdownField) {
                    assertTrue(Arrays.asList(expectedDashboards).contains(selectedLabel.getText().trim()), "Selected Entity not shown\n--->TestCase Fail<---");
                }
            } else {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "Unassociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Selected " + actionEntity + " is shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate dropdown field of respective repository in repository membership window should be empty {string} {string}")
    public void validateDropdownFieldOfRespectiveRepositoryInRepositoryMembershipWindowShouldBeEmpty(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (int i = 0; i < repositoryNames.size(); i++) {
            if (Arrays.asList(expectedRepositories).contains(repositoryNames.get(i).getText())) {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
                String DashboardDropdownField = repositoryNames.get(i).findElement(By.xpath("./../../../following-sibling::div//ng-select")).getText().trim();
                assertEquals(DashboardDropdownField, "Select", "Dashboard is not removed\n--->TestCase Fail<---");

            } else {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println(" Dashboard is Removed properly\n--->TestCase Pass<---");
    }

    @Then("Validate assigned dashboard should be displayed in dropdown field of respective repository in Edit user page repository access section {string} {string} {string}")
    public void validateAssignedDashboardShouldBeDisplayedInDropdownFieldOfRespectiveRepositoryInEditUserPageRepositoryAccessSection(String selectedRepositories, String selectedDashboards, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        String[] expectedDashboards = selectedDashboards.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label"));
        for (int i = 0; i < repositoryNames.size(); i++) {
            if (Arrays.asList(expectedRepositories).contains(repositoryNames.get(i).getText())) {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
                String DashboardDropdownField = repositoryNames.get(i).findElement(By.xpath("./../../../../following-sibling::div//ng-select//span[text()]")).getText().trim();
                System.out.println(DashboardDropdownField);
                assertTrue(Arrays.asList(expectedDashboards[i]).contains(DashboardDropdownField), "Selected Dashboard not shown\n--->TestCase Fail<---");

            } else {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Selected Dashboard is shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate if uncheck the repository then selected dashboard should be removed automatically {string} {string}")
    public void validateIfUncheckTheRepositoryThenSelectedDashboardShouldBeRemovedAutomatically(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> tableItems = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body-item')]"));
        for (int i = 0; i < expectedRepositories.length; i++) {
            boolean selected = tableItems.get(i).findElement(By.xpath(".//label[text()='" + expectedRepositories[i] + "']/preceding-sibling::input")).isSelected();
            assertFalse(selected, "Repository is Still selected\n--->TestCase Fail<---");
            String DashboardDropdownField = tableItems.get(i).findElement(By.xpath(".//label[text()='" + expectedRepositories[i] + "']/../../../following-sibling::div//ng-select")).getText().trim();
            assertEquals(DashboardDropdownField, "Select", "Dashboard is not removed\n--->TestCase Fail<---");
        }
        System.out.println(" Dashboard is Removed properly\n--->TestCase Pass<---");
    }

    @Then("Validate if uncheck the repository is selected immediately then selected dashboard should not retain automatically {string} {string}")
    public void validateIfUncheckTheRepositoryIsSelectedImmediatelyThenSelectedDashboardShouldNotRetainAutomatically(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> tableItems = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body-item')]"));
        for (int i = 0; i < expectedRepositories.length; i++) {
            boolean selected = tableItems.get(i).findElement(By.xpath(".//label[text()='" + expectedRepositories[i] + "']/preceding-sibling::input")).isSelected();
            assertTrue(selected, "Repository is Still selected\n--->TestCase Fail<---");
            String DashboardDropdownField = tableItems.get(i).findElement(By.xpath(".//label[text()='" + expectedRepositories[i] + "']/../../../following-sibling::div//ng-select")).getText().trim();
            assertEquals(DashboardDropdownField, "Select", "Dashboard is not removed\n--->TestCase Fail<---");
        }
        System.out.println(" Dashboard is Removed properly\n--->TestCase Pass<---");
    }

    @Then("Validate dropdown field of respective repository in edit user page should be empty {string} {string}")
    public void validateDropdownFieldOfRespectiveRepositoryInEditUserPageShouldBeEmpty(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//app-new-repo-dashboard-access//div[contains(@class,'table-body')]//label"));
        for (WebElement name : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(name.getText())) {
                boolean selected = name.findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
                String DashboardDropdownField = name.findElement(By.xpath("./../../../../following-sibling::div//ng-select")).getText().trim();
                assertEquals(DashboardDropdownField, "Select", "Dashboard is not removed\n--->TestCase Fail<---");

            } else {
                boolean selected = name.findElement(By.xpath("./../preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println(" Dashboard is Removed properly\n--->TestCase Pass<---");
    }

    @Then("Validate assigned repository should be selected in Repository Membership window of user in user and license management page {string} {string}")
    public void validateAssignedRepositoryShouldBeSelectedInRepositoryMembershipWindowOfUserInUserAndLicenseManagementPage(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");
            } else {
                boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Associated Repository is selected\n--->TestCase Pass<---");
    }

    @Then("Validate associated group should be displayed in dropdown field of respective repository in repository membership window of user in user and license management page {string} {string} {string}")
    public void validateAssociatedGroupShouldBeDisplayedInDropdownFieldOfRespectiveRepositoryInRepositoryMembershipWindow(String selectedRepositories, String associatedGroups, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);

        List<String> actualGroups = new ArrayList<>();

        String[] expectedRepositories = selectedRepositories.split(",");
        String[] expectedGroups = associatedGroups.split(",");


        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));

        for (int i = 0; i < repositoryNames.size(); i++) {
            if (Arrays.asList(expectedRepositories).contains(repositoryNames.get(i).getText())) {

                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "Associated Repository is not selected\n--->TestCase Fail<---");

                List<WebElement> assignedGroups = repositoryNames.get(i).findElements(By.xpath("./../../../following-sibling::div//ng-select//span/i/.."));

                for (WebElement assignedGroup : assignedGroups) {
                    String groupName = assignedGroup.getText().trim();
                    actualGroups.add(groupName);
                }
                sort(Arrays.asList(expectedGroups));
                sort(actualGroups);
                assertEquals(Arrays.asList(expectedGroups), actualGroups, "Associated Group not shown\n--->TestCase Fail<---");

            } else {
                boolean selected = repositoryNames.get(i).findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "UnAssociated Repository is selected\n--->TestCase Fail<---");
            }
        }
        System.out.println("Associated Group is shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate Repository should be unselected in Repository Membership window of user in user and license management page {string} {string}")
    public void validateRepositoryShouldBeUnselectedInRepositoryMembershipWindowOfUserInUserAndLicenseManagementPage(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");
        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));
        for (WebElement repositoryName : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(repositoryName.getText())) {
                boolean selected = repositoryName.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "Associated Repository is not Removed\n--->TestCase Fail<---");
            }
        }
        System.out.println("Repository is UnSelected\n--->TestCase Pass<---");
    }

    @Then("Validate user group should be removed in dropdown field of respective repository in repository membership window of user in user and license management page {string} {string}")
    public void validateUserGroupShouldBeRemovedInDropdownFieldOfRespectiveRepositoryInRepositoryMembershipWindowOfUserInUserAndLicenseManagementPage(String selectedRepositories, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        String[] expectedRepositories = selectedRepositories.split(",");

        List<WebElement> repositoryNames = getDriver().findElements(By.xpath("//ngb-modal-window//div[contains(@class,'table-body')]//label"));

        for (WebElement name : repositoryNames) {
            if (Arrays.asList(expectedRepositories).contains(name.getText())) {
                boolean selected = name.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertFalse(selected, "Associated Repository is selected\n--->TestCase Fail<---");
                String GroupDropdownField = name.findElement(By.xpath("./../../../following-sibling::div//ng-select")).getText().trim();
                System.out.println(GroupDropdownField);
                assertTrue(GroupDropdownField.contains("Select"), "Associated Group not Removed\n--->TestCase Fail<---");
            }
        }
        System.out.println("Group and Repository is Removed properly\n--->TestCase Pass<---");
    }

    @Then("Validate assigned dashboard should be displayed in dropdown field in Edit User Group page {string} {string}")
    public void validateAssignedDashboardShouldBeDisplayedInDropdownFieldInEditUserGroupPage(String dashboardName, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        WebElement dropdownField = getDriver().findElement(By.xpath("//label[normalize-space(text())='Default Dashboard']/following-sibling::app-select/ng-select"));
        WebElement value = dropdownField.findElement(By.xpath("./div/div"));
        assertEquals(value.getText(), dashboardName, "Assigned Dashboard is not shown\n--->TestCase Fail<---");
        System.out.println("Assigned Dashboard is shown\n--->TestCase Pass<---");
    }

    @Then("Validate associated group should be displayed in dropdown field in respective repository edit page {string} {string}")
    public void validateAssociatedGroupShouldBeDisplayedInDropdownFieldInRespectiveRepositoryEditPage(String userGroupName, String TestCase) {
        sleep();
        System.out.println(TestCase);
        List<String> groupsName = new ArrayList<>();
        WebElement selectUserGroups = getDriver().findElement(By.xpath("//label[normalize-space(text())='Select User Groups']/following::app-select/ng-select"));
        List<WebElement> value = selectUserGroups.findElements(By.xpath("./div/div/div"));
        for (WebElement groups : value) {
            groupsName.add(groups.getText());
        }
        System.out.println(groupsName);
        assertTrue(groupsName.contains(userGroupName), "Assigned Group is not shown\n--->TestCase Fail<---");
        System.out.println("Assigned Group is shown\n--->TestCase Pass<---");
    }

    @Then("Validate associated group should not displayed in dropdown field in respective repository edit page {string} {string}")
    public void validateAssociatedGroupShouldNotDisplayedInDropdownFieldInRespectiveRepositoryEditPage(String userGroupName, String TestCase) {
        waitForCommonLoader();
        System.out.println(TestCase);
        List<String> groupsName = new ArrayList<>();
        WebElement selectUserGroups = getDriver().findElement(By.xpath("//label[normalize-space(text())='Select User Groups']/following::app-select/ng-select"));
        List<WebElement> value = selectUserGroups.findElements(By.xpath("./div/div/div"));
        for (WebElement groups : value) {
            groupsName.add(groups.getText());
        }
        System.out.println(groupsName);
        assertFalse(groupsName.contains(userGroupName), "Assigned Group is not Removed\n--->TestCase Fail<---");
        System.out.println("Assigned Group is Removed\n--->TestCase Pass<---");
    }

    @Then("Pagination option should be shown {string}")
    public void paginationOptionShouldBeShown(String testCase) {
        waitForAppReady();
        waitForCommonLoader();
        System.out.println(testCase);
        boolean pagination = getDriver().findElement(By.xpath("//p-select")).isDisplayed();
//        boolean pagination = getDriver().findElement(By.xpath("//p-dropdown")).isDisplayed();
        assertTrue(pagination, "Pagination option is not shown\n--->TestCase Fail<---");
        System.out.println("Pagination option is shown\n--->TestCase Pass<---");
    }

    @Then("Validate the page limit is reached {int} then balance is shown in next page {string}")
    public void validateThePageLimitIsReachedThenBalanceIsShownInNextPage(int numberOfUser, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//p-select")).click();
        getDriver().findElement(By.xpath("//span[text()=" + numberOfUser + "]")).click();
        sleep(5000);
        String[] dateParsed = getDriver().findElement(By.xpath("(//p-paginator//span)[1]")).getText().split(" ");
        int totalNumberOfUser = Integer.parseInt(dateParsed[5].trim());
        System.out.println("Total Number of users - " + totalNumberOfUser);
        int size = getDriver().findElements(By.xpath("//td[2]")).size();
        System.out.println("Number of user shown in page one - " + size);
        assertTrue(size == numberOfUser && totalNumberOfUser != size, "List is shown properly\n--->TestCase Fail<---");
        System.out.println("List is not shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate portal create user group url should not opened in registered user page {string}")
    public void validatePortalCreateUserGroupUrlShouldNotOpenedInRegisteredUserPage(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().get(CommonUiSteps.copiedURl);
        sleep();
        boolean errorMSG1 = getDriver().getPageSource().contains("Permission Denied!");
        boolean errorMSG2 = getDriver().getPageSource().contains("You don't have permission to view the information. Please contact your administrator for assistance.");
        assertTrue(errorMSG1 && errorMSG2, "Error Message is not shown\n--->TestCase Fail<---");
        System.out.println("Error Message is shown\n--->TestCase Pass<---");
    }

    @Then("Validate created date and time should displayed properly in respective column of the group {string} {string}")
    public void validateCreatedDateAndTimeShouldDisplayedProperlyInRespectiveColumnOfTheGroup(String groupName, String testCase) {
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy hh:mm a");
        groupCreatedDateTime = now.format(formatter);
        System.out.println(testCase);
        waitForCommonLoader();
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int createdDateIndex = headers.indexOf("Created Date") - 1;
        String dateTime = getDriver().findElement(By.xpath("//tbody//a[.='" + groupName + "']//following::td[" + createdDateIndex + "]")).getText();
        System.out.println("Created Date and Time - " + dateTime);
        assertEquals(dateTime, groupCreatedDateTime, "Created Date and Time not shown Properly\n--->TestCase Fail<---");
        System.out.println("Created Date and Time shown Properly\n--->TestCase Pass<---");
    }

    @Then("Validate Created Date column should uneditable {string}")
    public void validateCreatedDateColumnShouldUneditable(String testCase) throws InterruptedException {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int createdDateIndex = headers.indexOf("Created Date") + 1;
        WebElement createdDateColumn = getDriver().findElement(By.xpath("//td[" + createdDateIndex + "]"));
        boolean isEditable = createdDateColumn.findElements(By.xpath(".//input | .//*[@contenteditable='true']")).isEmpty();
        assertTrue(isEditable, "Created Date column Editable\n--->TestCase Fail<---");
        System.out.println("Created Date column Non-Editable\n--->TestCase Pass<---");
        TimeUnit.MINUTES.sleep(1);
    }

    @Then("Validate created date and time should not affect previous groups {string} {string} {string}")
    public void validateCreatedDateAndTimeShouldNotAffectPreviousGroups(String group1, String group2, String testCase) {

        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy hh:mm a");
        UserGroupManagementSteps obj1 = new UserGroupManagementSteps();
        obj1.groupCreatedDateTime = now.format(formatter);
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> headers = new ArrayList<>();
        List<WebElement> tableHeaders = getDriver().findElements(By.xpath("//table//th"));
        for (WebElement tableHeader : tableHeaders) {
            headers.add(tableHeader.getText().trim());
        }
        System.out.println(headers);
        int createdDateIndex = headers.indexOf("Created Date") - 1;
        String dateTime1 = getDriver().findElement(By.xpath("//tbody//a[.='" + group1 + "']//following::td[" + createdDateIndex + "]")).getText();
        System.out.println("Created Date and Time of old group Expected - " + groupCreatedDateTime);
        String dateTime2 = getDriver().findElement(By.xpath("//tbody//a[.='" + group2 + "']//following::td[" + createdDateIndex + "]")).getText();
        System.out.println("Created Date and Time of new group Expected - " + obj1.groupCreatedDateTime);
        assertEquals(dateTime1, groupCreatedDateTime, "Created Date and Time not shown Properly\n--->TestCase Fail<---");
        assertEquals(dateTime2, obj1.groupCreatedDateTime, "Created Date and Time not shown Properly\n--->TestCase Fail<---");
        System.out.println("Created Date and Time shown Properly\n--->TestCase Pass<---");
    }

    @Then("Validate In Name field should have copied group name along with Copy in suffix {string} {string}")
    public void validateInNameFieldShouldHaveCopiedGroupNameAlongWithCopyInSuffix(String userGroupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        WebElement name = getDriver().findElement(By.xpath("//label[normalize-space(text())='Name *']/following::input[1]"));
        String groupName = name.getAttribute("value");
        System.out.println("Group Name in input Field - " + groupName);
        assertEquals(groupName, userGroupName + "-Copy", "Group Name not properly as Expected\n--->TestCase Fail<---");
        System.out.println("Group Name properly as Expected\n--->TestCase Pass<---");

    }

    @Then("Validate all configurations should retained from original group {string}")
    public void validateAllConfigurationsShouldRetainedFromOriginalGroup(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String user = "Super Admin";
        String administrativeAccess = "Reviews";

        List<WebElement> users = getDriver().findElements(By.xpath("//div[contains(@class,'user-groups-user-list')]//ul//span[text()]"));
        for (WebElement userName : users) {
            if (userName.getText().equals(user)) {
                String aClass = userName.findElement(By.xpath("./following-sibling::span/button")).getAttribute("class");
                boolean selected = aClass != null && aClass.contains("success");
                assertTrue(selected, "selected user not retained\n--->TestCase Fail<---");
            } else {
                String aClass = userName.findElement(By.xpath("./following-sibling::span/button")).getAttribute("class");
                boolean selected = aClass != null && aClass.contains("success");
                assertFalse(selected, "Unselected user is Selected\n--->TestCase Fail<---");
            }
        }

        List<WebElement> features = getDriver().findElements(By.xpath("//fieldset//label"));
        for (WebElement feature : features) {
            if (feature.getText().equals(administrativeAccess)) {
                boolean selected = feature.findElement(By.xpath("./preceding-sibling::input")).isSelected();
                assertTrue(selected, "selected feature not selected in copied group\n--->TestCase Fail<---");
            } else {
                boolean selected = feature.findElement(By.xpath("./preceding-sibling::input")).isSelected();

                assertFalse(selected, "Unselected " + feature.getText() + " feature selected in copied group\n--->TestCase Fail<---");
            }
        }
        System.out.println("All configurations are retained in copied group\n--->TestCase Pass<---");

    }

    @Then("Validate User Group Management page table column header should contain filter option {string}")
    public void validateUserGroupManagementPageTableColumnHeaderShouldContainFilterOption(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String[] expectedHeaders = {"Group Name", "Associated Repositories", "Status"};
        List<WebElement> headersWithFilterOption = getDriver().findElements(By.xpath("//table//thead//th//div[contains(@class,'column-filter-section')]/preceding-sibling::*[2]"));
        for (int i = 0; i < headersWithFilterOption.size(); i++) {
            boolean filterOption = headersWithFilterOption.get(i).getText().equals(expectedHeaders[i]);
            assertTrue(filterOption, "Filter option Unavailable for " + headersWithFilterOption.get(i).getText() + "\n--->TestCase Pass<---");//retain button validate for enable state
            System.out.println("Filter option Available for " + headersWithFilterOption.get(i).getText() + "\n--->TestCase Pass<---");
        }
    }

    @Then("Validate dropdown filter dialog window should be displayed {string}")
    public void validateDropdownFilterDialogWindowShouldBeDisplayed(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> filterDialogWindow = getDriver().findElements(By.xpath("//p-columnfilterformelement//p-select"));
        assertEquals(filterDialogWindow.size(), 1, "dropdown filter dialog window not available\n--->TestCase Fail<---");
        assertTrue(filterDialogWindow.get(0).isDisplayed(), "dropdown filter dialog window not displayed\n--->TestCase Fail<---");
        System.out.println("Filter Dropdown is Displayed\n--->TestCase Pass<---");
    }

    @Then("Validate status filter dropdown should be listed properly {string}")
    public void validateStatusFilterDropdownShouldBeListedProperly(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        String[] items = {"Active", "Inactive"};
        List<String> expectedList = new ArrayList<>(List.of(items));
        List<String> actualList = new ArrayList<>();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//p-select")).click();
        List<WebElement> list = getDriver().findElements(By.xpath("//p-selectitem"));
        for (WebElement options : list) {
            actualList.add(options.getText());
        }
        System.out.println("Displayed List - " + actualList);
        assertEquals(actualList, expectedList, "dropdown filter list not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown filter list shown properly\n--->TestCase Pass<---");

    }

    @Then("Validate user should able to remove the selected filter option by remove icon {string}")
    public void validateUserShouldAbleToRemoveTheSelectedFilterOptionByRemoveIcon(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//p-selectitem[.='Active']")).click();
        sleep(1500);
        String dropdownField = getDriver().findElement(By.xpath("//p-columnfilterformelement//p-select")).getText();
        assertEquals(dropdownField, "Active", "Selected option not shown\n--->TestCase Fail<---");
        getDriver().findElement(By.cssSelector(".p-select-clear-icon")).click();
        sleep(1500);
        dropdownField = getDriver().findElement(By.xpath("//p-columnfilterformelement//p-select")).getText();
        assertEquals(dropdownField, "Select Status", "Selected option not removed\n--->TestCase Fail<---");
        System.out.println("Selected option is Removed Properly\n--->TestCase Pass<---");
    }

    @Then("Validate table listed based on status column filter {string}")
    public void validateTableListedBasedOnStatusColumnFilter(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> filterList = new ArrayList<>();

        getDriver().findElement(By.xpath("//th//span[text()='Status']/following-sibling::div")).click();
        sleep();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//p-select")).click();
        sleep();
        getDriver().findElement(By.xpath("//p-selectitem[.='Active']")).click();
        sleep(3000);
        List<WebElement> groups = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
        for (WebElement repository : groups) {
            filterList.add(repository.getText());
        }
        System.out.println("Expected active group list - " + UserGroupSteps.activeGroupName);
        System.out.println("Actual active group list - " + filterList);
        assertEquals(filterList, UserGroupSteps.activeGroupName, "Filter not applied\n--->TestCase Fail<---");
        System.out.println("Filter applied properly\n--->TestCase Pass<---");
        sleep();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//p-select")).click();
        sleep();
        getDriver().findElement(By.xpath("//p-selectitem[.='Inactive']")).click();
        sleep(3000);
        filterList = new ArrayList<>();
        groups = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
        for (WebElement repository : groups) {
            filterList.add(repository.getText());
        }
        System.out.println("Expected Inactive group list - " + UserGroupSteps.inactiveGroupName);
        System.out.println("Actual Inactive group list - " + filterList);
        assertEquals(filterList, UserGroupSteps.inactiveGroupName, "Filter not applied\n--->TestCase Fail<---");
        System.out.println("Filter applied properly\n--->TestCase Pass<---");
    }

    @Then("Validate input field dialog window should be displayed {string}")
    public void validateInputFieldDialogWindowShouldBeDisplayed(String testCase) {
        sleep();

        By xpath = By.xpath("//p-columnfilterformelement//input");
        waitUntilVisible(xpath);
        List<WebElement> filterDialogWindow = getDriver().findElements(xpath);
        boolean filterDropdown = filterDialogWindow.size() == 1;
        assertTrue(filterDropdown, "Input field dialog window not available\n--->TestCase Fail<---");
        assertTrue(filterDialogWindow.get(0).isDisplayed(), "Input field dialog window not displayed\n--->TestCase Fail<---");
        System.out.println("Input field is Displayed\n--->TestCase Pass<---");
    }

    @Then("Validate user should able to remove the typed text in group name filter input field by remove icon {string}")
    public void validateUserShouldAbleToRemoveTheTypedTextInGroupNameFilterInputFieldByRemoveIcon(String testCase) {
        sleep();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).sendKeys("test");
        sleep(1500);
        String inputField = getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).getAttribute("value");
        assertEquals(inputField, "test", "Typed text not shown\n--->TestCase Fail<---");
        getDriver().findElement(By.cssSelector(".input-clear")).click();
        sleep(1500);
        inputField = getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).getAttribute("value");
        assert inputField != null;
        assertTrue(inputField.isEmpty(), "Typed text not removed\n--->TestCase Fail<---");
        System.out.println("Typed text is Removed Properly\n--->TestCase Pass<---");
    }

    @Then("Validate table listed based on Group name column filter {string}")
    public void validateTableListedBasedOnGroupNameColumnFilter(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        getDriver().findElement(By.xpath("//th//span[text()='Group Name']/following-sibling::div")).click();
        sleep();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//input")).sendKeys("test");
        sleep(3000);
        List<WebElement> groups = getDriver().findElements(By.xpath("//td[2]//a//span[text()]"));
        for (WebElement group : groups) {
            assertTrue(group.getText().contains("test"), "Search Result not based on filter\n--->TestCase Fail<---");
        }
        System.out.println("Search Result based on filter properly shown\n--->TestCase Pass<---");

    }

    @Then("Validate multi select dropdown filter dialog window should be displayed {string}")
    public void validateMultiSelectDropdownFilterDialogWindowShouldBeDisplayed(String testCase) {
        sleep();
        waitUntilVisible(By.xpath("//p-columnfilterformelement//p-multiselect"));
        List<WebElement> filterDialogWindow = getDriver().findElements(By.xpath("//p-columnfilterformelement//p-multiselect"));
        assertEquals(filterDialogWindow.size(), 1, "dropdown filter dialog window not available\n--->TestCase Fail<---");
        assertTrue(filterDialogWindow.get(0).isDisplayed(), "dropdown filter dialog window not displayed\n--->TestCase Fail<---");
        System.out.println("Filter Dropdown is Displayed\n--->TestCase Pass<---");
    }

    @Then("Validate Associated Repositories filter dropdown should be listed properly {string}")
    public void validateAssociatedRepositoriesFilterDropdownShouldBeListedProperly(String testCase) {
       sleep();
        List<String> actualList = new ArrayList<>();
        getDriver().findElement(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        List<WebElement> list = getDriver().findElements(By.xpath("//p-multiselect-item"));
        for (WebElement options : list) {
            actualList.add(options.getText());
        }
        System.out.println("Displayed List - " + actualList);
        List<String> expectedList = new ArrayList<>(UserGroupSteps.associatedRepositories);
        sort(actualList);
        sort(expectedList);
        assertEquals(actualList, expectedList, "dropdown filter list not shown properly\n--->TestCase Fail<---");
        System.out.println("Dropdown filter list shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate user should able to select multiple repositories in dropdown {string} {string} {string}")
    public void validateUserShouldAbleToSelectMultipleRepositoriesInDropdown(String repo1, String repo2, String testCase) {
        getDriver().findElement(By.xpath("//p-multiselect-item//span[text()='" + repo1 + "']")).click();
        getDriver().findElement(By.xpath("//p-multiselect-item//span[text()='" + repo2 + "']")).click();
        sleep(2000);
        List<WebElement> associatedRepositoriesColumn = getDriver().findElements(By.xpath("//td[3]"));// Associated Repositories column
        for (WebElement column : associatedRepositoriesColumn) {
            List<String> actualList = new ArrayList<>();
            List<WebElement> moreLink = column.findElements(By.xpath(".//a[normalize-space(text())='+1 more']"));
            if (moreLink.size() == 1) {
                column.findElement(By.xpath(".//a[normalize-space(text())='+1 more']")).click();
                sleep();
                List<WebElement> listOfRepositories = getDriver().findElements(By.xpath("//ngb-modal-window//li//span[text()]"));
                for (WebElement repo : listOfRepositories) {
                    actualList.add(repo.getText());
                }
                getDriver().findElement(By.xpath("//ngb-modal-window//span[normalize-space(text())='Close']")).click();
                sleep();
            } else {
                String associatedRepository = column.getText().trim();
                actualList.add(associatedRepository);
            }
            boolean expect = (actualList.contains(repo1) && actualList.contains(repo2)) || actualList.contains(repo1) || actualList.contains(repo2);
            assertTrue(expect, "Filter not Applied properly\n--->TestCase Fail<---");
        }
        System.out.println("Filter Applied properly\n--->TestCase Pass<---");
    }

    @Then("Validate table listed should based on associated repositories filter applied {string} {string} {string}")
    public void validateTableListedShouldBasedOnAssociatedRepositoriesFilterApplied(String repo1, String repo2, String testCase) {
        sleep();
        waitUntilVisible(By.xpath("//p-columnfilterformelement//p-multiselect")).click();
        getDriver().findElement(By.xpath("//p-multiselect-item//span[text()='" + repo1 + "']")).click();
        sleep(4000);
        List<WebElement> groups = getDriver().findElements(By.xpath("//td[2]//span/a/span"));
        List<String> actualList = new ArrayList<>();
        for (WebElement group : groups) {
            actualList.add(group.getText());
        }
        assertEquals(actualList, UserGroupSteps.repoGroupMap.get(repo1), "Associated Repositories column Filter not Working\n--->TestCase Fail<---");

        getDriver().findElement(By.xpath("//p-multiselect-item//span[text()='" + repo1 + "']")).click();
        getDriver().findElement(By.xpath("//p-multiselect-item//span[text()='" + repo2 + "']")).click();
        sleep(4000);
        groups = getDriver().findElements(By.xpath("//td[2]//span/a/span"));
        actualList = new ArrayList<>();
        for (WebElement group : groups) {
            actualList.add(group.getText());
        }
        assertEquals(actualList, UserGroupSteps.repoGroupMap.get(repo2), "Associated Repositories column Filter not Working\n--->TestCase Fail<---");


        getDriver().findElement(By.cssSelector(".p-multiselect-clear-icon")).click();//remove icon
        sleep(4000);
        groups = getDriver().findElements(By.xpath("//td[2]//span/a/span"));
        actualList = new ArrayList<>();
        for (WebElement group : groups) {
            actualList.add(group.getText());
        }
        assertEquals(actualList, UserGroupSteps.groupName, "Filter not removed and all groups are not listed\n--->TestCase Fail<---");

        System.out.println("Associated Repositories column Filter Working properly\n--->TestCase Pass<---");
    }

    @Then("Validate user group dropdown should listed properly in create access control profile {string}")
    public void validateUserGroupDropdownShouldListedProperlyInCreateAccessControlProfile(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        accessControlProfilePage().openUserGroupsDropdown();
        sleep();
        List<String> actualList = accessControlProfilePage().getUserGroupDropdownItems();
        assertEquals(actualList, UserGroupSteps.activeGroupName, "Dropdown not Listed properly\n--->TestCase Fail<---");

        System.out.println("Dropdown Listed properly\n--->TestCase Pass<---");
    }

    @Then("Validate Associated repository should be shown when user group selected in user groups dropdown in create access control profile page {string} {string} {string}")
    public void validateAssociatedRepositoryShouldBeShownWhenUserGroupSelectedInUserGroupsDropdownInCreateAccessControlProfilePage(String expectedRepository, String expectedGroup, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        accessControlProfilePage().openUserGroupsDropdown();
        accessControlProfilePage().selectUserGroup("testUserGroup");
        accessControlProfilePage().openUserGroupsDropdown();
        List<WebElement> rows = accessControlProfilePage().getAssociatedRepositoryRows();
        int count = rows.size();
        assertEquals(count, 1, "Associated Repositories table not shown properly");
        String repositoryName = accessControlProfilePage().getRepositoryNameFromRow(rows.get(0));
        String groupName = accessControlProfilePage().getGroupNameFromRow(rows.get(0));
        boolean result = repositoryName.equals(expectedRepository) && groupName.equals(expectedGroup);
        assertTrue(result, "Associated Repository not shown\n--->TestCase Fail<---");
        System.out.println("Associated Repository shown properly\n--->TestCase Pass<---");
    }

    @Then("Validate Associated repository should be updated in Edit Access Control Profile page {string} {string} {string}")
    public void validateAssociatedRepositoryShouldBeUpdatedInEditAccessControlProfilePage(String expectedRepository, String expectedGroup, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<WebElement> rows = accessControlProfilePage().getAssociatedRepositoryRows();
        int count = rows.size();
        assertEquals(count, 1, "Associated Repositories table not shown properly");
        String repositoryName = accessControlProfilePage().getRepositoryNameFromRow(rows.get(0));
        String groupName = accessControlProfilePage().getGroupNameFromRow(rows.get(0));
        boolean result = repositoryName.equals(expectedRepository) && groupName.equals(expectedGroup);
        assertTrue(result, "Associated Repository not Updated\n--->TestCase Fail<---");
        System.out.println("Associated Repository Updated properly\n--->TestCase Pass<---");
    }

    @Then("Validate user group dropdown should listed properly in Add Repository page {string}")
    public void validateUserGroupDropdownShouldListedProperlyInAddRepositoryPage(String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        addRepositoryPage().scrollToUserGroupsDropdown();
        addRepositoryPage().openUserGroupsDropdown();
        List<String> actualList = addRepositoryPage().getUserGroupDropdownItems();
        sort(actualList);
        sort(UserGroupSteps.activeGroupName);
        assertEquals(actualList, UserGroupSteps.activeGroupName, "Dropdown not Listed properly\n--->TestCase Fail<---");

        System.out.println("Dropdown Listed properly\n--->TestCase Pass<---");
    }

    @Then("Validate In Access Permission page user group should shown which is associated with that repository {string} {string}")
    public void validateInAccessPermissionPageUserGroupShouldShownWhichIsAssociatedWithThatRepository(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        accessPermissionPage().selectRepositoryBrowserFirstNode();
        sleep(3000);
        accessPermissionPage().openUserAndUserGroupDropdown();
        List<String> groups = accessPermissionPage().getUserGroupsFromDropdown();
        assertTrue(groups.contains(groupName), "User Group not listed in Access Permission\n--->TestCase Fail<---");
        System.out.println("User Group listed in Access Permission\n--->TestCase Pass<---");

    }

    @Then("Validate In Access Permission page user group should not shown which is Unassociated with that repository {string} {string}")
    public void validateInAccessPermissionPageUserGroupShouldNotShownWhichIsUnassociatedWithThatRepository(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        accessPermissionPage().selectRepositoryBrowserFirstNode();
        sleep();
        accessPermissionPage().openUserAndUserGroupDropdown();
        List<String> groups = accessPermissionPage().getUserGroupsFromDropdown();
        assertFalse(groups.contains(groupName), "User Group listed in Access Permission\n--->TestCase Fail<---");
        System.out.println("User Group not listed in Access Permission\n--->TestCase Pass<---");
    }

    @Then("Validate if user group should removed if already its assigned to any artifact {string} {string}")
    public void validateIfUserGroupShouldRemovedIfAlreadyItsAssignedToAnyArtifact(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> groups = accessPermissionPage().getAssignedNamesInTable();
        assertFalse(groups.contains(groupName), "User Group listed in Access Permission\n--->TestCase Fail<---");
        System.out.println("User Group not listed in Access Permission\n--->TestCase Pass<---");
    }

    @Then("Validate user group should listed in User Group Membership dropdown {string} {string}")
    public void validateUserGroupShouldListedInUserGroupMembershipDropdown(String groupName, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        portalAddUserPage().openUserGroupMembershipDropdown();
        List<String> groups = portalAddUserPage().getUserGroupMembershipItems();
        assertTrue(groups.contains(groupName), "User Group not listed in Add User page\n--->TestCase Fail<---");
        System.out.println("User Group listed in Add User page\n--->TestCase Pass<---");
    }

    @Then("Validate associated repository and group should be shown my profile page {string} {string}")
    public void validateAssociatedRepositoryAndGroupShouldBeShownMyProfilePage(String associatedGroup, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        //List store what are all group associated to the user
        List<String> userAssociatedGroups = new ArrayList<>(List.of(associatedGroup.split(",")));

        // Get Repositories list based on Group
        Set<String> repoSet = new LinkedHashSet<>();
        for (String userAssociatedGroup : userAssociatedGroups) {
            repoSet.addAll(UserGroupSteps.groupRepoMap.get(userAssociatedGroup));
        }
        System.out.println("Expected Repositories - " + repoSet);

        //Validating Associated Repositories is Listed
        List<String> repositoriesShown = myProfilePage().getAssociatedRepositoryNames();
        List<String> expectedList = new ArrayList<>(repoSet);
        sort(expectedList);
        sort(repositoriesShown);
        assertEquals(repositoriesShown, expectedList, "Unassociated Repositories Shown\n--->TestCase Fail<---");
        System.out.println("Associated Repositories Shown Properly\n--->TestCase Pass<---");


        for (String repositoryShown : repositoriesShown) {
            List<String> associatedGroups = myProfilePage().getAssociatedGroupsForRepository(repositoryShown);
            for (String nameOfGroup : associatedGroups) {
                boolean b = UserGroupSteps.repoGroupMap.get(repositoryShown).contains(nameOfGroup) && userAssociatedGroups.contains(nameOfGroup);
                assertTrue(b, "User Group not listed in My Profile page\n--->TestCase Fail<---");
                System.out.println("User Group listed in My Profile page\n--->TestCase Pass<---");
            }
        }
    }

    @Then("Validate associated repository still shown and group section should be shown none in my profile page {string} {string}")
    public void validateAssociatedRepositoryStillShownAndGroupSectionShouldBeShownNoneInMyProfilePage(String associatedGroup, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        //List store what are all group associated to the user
        List<String> userAssociatedGroups = new ArrayList<>(List.of(associatedGroup.split(",")));

        System.out.println("Expected Repositories - " + UserGroupSteps.associatedRepositories);

        //Validating Associated Repositories is Listed
        List<String> repositoriesShown = myProfilePage().getAssociatedRepositoryNames();
        List<String> expectedList = new ArrayList<>(UserGroupSteps.associatedRepositories);
        sort(expectedList);
        sort(repositoriesShown);
        assertEquals(repositoriesShown, expectedList, "Unassociated Repositories Shown\n--->TestCase Fail<---");
        System.out.println("Associated Repositories Shown Properly\n--->TestCase Pass<---");

        List<String> strings = UserGroupSteps.groupRepoMap.get(associatedGroup);
        for (String repositoryShown : strings) {
            List<String> associatedGroups = myProfilePage().getAssociatedGroupsForRepository(repositoryShown);
            for (String nameOfGroup : associatedGroups) {
                boolean b = UserGroupSteps.repoGroupMap.get(repositoryShown).contains(nameOfGroup) && userAssociatedGroups.contains(nameOfGroup);
                assertTrue(b, "User Group not listed in My Profile page\n--->TestCase Fail<---");
                System.out.println("User Group listed in My Profile page based in repository access\n--->TestCase Pass<---");
            }
        }

    }

    @Then("Validate User should not listed in user list in Repository level {string} {string}")
    public void validateUserShouldNotListedInUserListInRepositoryLevel(String UserMail, String testCase) {
        waitForCommonLoader();
        System.out.println(testCase);
        List<String> usersMail = repositoryPage().getRepositoryUserEmailsFromTable();
        System.out.println(usersMail);
        assertFalse(usersMail.contains(UserMail), "User is listed in table\n--->TestCase Fail<---");
        System.out.println("User is removed from repository users table\n--->TestCase Pass<---");
    }

}






