#Author: kirankumar
	
@ListAllUser
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the added registered user listed properly with email,username,type,status
		
    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC02
  Scenario: TC02 Check if the added admin user listed properly with email,username,type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
		And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuser@mail.com", type "Prolaborate Admin" and status "Active"

  @TC03
  Scenario: TC03 Check if the added ADuser listed properly with email,username,type,license type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then Validate user is listed with name "Autotest user", email "autotestuser@mail.com", type "Active Directory User" and status "Active"

  @TC04
  Scenario: TC04 Check if the added ADgroupuser listed properly with email,username,type,license type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
		And  Login as "AD groupuser"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then Validate user is listed with name "Autotest groupuser", email "autotestgroupuser@mail.com", type "Active Directory Group User" and status "Active"

  @TC05
  Scenario: TC05 Check if the added SAMLuser listed properly with email,username,type,license type,status

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then Validate user is listed with name "kiran kumar", email "kiran.elangovan@6thforce.com", type "Identity Provider User" and status "Active"

