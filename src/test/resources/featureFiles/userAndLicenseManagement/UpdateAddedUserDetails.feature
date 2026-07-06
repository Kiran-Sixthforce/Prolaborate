#Author: kirankumar

@UpdateAddedUserDetails
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01 @TC02
  Scenario: TC01 TC02 Update First name of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only first name to "testUpdate"
		And  User click "Save" button
		Then Validate user is listed with name "testUpdate user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC03
  Scenario: TC03 Update Last name of user and check whether it is updated properly

    When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only last name to "userUpdate"
		And  User click "Save" button
		Then Validate user is listed with name "test userUpdate", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC04 @TC05
  Scenario: TC04 TC05 Update mail of user and check whether it is updated properly

    When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only email to "testuserUpdate@mail.com"
		And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuserUpdate@mail.com", type "Registered User" and status "Active"

  @TC06
  Scenario: TC06 Update status of user and check whether it is updated properly

    When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User disable the "User Status" toggle
		And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuser@mail.com", type "Registered User" and status "Inactive"

  @TC07
  Scenario: TC07 Check if the user can edit the non-editable fields

    When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User click "Add Active Directory User" button
		And  Select AD user
		And  User click "Add Users" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Autotest user" User
		Then User should not able to edit the name and email

  @TC08
  Scenario: TC08 Update role of user and check whether it is updated properly

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User enable the "Make Super Admin" toggle
		And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuser@mail.com", type "Prolaborate Admin" and status "Active"

  @TC09
  Scenario: TC09 Update temporary password of user and check whether it is updated properly

    When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User performs browser action Refresh
		And  User click More on action column of "test user" User
		And  User click "Set Temporary Password" button
		And  User enter "Welcome@4321" into "Password *"
		And  User enter "Welcome@4321" into "Confirm Password *"
    And  User click on "Set" in model window
		Then PB Alert message "Password updated successfully!" should be displayed
    And  Sign out the user
    Then Validate the user can able to login by temporary password "Welcome@4321"
