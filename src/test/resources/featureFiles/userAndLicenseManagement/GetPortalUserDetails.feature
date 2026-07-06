#Author: kirankumar
	
@GetPortalUserDetails
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: Validating the add user details in edit user page
		
    When User open repository
    And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
		Then Email ID , First Name and Last Name of the user should be visible "test" "user" "testuser@mail.com"
		Then The toggle status of "Status" in edit user page for "test user" should be "Active"
		Then The toggle status of "Manage Account Access" in edit user page for "test user" should be "Unblock"
		Then The toggle status of "Make Super Admin" in edit user page for "test user" should be "Yes"
		Then MFA Enforced toggle state label should be No
		Then The toggle status of "Require EA Authentication" in edit user page for "test user" should be "No"

  @tag2
  Scenario: Validating the add ADuser details in edit user page

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Autotest user" User
		Then User should not able to edit the name and email
		Then Email ID , First Name and Last Name of the user should be visible "Autotest" "user" "autotestuser@mail.com"

  @tag3
  Scenario: Validating the add SAMLuser details in edit user page

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "kiran kumar" User
		Then Email ID , First Name and Last Name of the user should be visible "kiran" "kumar" "kiran.elangovan@6thforce.com"