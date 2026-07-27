#Author: kirankumar

@DeletePortalUser
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Delete the user from portal user management and check whether it is fully deleted from the Prolaborate application are not

		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  Assign Access Control Profile "TestACP"
		And  User click "Save" button
		And  User select checkbox of "test user" in table
		And  User click "Delete" button
		And  User click on "Delete Anyway" in model window
		Then Users should be removed from list in table "test user"
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Users should be removed from list in table "test user"

  @TC02
  Scenario: TC02 Delete the user from the portal user management and check if the confirmation model window occurs or not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click More on action column of "test user" User
		And  User click "Delete" button
    Then Confirmation PopUp window should be displayed for Delete user from Portal

  @TC03
  Scenario: TC03 Check if the user is removed from the Access Permissions users list

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		Then User and UserGroup dropdown in access permissions page should list "test user" User
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click More on action column of "test user" User
		And  User click "Delete" button
		And  User click on "Delete" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		Then User and UserGroup dropdown in access permissions page should not list "test user" User

  @TC04
  Scenario: TC04 Check if the user is removed from the User Group

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "test user"
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click More on action column of "test user" User
		And  User click "Delete" button
		And  User click on "Delete" in model window
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "testUserGroup" Group
		Then Edit User Group page should not list user "test user"

  @TC05
  Scenario: TC05 Check if the user is removed from the existing Review

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "demo" into "Review Name *"
		And  User create one review with added user
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click More on action column of "test user" User
		And  User click "Delete" button
		And  User click on "Delete" in model window
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
		And  Open review "demo"
		Then Added user should be removed from the existing Review

  @TC06
  Scenario: TC06 Check if we are abe to delete multiple users from the portal

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
		And  User select checkbox of "test user1" in table
		And  User select checkbox of "test user2" in table
		And  User click "Delete" button
		And  User click on "Delete Anyway" in model window
		Then Users should be removed from list in table "test user1,test user2"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Users should be removed from list in table "test user1,test user2"

  @TC07
  Scenario: TC07 Check if a admin user can delete another admin user in the portal

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
		And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
		And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser1@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then Admin user should able to delete admin user "test user2"