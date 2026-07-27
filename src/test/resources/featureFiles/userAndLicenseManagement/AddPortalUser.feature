#Author: kirankumar

@AddPortalUser
Feature: Users in UserManagement TestCases

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Add system user and check whether the user is added properly or not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		Then Added User should be available in Table

  @TC02
  Scenario: TC02 Add System User by assigning the particular repository and check whether the repository is assigned properly or not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Added User should be available in Table

  @TC11
  Scenario: TC11 Add System User by enable Admin option and check whether the user has admin privilege or not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
		And  User click "Skip for now" link
		And  User click "Add Repository" button
		And  Create Repository with:
			| Repository Name | Demo Repository |
			| Model Name      | ea_db           |
			| Protocol        | http            |
			| Server          | localhost       |
			| Port            | 1804            |
			| Model Security  | Enabled         |
			| UserID          | admin           |
			| Password        | password        |
		And  User click "Save" button
		And  Close Configure window
		And  User open "Demo Repository" Repository in Repositories page
    And  User click on burger menu
		Then User should have all repository menu access

  @TC12
  Scenario: TC12 Add System User by disable "Admin" option and check whether the user has admin privilege or not

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
	  Then User should not get all admin access in menu

  @TC13 @TC15
  Scenario: TC13 Add system user as a Active user and check whether the added user is in active state or not

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
		Then Status should be displayed Active in table for user "test user"
    And  Sign out the user
		And  Login as "testuser@mail.com"
		Then Set Password window should be shown

  @TC14 @TC16
  Scenario: TC14 Add system user as a "Inactive" user and check whether the added user is in Inactive state or not
    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
		And  User disable the "User Status" toggle
    And  User click "Save" button
		Then Status should be displayed Inactive in table for user "test user"
		And  Sign out the user
		And  Login as "testuser@mail.com"
    Then Error message should be displayed for trying login inactive user

  @TC17 @TC18
  Scenario: Check whether added user get repository and group access based on repository membership chose

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Associated repositories should be listed in repository page "Test Repository,Test Repository2"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		Then User should have all repository menu access

  @TC20 @TC19
  Scenario: TC19 Add Aduser in portal level and check whether the user is added properly or not and TC20 Check whether success message is shown properly when adding users

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
		Then PB Alert message "Active Directory user added successfully!" should be displayed
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then Users page table should contain added user "Autotest user"

  @TC21
  Scenario: TC21 Check whether user can able to assign access profile while adding

		When User open repository
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User click "Add Active Directory User" button
		And  Select the active directory domain
		And  Select AD user with AccessProfile "TestACP"
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click RepositoryMembership edit icon of "Autotest user" User
		Then Validate assigned group should be displayed in dropdown field of respective repository in repository membership window "Test Repository,Test Repository2" "Administrators" "TC21 Check whether user can able to assign access profile while adding"
