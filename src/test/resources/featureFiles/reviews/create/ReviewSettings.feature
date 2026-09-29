#Author: Kirankumar
Feature: Scenarios of Review Default

	Background:
		Given Login as "Admin"

	@TC01
	Scenario: Check if the Review settings menu is accessible to the prolaborate admin user

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		When User click on burger menu
		Then Portal settings tab should be contain "Review Defaults" option

	@TC02
	Scenario: Check if the Review settings menu is not visible to the non-admin user

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		Then Portal settings tab should not contain "Review Defaults" option

	@TC03
	Scenario: Check if the Review Settings menu is not visible to the non-admin user in Administrator group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Administrators" Group
		And  Add user in group "Registered User"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		Then Portal settings tab should not contain "Review Defaults" option

	@TC04
	Scenario: Check if the user is with review feature access from user group is not shown review settings menu

		When User open repository
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "Registered User"
		And  Select the "Reviews" in Administrative Access
		And  User click "Save" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		Then Portal settings tab should not contain "Review Defaults" option

	@TC05
	Scenario: Check if the Review feature is by default enabled in the Review Settings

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
		When User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		Then "Review Defaults" Switch Button should be Enable

	@TC08
	Scenario: Check if the Basic Settings, Share & Invite, Notifications panel in the "Review Settings" get grey out when the "Review feature" is disabled

		When User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		Then Review Defaults settings should be "Enable"
		And  User Disable ReviewDefault
		Then Review Defaults settings should be "Disable"

	@TC09
	Scenario: Check if the "Approval Dates" toggle is OFF in create review page when the "Approval process starts separately" option is disabled in the Review Settings

		When User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		And  User disable the "Approval process starts separately" toggle
		And  User click "Save" button
		And  User click prolaborate header
		And  User open "Test Repository" Repository in Repositories page
		And  User click top menu "Reviews"
		And  User click "Create Review" button
		Then "Review and Approval process start on different dates" toggle should be disabled

	@TC10
	Scenario: Check if the "Approval Dates" toggle on existing Review don't show any changes when the "Approval Process Starts Separately" toggle is set ON/Off

		When User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		And  User enable the "Approval process starts separately" toggle
		And  User click "Save" button
		And  User click prolaborate header
		And  User open "Test Repository" Repository in Repositories page
		And  User click top menu "Reviews"
		And  User open actions for review "Test"
		And  User click "Edit" button
		Then "Review and Approval process start on different dates" toggle should be disabled

	@TC11
	Scenario: Check if the "Archive Reviews when Closed" toggle is by default set to OFF in the "Review Settings"

		When User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		Then "Archive Reviews when Closed" toggle should be disabled

	@TC14 @TC15
	Scenario: Check if the "Invite Contributors" toggle on create review  is enabled when the "Invite Users" option is enabled in the Review Settings

		And  User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		Then "Allow Review participants to invite others" toggle should be enable

		And  User click prolaborate header
		And  User open repository
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		Then "Invite" toggle should be enable
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		Then "Invite Contributors" button should be enable

		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		And  User disable the "Allow Review participants to invite others" toggle
		And  User click "Save" button

		And  User click prolaborate header
		When User open repository
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		Then "Invite" toggle should be enable
		And  User click "Next" button
		And  User click "Next" button
		Then "Invite Contributors" button should be enable
		And  User click "Cancel" button

		And  User click "Create Review" button
		Then "Invite" toggle should be disabled
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		Then "Invite Contributors" button should be disable

	@TC16	@TC17
	Scenario: Check if the "Email Notifications" toggle on create review  is enabled when the "Email Notifications" toggle is enabled in Review Settings

		And  User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		Then "Enable Email Notifications" toggle should be disabled

		And  User click prolaborate header
		And  User open repository
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		Then "Notifications" toggle should be disabled
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		And  User enable the "Enable Email Notifications" toggle
		And  User click "Save" button

		And  User click prolaborate header
		When User open repository
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		Then "Notifications" toggle should be disabled
		And  User click "Cancel" button

		And  User click "Create Review" button
		Then "Notifications" toggle should be enable

	@TC18
	Scenario: Check if the Review Defaults Learn More Links redirects to the Documentation Page

		And User click on burger menu
		And  User click on the "Review Defaults" option under Portal Settings
		And  User click "Learn More" link
		Then Validate user should navigate to appropriate page "Review Enterprise Architect Models"