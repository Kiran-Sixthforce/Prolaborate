#Author: Saravanan
@Repository
Feature: Copy Repository Scenarios

  Background:
    Given Login as "Admin"

  @TC01 @TC02
  Scenario: Check the visibility of Copy option to Admin and Non Admin users

    When User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Make Default |
      | Menu         |
      | Copy         |
      | Delete       |
      | Copy Repo ID |
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Make Default |
      | Menu         |
      | Copy Repo ID |


@TC03 @TC04 @TC05 @TC06 @TC07 @TC08
Scenario: Validate that the Copy Repository form retains all repository information, Pro Cloud server details, and Model Security information, appends “Copy” to the Repository Name and Alias Name, displays a proper message after copying and saving the repository,
          and navigates to the Sections page when clicking Manual Configuration in the copy success modal dialog.

  When User click More on action column of "Test Repository" Repository
  And  User click "Copy" link
  Then Validate the entered data should be retained in the Add repository page:
    | Repository Name *        | Test Repository-Copy |
    | Alias Name *             | testrepository-copy  |
    | Description              |                      |
    | Status                   | Active               |
    | Versions Explorer        | Disable              |
    | Model Name *             | ea_db                |
    | Protocol                 | http://              |
    | Server *                 | localhost            |
    | Port *                   | 1804                 |
    | Model Security           | Enabled              |
    | UserID *                 | admin                |
    | Password                 |                      |
    | Require EA Authentication| Disable              |
  And  User enter "password" into "Password"
  And  User click "Save" button
  Then Repository created success message "Repository Added Successfully" should displayed

  And  User click "Configure Manually" in model window
  Then User should be navigate to the "Sections | Prolaborate" page


  @TC09 @TC10
  Scenario: TC09 Check if the sections, Access Permissions and MDG are configured automatically when we click on Automatic config in repository copied success modal dialog
  TC10 Check if repository is copied from another repository, the user from repository copied aren't shown in copied repository except "super admin"

    When User click More on action column of "Test Repository" Repository
    And  User click "Copy" link
    And  User enter "password" into "Password"
    And  User click "Save" button
    And  User click "Configure Automatically" in model window
    Then Configuration should be configured successfully
    Then "Open Repository" button should be visible

    And  User click "Open Repository" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then All users should be listed in the Users table:
      | Registered User |
      | Super Admin     |



