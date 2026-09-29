#Project designed by  : Kirankumar
Feature: Review Create access Check

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the Create Review option is visible to the Admin user

    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    Then "Create Review" button should be visible

  @TC02
  Scenario: TC02 Check if the create review option is visible to the user added in Administrator group

    When User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user"
    And  Give Repository "Test Repository" access to group
    And  User click "Save" button
    And  User click Edit on action column of "Administrators" Group
    And  Add user in group "test user"
    And  User click "Save" button

    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    Then "Create Review" button should be visible

  @TC03
  Scenario: TC03 Check if the Create review option is visible to the user who are given review feature access through user groups

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user"
    And  Select the "Reviews" in Administrative Access
    And  User click "Save" button

    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click top menu "Reviews"
    Then "Create Review" button should be visible

  @TC04
  Scenario: TC04 Check if the user without review feature access doesn't have Create Review option

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user"
    And  User click "Save" button

    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click top menu "Reviews"
    Then "Create Review" button should not be visible

