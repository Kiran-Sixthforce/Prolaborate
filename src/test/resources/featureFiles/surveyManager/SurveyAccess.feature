@surveyManager
Feature: Survey Manager access and permissions

  @TC-SURV-N003
  Scenario: Repository user without Survey Management access sees only My Surveys

    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User open top menu "Surveys"
    Then Header panel Surveys dropdown should show actions "My Surveys"

  @TC-SURV-N004
  Scenario: Direct URL navigation to management pages without access shows Permission Denied

    Given Login as "admin@prolaborate.com"
    When  User open repository
    And   User click on burger menu
    And   User click on the "Surveys" option under Repository Configuration
    And   User open "Manage Surveys" from the Survey sidebar
    And   Copy current URL
    And   Sign out the user
    And   Login as "registereduser@mail.com"
    And   User navigate to copied URL
    Then  Permission Denied page should be displayed
    And   Sign out the user
    And   Login as "admin@prolaborate.com"
    When  User open repository
    And   User click on burger menu
    And   User click on the "Surveys" option under Repository Configuration
    And   User open "Templates" from the Survey sidebar
    And   Copy current URL
    And   Sign out the user
    And   Login as "registereduser@mail.com"
    And   User navigate to copied URL
    Then  Permission Denied page should be displayed

  @TC-SURV-N006
  Scenario: User with revoked Survey Management access sees Permission Denied

    Given Login as "admin@prolaborate.com"
    And   User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "Admin User" User
    And  User disable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User open top menu "Surveys"
    Then Header panel Surveys dropdown should show actions "My Surveys"
