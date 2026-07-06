#Author: kirankumar
@DeleteRepositoryUser
Feature: Users in Repository - Delete Repository User

  Background:
    Given Login as "Admin"

  @TC01 @TC02 @TC03
  Scenario: Validating Remove From Repository user
		
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click More on action column of "testuser" User
		And  User click "Remove" link
    Then Confirmation PopUp window should be displayed for Remove user from Repository
		And  User click on "Remove" in model window
		Then User should be not listed in users table "test user"
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		Then Removed user should not listed in user and user group dropdown in access permissions page

  @TC04
  Scenario: TC04 Check if the removed users access permissions are removed

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		And  Select User in Access Permissions page "test user"
		And  User click "Add" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click More on action column of "test user" User
		And  User click "Remove" link
		And  User click on "Remove" in model window
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		Then User should not listed in access control list in access permission page "test user"

  @TC06
  Scenario: TC06 Check if the user is removed from the existing Review

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "demo" into "Review Name *"
    And  User create one review with added user
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click More on action column of "test user" User
		And  User click "Remove" button
		And  User click on "Remove" in model window
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "demo"
		Then Added user should be removed from the existing Review

  @TC07
  Scenario: TC07 Check if the user removed from a repository wont have access to that repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "Prolaborate - Start Here"
		And  Sign out the user
		And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click More on action column of "testuser" User
		And  User click "Remove" button
		And  User click on "Remove" in model window
		And  Sign out the user
		And  Login as "testuser"
		Then User should redirected to Welcome to Prolaborate Page

  @TC08
  Scenario: TC08 Check if the user removed from the Repository is still visible in the List of Prolaborate Users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click More on action column of "testuser" User
		And  User click "Remove" button
		And  User click on "Remove" in model window
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		Then Added User should be available in Table

  @TC09
  Scenario: TC09 Check if we are able to delete a user from Repository by selecting the check box

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User select checkbox of "testuser" in table
		And  User click "Remove" button
		And  User click on "Remove Anyway" in model window
		Then User should be not listed in users table "test user"

  @TC10
  Scenario: TC10 Check if we are abe to delete multiple users from the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
		And  User select checkbox of "test user1" in table
		And  User select checkbox of "test user2" in table
		And  User click "Remove" button
		And  User click on "Remove Anyway" in model window
		Then Users should be removed from list in table "test user1,test user2"

  @TC11
  Scenario: TC11 Check if a admin user can delete another admin user in the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
		And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
		And  User enter the user credentials userNo 2
    And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "test user1" User
		And  User enable the "Make Super Admin" toggle
		And  User click "Save" button
		And  User click Edit on action column of "test user2" User
		And  User enable the "Make Super Admin" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser1@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
    Then Admin user should able to delete admin user "test user2"
