#Author: kiran

Feature: Default Dashboard Access

	Background:
		Given Login as "Admin"

	@TC01
	Scenario: Verify that the user sees the default dashboard of the repository they are associated with

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser1@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "Prolaborate - Start Here"

	@TC02
	Scenario: Verify that the group assigned dashboard is displayed when the user is associated with a single group

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard1"
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  Select Default Dashboard "testDashboard1"
		And  Add user in group "test user1"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser1@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard1"

	@TC03
	Scenario: Verify that the dashboard of the first added group is displayed when the user belongs to multiple groups

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard2"
		And  User create dashboard "testDashboard3"
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup2" into "Name *"
		And  Select Default Dashboard "testDashboard2"
		And  Add user in group "test user2"
		And  User click "Save" button
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup3" into "Name *"
		And  Select Default Dashboard "testDashboard3"
		And  Add user in group "test user2"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser2@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard2"

	@TC04
	Scenario: Verify that a dashboard assigned directly to the user is displayed on login

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard4"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click on "Add User"
		And  User enter the user credentials userNo 3
		And  Select Default Dashboard "testDashboard4"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser3@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard4"

	@TC05
	Scenario: Verify that updating the user’s dashboard changes the dashboard shown on login

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard5"
		And  User create dashboard "testDashboard6"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click on "Add User"
		And  User enter the user credentials userNo 4
		And  Select Default Dashboard "testDashboard5"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser4@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard5"
		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "test user4" User
		And  Select Default Dashboard "testDashboard6"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser4@mail.com"
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard6"

	@TC06
	Scenario: Verify system behavior when no group is assigned

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 5
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard7"
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup4" into "Name *"
		And  Select Default Dashboard "testDashboard7"
		And  Add user in group "test user5"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser5@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard7"
		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click Edit on action column of "testUserGroup4" Group
		And  Remove user from group "test user5"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser5@mail.com"
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "Prolaborate - Start Here"

	@TC07
	Scenario: Verify that the dashboard marked as Make Default by the user is displayed on login

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard8"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 6
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser6@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard8" name
		And  User click "Make Default" link
		And  Sign out the user
		And  Login as "testuser6@mail.com"
		Then User should redirected to default dashboard page "testDashboard8"

	@TC08
	Scenario: Verify dashboard priority order: User > Group > Repository

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User create dashboard "testDashboard9"
		And  User create dashboard "testDashboard10"
		And  User create dashboard "testDashboard11"
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup5" into "Name *"
		And  Select Default Dashboard "testDashboard10"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 7
		And  Select Default Dashboard "testDashboard11"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click Edit on action column of "testUserGroup5" Group
		And  Add user in group "test user7"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser7@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then User should redirected to default dashboard page "testDashboard11"
