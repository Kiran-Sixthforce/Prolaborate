#Author: kirankumar
@AddRepositoryUser
Feature: Users in Repository - Add Repository User

	Background:
		Given Login as "Admin"

	@TC01
	Scenario: TC01 Check if the user is added successfully when we enter the valid user credential
		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  Select User Group Membership "Administrators"
		And  Select Default Dashboard "Prolaborate - Start Here"
		And  User click "Save" button
		Then Added User should be available in Table
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		Then Added User should be available in Table

	@TC02
	Scenario: TC02 Check if the user is successfully added if there is no default group is selected
		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  Select User Group Membership "Administrators"
		And  Select Default Dashboard "Prolaborate - Start Here"
		And  User click "Save" button
		Then Added User should be available in Table

	@TC03
	Scenario: TC03 Check if the user is added when there is no default dashboard is chose

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		Then Added User should be available in Table

	@TC05
	Scenario:TC05 Check if the user is not allowed added with the existing Active users email ID

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials
		Then Validation error message should be displayed under the email field "Unable to save the changes as the Email already exists! Please try a different email" "TC06 Check if the warning message is shown when email entered is similar to that of user in another repository"
		And  User click "Save" button
		Then User should not able to save "TC05 Check if the user is not allowed added with the existing Active users email ID"

	@TC06 @TC07
	Scenario: TC06 Check if the warning message is shown when email entered is similar to that of user in another repository,

		When User open repository
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click prolaborate header
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		Then Warning PopUp window should displayed for user is already exist in Prolaborate
		And  User click on "Import" in model window
		Then Added User should be available in Table

	@TC08 @TC17
	Scenario: TC17 Invite user to a repository and check whether the invited user list listed in Invited collaborators list, TC08 Check if the new user is added with the email ID of Invited Collaborator

		When User open repository
		And  User select "Enterprise Architecture Model" from repository browser
		And  Invite user via email
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Invited Collaborators" button
		Then Invite user should be added in repository user invited collaborators list
		And  Sign out the user
		And  Get the invite link from mail
		And  Fill the porlaborate registration
		And  User click on Header Profile icon
		And  User click "Login as user" link
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Added user should listed in Users table "test@prolaborate.local"

	@TC09
	Scenario: TC09 Check if the added user is visible in the Access permissions menu users list

		When User open repository
		When User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User select "Enterprise Architecture Model" from repository browser
		Then User and UserGroup dropdown in access permissions page should list "test user" User

	@TC10
	Scenario: TC10 Check if the Default Group dropdown shows the list of User Groups in the Repository

		When User open repository
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  Note All the groups
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		Then User should be see active user groups in dropdown

	@TC11
	Scenario: TC11 Check if the Default Dashboard dropdown shows all the Dashboards from the Repository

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
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Author                        |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  Note the active Dashboards name in Dashboards page of "Test Repository"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User open Default Dashboard dropdown
		Then User should be see all dashboards in dashboard list dropdown

	@TC12
	Scenario: TC12 Check if the add user cannot be done by leaving the mandatory fields empty

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  Select User Group Membership "Administrators"
		And  Select Default Dashboard "Prolaborate - Start Here"
		And  User click "Save" button
		Then Mandatory fields error message should displayed

	@TC13
	Scenario: TC13 Check if the user cannot be added when the email is specified without domain

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the email without specified domain
		And  User click "Save" button
		Then Email field error message should displayed for without domain

	@TC14
	Scenario: TC14 Check if the inactive Dashboards in the repository are not shown in default dashboard dropdown

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User disable the "Dashboard Status" toggle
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
		And  User click on the "Dashboards" option under Repository Configuration
		And  Note the active Dashboards name in Dashboards page of "Test Repository"
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User open Default Dashboard dropdown
		Then User should be see all dashboards in dashboard list dropdown

	@TC15
	Scenario: TC15 Check if the inactive user group is listed in the Default Group dropdown

		When User open repository
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click "Add User Group" button
		And  User click "Add New User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  Note Active the groups
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		Then User should be see active user groups in dropdown

	@TC16
	Scenario: TC16 Check if the added user is visible in the create Review -Add Contributors tab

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
		And  User navigate to create Review -Add Contributors tab
		Then User should be see added user in Add Contributors tab

