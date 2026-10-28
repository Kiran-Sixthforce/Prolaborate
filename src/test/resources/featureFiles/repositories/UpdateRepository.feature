#Author: Saravanan
@Repository
Feature: Update Repository Scenarios

  Background:
    Given Login as "Admin"

  @TC01 @TC02
  Scenario: Check the visibility of the Edit option to Admin and Non-Admin User

    Then "Edit" button should be visible

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    Then "Edit" button should not be visible

  @TC03 @TC04 @TC05
  Scenario: Check if the user can update the name and alias name of repository and proper message showed after edit and save

    And  User click Edit on action column of "Test Repository" Repository
    And  User enter "Update" into "Repository Name *"
    And  User enter "UpdateAlias" into "Alias Name *"
    And  User enter "password" into "Password"
    And  User click "Save" button
    Then PB Alert message "Update repository details updated successfully!" should be displayed
    And  User click Edit on action column of "Update" Repository
    Then Validate the entered data should be retained in the Add repository page:
      | Repository Name * | Update      |
      | Alias Name *      | updatealias |

  @TC06 @TC10
  Scenario: Check if the user can update the description and status of the repository

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User enter "Reading books every day is a simple habit that can change your life for the better." into "Description"
    And  User click "Save" button
    And  Close Configure window
    And  User click Edit on action column of "Demo Repository" Repository
    And  User enter "Test" into "Description"
    And  User disable the "Status" toggle
    And  User enter "password" into "Password"
    And  User click "Save" button
    Then Status should be displayed Inactive in table for repository "Demo Repository"
    And  User click Edit on action column of "Demo Repository" Repository
    Then Validate the entered data should be retained in the Add repository page:
      | Description | Test |

  @TC11
  Scenario: TC11 Check if the proper error message is shown when incorrect PCS details are updated

    And  User click Edit on action column of "Test Repository" Repository
    And  Create Repository with:
      | Repository Name |           |
      | Model Name      | ea_d      |
      | Protocol        | https     |
      | Server          | localhosts|
      | Port            | 1806      |
      | Model Security  |           |
      | UserID          |           |
      | Password        |           |
    And  User click "Save" button
    Then PB Alert message "Invalid Pro Cloud Server details! Please check the details in the Application Server" should be displayed

  @TC13
  Scenario: TC13 Check if proper error message is shown when we edit and disable the modal security while modal requires it

    And  User click Edit on action column of "Test Repository" Repository
    And  Create Repository with:
      | Model Security  | Disabled |
    And  User click "Save" button
    Then PB Alert message "Security has been enabled in the EA repository. Toggle 'Model Security' and provide valid credentials." should be displayed


  @TC15
  Scenario: TC15 Check if the proper error message is shown when incorrect EA user login is updated

    And  User click Edit on action column of "Test Repository" Repository
    And  Create Repository with:
      | UserID          | admins |
      | Password        | test   |
    And  User click "Save" button
    Then PB Alert message "Invalid User ID or Password. Please enter valid credentials and try again." should be displayed

  @TC18
  Scenario: TC18 Check if the user is unable to update the alias name with the same alias name is declared in another repository.

    And  User click Edit on action column of "Test Repository" Repository
    And  User enter "testrepository2" into "Alias Name *"
    And  User click "Save" button
    Then Proper Error Message "Alias Name already exists" Appears for "Alias Name"


  @TC19
  Scenario: TC19 Check if the edit option is not visible to the user when administrative access is given in user group level

    When User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Give Admin access to group
    And  Give Repository "Test Repository" access to group
    And  Add user in group "Registered User"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click prolaborate header
    Then "Edit" button should not be visible




