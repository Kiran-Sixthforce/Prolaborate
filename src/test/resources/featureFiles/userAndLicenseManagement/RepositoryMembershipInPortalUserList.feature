#Author: kirankumar
	
@RepositoryMembershipInPortalUserList
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01 @TC02 @TC03 @TC04 @TC07 @TC09
  Scenario: Validating Repository Membership column in user and license management
		
    When User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
		And  Note active the repositories names
    And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		Then Repository membership column should be shown "TC01 Check if  Repository Membership column is available in user and license management"
		Then Repository Membership column should have Edit option for all users
		And  User click RepositoryMembership view icon of "test user" User
		Then Validate Repository Membership window should be appeared for "test user" "TC03 Check if edit option is redirect to respective model window"
		Then Validate all active repositories should be shown in Repository Membership window "TC04 Check Repository membership model window shows repository list"
		And  User click on "Close" in model window
		Then Validate the repository membership window is disappeared when click close button
