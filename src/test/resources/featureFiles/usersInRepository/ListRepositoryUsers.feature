#Author: kirankumar
@List_Repository_Users
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"

	@TC01 @TC02 @TC03 @TC04 @TC08 @TC09
  Scenario: Validating Registered and Admin user Listed Properly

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
		And  User disable the "User Status" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate user is listed with name "test user1", email "testuser1@mail.com", type "Prolaborate Admin" and status "Active"
		Then Validate user is listed with name "test user2", email "testuser2@mail.com", type "Registered User" and status "Inactive"

  @TC05
  Scenario: TC05 Check if the Type shows Active Directory User for the AD user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Validate user is listed with name "Autotest user", email "autotestuser@mail.com", type "Active Directory User" and status "Active"

  @TC06
  Scenario: TC06 Check if the Type shows Active Directory Group User when the AD group user is added

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
		And  Login as "AD groupuser"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Validate user is listed with name "Autotest groupuser", email "autotestgroupuser@mail.com", type "Active Directory Group User" and status "Active"

  @TC07
  Scenario: TC07 Check if the Type shows Identity User if the SSO user is added

    When User open repository
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Validate user is listed with name "kiran kumar", email "kiran.elangovan@6thforce.com", type "Identity Provider User" and status "Active"

