#Author: kirankumar
@GetRepositoryUserDetails
Feature: Users in Repository - Get Repository User Details TestCase

	Background:
		Given Login as "Admin"

	@TC01
	Scenario: TC01 Check if the dashboard chose while adding the user is visible under Default Dashboard label dashboard

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		Then Chosen dashboard should be show under default dashboard "testDashboard"

	@TC02
	Scenario: TC02 Check if the Prolaborate Start here dashboard is shown under Default Dashboard label when the user added without any default dashboard

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		Then Chosen dashboard should be show under default dashboard "Prolaborate - Start Here"

	@TC05
	Scenario: TC05 Check if the Time Zone is by default showing as (UTC) Coordinate Universal Time

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		Then Default time zone should be shown under the time zone

	@TC06 @TC07 @TC08
	Scenario: TC06 TC07 TC08 Check if the Email ID , First Name and Last Name of the user is Properly visible

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		Then Email ID , First Name and Last Name of the user should be visible "test" "user" "testuser@mail.com"