#Author: KiranKumar
@UserGroupManagement
Feature: User Group Management Scenarios

	Background:
		Given Login as "Admin"

	@TC01 @TC02 @High
	Scenario: Validating User Group Management option in menu

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User enable the "Make Super Admin" toggle
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User disable the "Make Super Admin" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser1@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate portal settings tab should be contain user group management option "Check if portal level user group management module shown only for Prolaborate admin user"
		And  Sign out the user
		And  Login as "testuser2@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate portal settings tab should not contain user group management option "Check if portal level user group management module shown only for Prolaborate admin user"

	@TC03 @TC04
	Scenario: Validating breadcrumbs in User Group Management page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate user group management page should contains breadcrumbs properly "Check that there Proper breadcrumbs shown on the user group management page"
		And  User click "Portal Settings" in breadcrumbs
		Then Validate portal settings overview page should be appeared "Verify if the user is redirected to the Portal Settings page when click 'Portal Settings' link in Breadcrumbs"

	@TC05
	Scenario: Verify that 'User Group Management' appears in the menu search results

		When User click on burger menu
		Then Validate user should able to search and get User Group Management in menu "Verify that 'User Group Management' appears in the menu search results"

	@TC06 @TC07 @High
	Scenario: Validating Create User Group button

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate user group management page should contain Create User Group button "TC05 Check if 'Create User Group' button shown on the user group management page"
		And  User click "Create User Group" button
		Then Validate user should navigate to create user group page "TC06 Verify if the user is redirected to Create User Group page when click 'Create User Group' button in User group Management page"

	@TC08 @TC09
	Scenario: Validating learn more link

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate create user group page should contain learn more link "Verify the create user group page contains learn more link or not"
		And  User click "Learn More" link
		Then Validate user should navigate to appropriate page "check if learn more redirect to the appropriate website page or not"

	@TC10 @TC23
	Scenario: Verify Name Input Field in Create User Group page Accepts MultiLanguage Text Input

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "äöüandß" into "Name *"
		And  User click "Save" button
		Then PB Alert message "User Group added Successfully!" should be displayed
		Then User Group should be listed in User Group Management table "äöüandß"

	@TC11
	Scenario: Validating Group Name input Field

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User click "Save" button
		Then User Group name input field should displayed error message "Group name is required"
		And  User enter "Default" into "Name *"
		And  User click "Save" button
		Then User Group name input field should displayed error message "Unable to save the changes as the Group Name already exists!"

	@TC13
	Scenario: Check that there Proper breadcrumbs shown on the Create User Group page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate create user group page should contains breadcrumbs properly "Check that there Proper breadcrumbs shown on the Create User Group page"

#	@TC14 @TC33 @TC90 @High
#	Scenario: Verify that a user can add all types of users to a user group.
#
#		When Sign out the user
#		And  Login as "SAML User"
#		And  Sign out the user
#		And  Login as "Admin"
#		And  User click on burger menu
#		And  User click on the "User and License Management" option under Portal Settings
#		And  User click "Add User" button
#		And  User enter the user credentials
#		And  User click "Save" button
#		And  User click "Add User" button
#		And  User click on "Add Active Directory User"
#		And  Select the active directory domain
#		And  Select AD user with AccessProfile "TestACP"
#		And  User click "Add Users" button
#		And  User click "User and License Management" in breadcrumbs
#		And  User click on "Active Directory Groups"
#		And  User click "Add Group" button
#		And  Select the active directory domain
#		And  Select AD group with AccessProfile "TestACP"
#		And  User click "Add Groups" button
#		And  Sign out the user
#		And  Login as "AD groupuser"
#		And  Sign out the user
#		And  Login as "Admin"
#		And  User click on burger menu
#		And  User click on the "User Group Management" option under Portal Settings
#		And  User click "Create User Group" button
#		And  Add user in group "Autotest user"
#		And  Add user in group "Autotest groupuser"
#		And  Add user in group "kiran kumar"
#		And  Add user in group "test user"
#		And  User enter "testUserGroup" into "Name *"
#		And  User click "Save" button
#		Then User Group should be listed in User Group Management table "testUserGroup"
#		And  User click Edit on action column of "testUserGroup" Group
#		Then Validate added users should be selected "Autotest user,Autotest groupuser,test user" "Verify that a user can add all types of users to a user group."

	@TC15 @TC16 @High
	Scenario: Validating Admin access of User Group

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate user should have all repository menu access "TC15 Verify When a user group is created with admin access, check that the user in that group gets all repository access"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Revoke Admin access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "TC16 Verify If admin access Revoked to user group, the User Loses Repository Access"

	@TC17 @TC18 @TC19 @TC20 @TC21
	Scenario: Validating Select All and Clear Selection option

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate the Select All option is displayed "Check if select users in user group select all button showing properly or not"
		And  User click "Select All" button
		Then Validate all the users check box should be selected "Check if select all checkbox selected, all the users from the group are selected or not"
		Then Validate all the user check box tooltip should be shown "Remove User" "Check if select all  is selected,Tooltip is shown for All Users"
		And  User click "Clear Selection" button
		Then Validate all the users check box should be Unselected "Verify that the user click 'Clear selection' button deselected all the users in the list."
		Then Validate all the user check box tooltip should be shown "Add User" "Check if deselect all  is selected,Tooltip is shown for All Users"

	@TC22
	Scenario: Verify that the 'Save' and 'Cancel' button is present and enabled in Create User Group page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate save and cancel button should be contain create user group page "Verify that the 'Save' and 'Cancel' button is present and enabled in Create User Group page"

	@TC24 @TC25
	Scenario: Verify user is redirect to User Group Management page by clicking cancel button even after user made changes

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Cancel" button
		Then Validate Discard window should be appeared
		And  User click on "Discard" in model window
		Then Validate user should redirect to User Group Management page "Verify user is redirect to User Group Management page by clicking cancel button even after user made changes"
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Cancel" button
		And  User click on "Discard" in model window
		Then Validate user should redirect to User Group Management page "Verify user is redirect to User Group Management page by clicking cancel button even after user made changes"

	@TC26 @TC27 @TC39 @High
	Scenario: Validating Repository Access Section Repository List

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  Note active the repositories names
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then validate all repositories should be shown in under repository access section "TC27 Check if all the repositories of the prolaborate is shown in repository membership window"
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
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
		And  User click "Add Repository" button
		And  Create Repository with:
			| Repository Name | Demo Repository2 |
			| Status          | Inactive         |
			| Model Name      | ea_db            |
			| Protocol        | http             |
			| Server          | localhost        |
			| Port            | 1804             |
			| Model Security  | Enabled          |
			| UserID          | admin            |
			| Password        | password         |
		And  User click "Save" button
		And  Close Configure window
		And  Note active the repositories names
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then validate all repositories should be shown in under repository access section "TC28 Newly Added Repository Appears in the Repository Access List"

	@TC28 @TC30 @TC32 @High @TC35
	Scenario: Validating Repository Access Section Repository CheckBox

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  Note all the repositories names
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  Note the active Dashboards name in Dashboards page of "Test Repository"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate checkbox should be available for each repository "Each Repository Has a Checkbox for Selection in Repository Access"
		Then Validate Default Dashboard should be Disabled when no repository is selected "Default Dashboard Dropdown is Enabled Upon Repository Selection"
		And  Give Repository "Test Repository" access to group
		Then Validate repository is selected, the respective default dashboard dropdown should be enabled "Test Repository" "Default Dashboard Dropdown is Enabled Upon Repository Selection"
		Then Validate dropdown should listed respective dashboard of selected repository "Test Repository" "Newly Added Dashboard Is Listed in the Dashboard Dropdown"
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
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
			| Specify Stereotype          | Prolaborate::ProlTask         |
			| Fully Qualified Name        | true                          |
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
			| Specify Stereotype          | Prolaborate::ProlTask         |
			| Fully Qualified Name        | true                          |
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
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Give Repository "Test Repository" access to group
		Then Validate dropdown should listed respective dashboard of selected repository "Test Repository" "Newly Added Dashboard Is Listed in the Dashboard Dropdown"

	@TC35
	Scenario: Default Dashboard Selection Is Not Mandatory

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		Then User Group should be listed in User Group Management table "testUserGroup"

	@TC36 @High
	Scenario: Validating Admin access of User Group

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Select the "Dashboards" in Administrative Access
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click prolaborate header
		Then Validate Associated repositories should be listed in repository page "Test Repository" "Selected Repository Will Be Associated with Selected Users and Feature Set"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		Then Validate user should have selected repository menu access "Dashboards" "Selected Repository Will Be Associated with Selected Users and Feature Set"

	@TC37 @TC31
	Scenario: Validating Default Dashboard Selection field

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Select dashboard "Prolaborate - Start Here" for "Test Repository" in Edit User Group page
		Then Validate dashboard dropdown field should be contain remove option and its should be removed when clicking "Prolaborate - Start Here" "Test Repository" "Selected Default Dashboard Can Be Removed Using the Remove Option"

	@TC39
	Scenario: Validating active user group save properly and group status in table

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate "testUserGroup" user group status column should be shown "Active" "Check if we are able to create the group as Active"

	@TC40 @High
	Scenario: Verify that a user group can be created with an 'Inactive' status.

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		Then Validate "testUserGroup" user group status column should be shown "Inactive" "Verify that a user group can be created with an 'Inactive' status."

	@TC41 @TC45 @TC55 @High
	Scenario: Validating Register User get access based on group Status

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate user should have all repository menu access "Verify If group is active, that the registered user in that group get repository access based on Features selected"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "Verify If User group is Inactive, the User Loses Repository Access what are all selected"

	@TC42 @TC46 @High
	Scenario: Verify If a user group is created with admin access, check that the SAML user in that group gets all repository access

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "SAML Single Sign On" option under Portal Settings
		And  User open select profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "SAML User"
		And  User click on burger menu
		Then Validate user should have all repository menu access "TC43 Verify If a user group is created with admin access, check that the SAML user in that group gets all repository access"
		And  Sign out the user
		And  User navigate get "https://localhost/Account/Login?"
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "SAML User"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "TC33 Verify If User group is Inactive, the SAML user Loses menu feature Repository Access what are all selected"

	@TC43 @TC47 @High
	Scenario: Verify If a user group is created with admin access, check that the AD user in that group gets all repository access

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User click on "Add Active Directory User"
		And  Select the active directory domain
		And  Select AD user with AccessProfile "Demo_ACP"
		And  User click "Add Users" button
		And  Sign out the user
		And  Login as "AD user"
		And  User click on burger menu
		Then Validate user should have all repository menu access "Verify If group is active, that the AD user in that group get repository access based on Features selected"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "AD user"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "Verify If User group is Inactive, the AD user Loses menu feature Repository Access what are all selected"

	@TC44 @TC48 @High
	Scenario: Verify If a user group is created with admin access, check that the AD Group user in that group gets all repository access

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click on "Active Directory Groups"
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with AccessProfile "Demo_ACP"
		And  User click "Add Groups" button
		And  Sign out the user
		And  Login as "AD groupuser"
		And  User click on burger menu
		Then Validate user should have all repository menu access "Verify If a user group is created with admin access, check that the AD Group user in that group gets all repository access "
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "AD groupuser"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "Verify If User group is Inactive, the AD Group user Loses menu feature Repository Access what are all selected"

	@TC49 @TC50 @TC51
	Scenario: Validating Status Toggle in Create and Edit User Group Page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		Then Status toggle should Available "Check if status toggle button shown in create & edit user group page  or not"
		And  User disable the "Group Status" toggle
		Then Validate user group status toggle label should be "Inactive" "check if status toggle button can be changed to active or inactive"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  User enable the "Group Status" toggle
		Then Validate user group status toggle label should be "Active" "check if status toggle button can be changed to active or inactive"
		Then Validate status toggle button in create user group page color should be shown based on Active and Inactive "Verify Button Color When Active state and Inactive state"

	@TC52 @TC53 @TC54 @High
	Scenario: Verify all Feature menu check box is selected in Administrative Access, When Admin Access Checkbox is Checked

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Give Admin access to group
		Then Validate all check box in administrative access should be checked and disabled "Verify all other check box in Administrative Access  When Admin Access Checkbox is Checked"
		Then Validate tooltip message should be shown in all check box when admin access checked "Verify Tooltip Visibility for Disabled Options when admin access Checkbox is Checked"
		And  Revoke Admin access to group
		Then All check box in administrative access should be Unchecked

	@TC59 @TC60 @High
	Scenario: Verify if user select all repository features individually, Check that the users in that group gets all repository access

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  User assigned all features to the user group
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "SAML Single Sign On" option under Portal Settings
		And  User open select profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User click on "Add Active Directory User"
		And  Select the active directory domain
		And  Select AD user with AccessProfile "Demo_ACP"
		And  User click "Add Users" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click on "Active Directory Groups"
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with AccessProfile "Demo_ACP"
		And  User click "Add Groups" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate user should have all repository menu access " Verify if user select all repository features individually, Check that the users in that group gets all repository access"
		And  User click on burger menu
		And  Sign out the user
		And  Login as "AD groupuser"
		And  User click on burger menu
		Then Validate user should have all repository menu access " Verify if user select all repository features individually, Check that the users in that group gets all repository access"
		And  User click on burger menu
		And  Sign out the user
		And  Login as "SAML User"
		And  User click on burger menu
		Then Validate user should have all repository menu access " Verify if user select all repository features individually, Check that the users in that group gets all repository access"
		And  User click on burger menu
		And  Sign out the user
		And  User navigate get "http://localhost/Account/Login?"
		And  Login as "AD user"
		And  User click on burger menu
		Then Validate user should have all repository menu access " Verify if user select all repository features individually, Check that the users in that group gets all repository access"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Unselect the "Repository Settings" in Administrative Access
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		Then Validate user should have all repository menu access except "Repository Settings" " Verify if user Unselect repository menu item individually, Check that the users in that group loss that repository access"
		And  User click on burger menu
		And  Sign out the user
		And  Login as "AD groupuser"
		Then Validate user should have all repository menu access except "Repository Settings" " Verify if user Unselect repository menu item individually, Check that the users in that group loss that repository access"
		And  User click on burger menu
		And  Sign out the user
		And  Login as "AD user"
		Then Validate user should have all repository menu access except "Repository Settings" " Verify if user Unselect repository menu item individually, Check that the users in that group loss that repository access"
		And  User click on burger menu
		And  Sign out the user
		And  Login as "SAML User"
		Then Validate user should have all repository menu access except "Repository Settings" " Verify if user Unselect repository menu item individually, Check that the users in that group loss that repository access"

	@TC61
	Scenario: Verify that the tooltip appears when the mouse hovers over the help icon of Administrative Access and Admin Access.

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate Tooltip should be appears when mouse hover the help icon of Administrative Access and Admin Access "Verify that the tooltip appears when the mouse hovers over the help icon of Administrative Access and Admin Access."

	@TC62 @TC87 @TC157 @TC158
	Scenario:  Verify that a user group can be created without adding users.

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then PB Alert message "User Group added Successfully!" should be displayed
		Then User Group should be listed in User Group Management table "testUserGroup"
		And  User click Copy on action column of "testUserGroup" Group
		And  User click "Save" button
		Then PB Alert message "User Group added Successfully!" should be displayed
		Then User Group should be listed in User Group Management table "testUserGroup-Copy"

	@TC63 @TC64
	Scenario:  Check if selected users are added to the Associated Repositories

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User assigned all features to the user group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate User should be available in user list in Repository level "testuser@mail.com" "Check if selected users are added to the Associated Repositories"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove user in group "test user"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate User should be available in user list in Repository level "testuser@mail.com" "Check if users removed from the group,only group access will be removed- User have Repository access"

	@TC65 @TC66
	Scenario: check if active users from prolaborate shown in select users list or not

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User disable the "User Status" toggle
		And  User click "Save" button
		And  Note the active users from user list
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Create User Group page should list all expected users "Check if active users from prolaborate shown in select users list or not"
		Then Validate create user group page select users list search field should working properly "Check if select users search showing proper results create usergroup page or not"

	@TC67 @High
	Scenario: check if acp mapped user logged in automatically shown in the user group

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  Assign Access Control Profile "TestACP"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Administrators" Group
		Then Validate added user should be added in group "check if acp mapped user logged in automatically shown in the user group"

	@TC68 @TC69 @TC70 @TC71
	Scenario: Validating Admin Access Check box

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Give Admin access to group
#    And  Add user in group "Super Admin"
		Then Validate Prolaborate Super Admin user should be selected "Verify that when the Admin Access option is selected, Prolaborate Super Admin user is selected automatically"
		Then Validate Super Admin check box should be uncheckable "Verify that when Admin Access is selected for a group, Prolaborate Super Admin user cannot be removed"
		Then Validate Tooltip message should shown on uncheckable super admin check box "Verify that when Admin Access is selected, Super Admin cannot be removed and a tooltip is shown for the restriction to unselect"
		And  Revoke Admin access to group
		Then Validate Prolaborate Super Admin user should be selected "Verify that when Admin Access is unselected, Prolaborate Super Admin user not automatically unselected"

	@TC72
	Scenario: Verify that the users names on the Create User page are displayed with their current status and user type

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User click on "Add Active Directory User"
		And  Select the active directory domain
		And  Select AD user with AccessProfile "TestACP"
		And  User click "Add Users" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  Note User Name, License Type, Status, Type for validating user list in Create user group page
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		Then Validate users names on the Create User page should be displayed with their current status and user type "Verify that the users names on the Create User page are displayed with their current status and user type"

	@TC73 @TC74 @High
	Scenario: Validating ACP associate user group check box and delete button

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate "testUserGroup" user group check box should be disabled state "check if usergroup associated with repository or acp delete button disabled by default"
		Then Validate "testUserGroup" user group delete button should be disabled state "check if usergroup associated with repository or acp delete button disabled by default"

	@TC75 @TC76 @TC77 @TC78 @TC82 @TC84 @TC87 @TC88 @High
	Scenario: Validating Individual delete button feature

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate delete button should be shown for all Groups in the list "Check if delete icon shown in user group listing page or not"
		Then Validate delete button should be in enable state for "testUserGroup" "check if delete button clickable when user group checkbox not greyed out"
		And  User click Delete on action column of "testUserGroup" Group
		Then Validate delete confirmation popup should be shown "Check if the delete confirmation popup comes when we Click on Individual 'Delete' button of the group"
		Then Validate the confirmation popup message "Check if the Proper warning message is shown in the delete confirmation popup"
		Then validate delete window appears with cancel & delete button "Verify delete confirmation window contain 'delete' and 'Cancel' button if try delete individually"
		And  User click on "Delete" in model window
		Then PB Alert message "User Group deleted successfully!" should be displayed
		Then Validate user group should be deleted from user group management list "testUserGroup" "Check if the groups is deleted when we Click on Delete anyway or delete button in confirmation popup"

	@TC79 @TC85 @TC86
	Scenario: Check if the Delete button appears grayed out and is UnClickable when user group checkbox is grayed out

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		Then validate Delete button and user group checkbox should be disable state and UnClickable "Check if the Delete button appears grayed out and is UnClickable when user group checkbox is grayed out"
		Then Validate Delete button and check box tooltip message should shown when disable state "Validating Delete button and check box tooltip message when disable state"

	@TC80 @TC81
	Scenario: Validating select all checkbox and count

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate number of users selected should be shown "Check if number of selected user groups count shown when Not associate with ACP user groups available"
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User select from dropdown "Default"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate number of users selected should be not shown "Check if number of selected user groups count not shown when all user groups associate with ACP"

	@TC83
	Scenario: Validating delete overall table delete button after check box selected feature

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User select checkbox of "testUserGroup" in table
		And  User click "Delete" button
		Then Validate delete confirmation popup window contains delete anyway button when user try to delete via checkbox "Verify delete confirmation window contain 'Delete Anyway' and 'Cancel' button if try delete via overall table delete button"
		And  User click on "Delete Anyway" in model window
		Then PB Alert message "User Group deleted successfully!" should be displayed
		Then Validate user group should be deleted from user group management list "testUserGroup" "Check if the groups is deleted when we Click on Delete anyway or delete button in confirmation popup"

	@TC92
	Scenario: Check if User Group Management page Table Headers, Alignment and Sorting are shown

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate User Group Management page Table Headers, Alignment and Sorting should be shown "Check if User Group Management page Table Headers, Alignment and Sorting are shown"

	@TC93
	Scenario: Check if click on the user group name redirect to the user group edit page or not

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
    #user group name click
		And  User click "Administrators" link
		Then Validate user should be redirected to the edit user group page

	@TC94
	Scenario: Check if User Group Management shown in Recently Visited list on burger menu dropdown

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click on burger menu
		Then Validate User Group Management should shown in Recently Visited list on burger menu dropdown "Check if User Group Management shown in Recently Visited list on burger menu dropdown"

	@TC95
	Scenario: Check if Number of Selected user shown when user click select all header check box

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate Number of selected user count should be shown when user click select all header check box "Check if Number of Selected user shown when user click select all header check box"

	@TC96
	Scenario: Check if Number of Selected user shown when user click select all header check box

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User select checkbox of "testUserGroup" in table
		Then Validate number of users selected should be shown based on individual selection "Check if individual selection shown properly in user group management page or not"

	@TC97
	Scenario: Check whether a non-admin user can reach the 'Edit User Group' page by using the admin user's user group edit page URL.

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  Copy current URL
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Validate non-admin user should not able to reach the Edit User Group page by using the admin users user group edit page URL "Check whether a non-admin user can reach the 'Edit User Group' page by using the admin user's user group edit page URL."

	@TC98
	Scenario: Discard Confirmation Modal is Displayed When Clicking ‘Cancel’ on Edit/Create User Group Page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  User click "Cancel" button
		Then Validate user should redirect to User Group Management page "Discard Confirmation Modal is Displayed When Clicking ‘Cancel’ on Edit/Create User Group Page"
		And  User click Edit on action column of "testUserGroup" Group
		And  User enter "testUserGroup" into "Name *"
		And  User click "Cancel" button
		Then Validate Discard window should be appeared
		And  User click on "Discard" in model window
		Then Validate user should redirect to User Group Management page "Discard Confirmation Modal is Displayed When Clicking ‘Cancel’ on Edit/Create User Group Page"

	@TC99 @TC100 @TC101 @High
	Scenario: Verify adding new and Removing Administrative Access to group reflects for existing user

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Select the "Dashboards" in Administrative Access
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  Select the "Repository Settings" in Administrative Access
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate user should have selected repository menu access "Dashboards,Repository Settings" "Verify adding new Administrative Access to group reflects for existing user"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Unselect the "Repository Settings" in Administrative Access
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		Then Validate user should have selected repository menu access "Dashboards" "Verify removing an access removes it for the user"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Give Admin access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		Then Validate user should have all repository menu access "Verify If a user group is Updated with admin access, check that the user in that group gets all repository access"

	@TC102
	Scenario: Check if All Active Users from prolaborate shown in select users list of Edit page

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User disable the "User Status" toggle
		And  User click "Save" button
		And  Note the active users from user list
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		Then Create User Group page should list all expected users "Check if All Active Users from prolaborate shown in select users list of Edit page"

	@TC103 @TC105 @TC107
	Scenario: Updating Repository access

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		Then Validate Associated repositories should be listed in repository page "Test Repository" "Verify adding a new repository to the group gives access to existing users"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		Then Validate Associated repositories should be listed in repository page "Test Repository,Test Repository2" "Verify that when multiple repositories are assigned to a group, all users in that group get access to all assigned repositories"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove Repository "Test Repository2" access to group
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		Then Validate Associated repositories should be listed in repository page "Test Repository" "Verify that when a repository is removed from a group, all users in that group lose access to that repository"

	@TC104 @TC108
	Scenario: Updating dashboard access

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Select dashboard "Testing" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Validate assigned default dashboard should be shown "Testing" "Verify updated default dashboard is shown in group users"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Select dashboard "test" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		Then Validate assigned default dashboard should be shown "test" "Verify updated default dashboard is shown in group users"
		And  Sign out the user
		And  Login as "Admin"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove dashboard "test" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		Then Validate assigned default dashboard should be shown "Prolaborate - Start Here" "Verify updated default dashboard is shown in group users"

	@TC106
	Scenario: Verify that a success message is displayed when a user group is updated successfully

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Select the "Dashboards" in Administrative Access
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  Select the "Repository Settings" in Administrative Access
		And  User click "Save" button
		Then PB Alert message "User Group updated successfully!" should be displayed

	@TC109
	Scenario: Verify that associated repository is displayed under associated Repositories column of respective group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		Then Repository "Test Repository" should be displayed in Associated Repositories column for group "testUserGroup"

	@TC110 @TC111
	Scenario: Verify that associated Repositories column for respective group contain 'more' link if multiple repository is associated

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		Then Validate associated Repositories column of respective group should contain more link "testUserGroup" "Verify that associated Repositories column for respective group contain 'more' link if multiple repository is associated"
		Then Validate associated repositories list popup window should be appeared when click more link "testUserGroup" "Test Repository,Test Repository2" "Verify that associated Repositories column for respective group contain 'more' link if multiple repository is associated"

	@TC112 @TC113 @TC114
	Scenario: Validating Edit icon of associated repositories column

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate edit icon should be shown in associated repositories column for all groups "Verify that associated Repositories column for respective group contain 'Edit icon'"
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate Repository Membership window should be appeared for "testUserGroup" "Check the repository membership window appear if the user click user group's repository membership edit button"
		Then Validate Repository Membership window should contains cancel and save button "Verify that repository membership window contain 'Cancel' and 'Save' with Enable state"

	@TC115 @TC116 @TC117 @TC118
	Scenario: Validating Repository Membership window Repository List

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  Note active the repositories names
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  Note the active Dashboards name in Dashboards page of "Test Repository"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate all active repositories should be shown in Repository Membership window "Verify that Repository Membership window shown all active repositories"
		Then Validate each repository should have default dashboard dropdowns "Verify that each repository have default dashboard dropdown"
		And  Give Repository "Test Repository" access to group
		Then Validate repository is selected, the respective default dashboard dropdown should be enabled in Repository Membership window "Test Repository" "Verify that Default Dashboard is disabled until repository checkbox is selected"
		Then Validate Dashboards should be shown based on Selected Repository in Repository membership window "Test Repository" "Verify that all active dashboards of respective repository is liste in default dashboard dropdown of selected repository"

	@TC119 @TC120 @TC121
	Scenario: Verify that associated repositories check boxes are checked if repository is selected while creating

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate associated repository is selected in repository membership window "Test Repository" "Verify that associated repositories check boxes are checked if repository is selected while creating"
		And  User click on "Cancel" in model window
		And  User click Edit on action column of "testUserGroup" Group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate associated repository is selected in repository membership window "Test Repository,Test Repository2" "Verify that when repository access of a user group is updated, the change is reflected in the Repository Membership window"
		And  User click on "Cancel" in model window
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove Repository "Test Repository2" access to group
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate associated repository is selected in repository membership window "Test Repository" "Verify that when selected repository is removed in Repository Membership window, the change is reflected in the Edit User group page"

	@TC122 @TC123
	Scenario: Verify that when repository is selected in Repository Membership window, the change is reflected in the Edit User group page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate associated repository is selected in Edit user page repository access section "Test Repository" "Verify that when repository is selected in Repository Membership window, the change is reflected in the Edit User group page"
		And  User click "Cancel" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate associated repository is selected in Edit user page repository access section "Test Repository2" "Verify that when repository is Unchecked in Repository Membership window, the change is reflected in the Edit User group page"

	@TC124 @TC125 @TC126
	Scenario: Verify that the default dashboard selected at the time of creation is displayed in the dropdown field

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Select dashboard "Testing" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate associated repository is selected in repository membership window "Test Repository" "Verify that associated repositories check boxes are checked if repository is selected while creating"
		Then Validate assigned dashboard should be displayed in dropdown field of respective repository in repository membership window "Test Repository" "Testing" "Verify that the default dashboard selected at the time of creation is displayed in the dropdown field"
		And  User click on "Cancel" in model window
		And  User click Edit on action column of "testUserGroup" Group
		And  Select dashboard "test" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate assigned dashboard should be displayed in dropdown field of respective repository in repository membership window "Test Repository" "test" "Verify that when default dashboard of a user group is changed, the change is reflected in the Repository Membership window"
		And  User click on "Cancel" in model window
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove dashboard "test" for "Test Repository" in Edit User Group page
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		Then Validate dropdown field of respective repository in repository membership window should be empty "Test Repository" "Verify that when default dashboard of a user group is removed, the change is reflected in the Repository Membership window"

	@TC127 @TC128 @TC129 @TC130
	Scenario: Validating dashboard assign from Repository membership window

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  Select dashboard "Testing" for "Test Repository" in Repository Membership window
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate assigned dashboard should be displayed in dropdown field of respective repository in Edit user page repository access section "Test Repository" "Testing" "Verify that when dashboard is selected in Repository Membership window, the change is reflected in the Edit User group page"
		And  User click "Cancel" button
		And  User click on "Discard" in model window
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Select dashboard "test" for "Test Repository" in Repository Membership window
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate assigned dashboard should be displayed in dropdown field of respective repository in Edit user page repository access section "Test Repository" "test" "Verify that when default dashboard of a user group is changed in the Repository Membership window, the change is reflected in Edit User Group Page"
		And  User click "Cancel" button
		And  User click on "Discard" in model window
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		Then Validate if uncheck the repository then selected dashboard should be removed automatically "Test Repository" "Verify that when uncheck the repository selected dashboard removed automatically in  Repository Membership window"
		And  Give Repository "Test Repository" access to group
		Then Validate if uncheck the repository is selected immediately then selected dashboard should not retain automatically "Test Repository" "Verify that when uncheck the repository selected dashboard removed automatically in  Repository Membership window"
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate dropdown field of respective repository in edit user page should be empty "Test Repository" "Verify that when default dashboard of a user group is removed in the Repository Membership window, the change is reflected in Edit User Group Page"

	@TC131
	Scenario: Verify that changes are not reflected in associated Repositories column and edit user group page when click 'Cancel' Button

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Cancel" in model window
		Then Repository "Not Set" should be displayed in Associated Repositories column for group "Default"
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate associated repository is selected in Edit user page repository access section "" "Verify that when repository is selected in Repository Membership window, the change is reflected in the Edit User group page"

	@TC132
	Scenario: Verify that changes are not reflected in associated Repositories column and edit user group page when click 'Close' icon

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User close Pop Up model window
		Then Repository "Not Set" should be displayed in Associated Repositories column for group "testUserGroup"
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate associated repository is selected in Edit user page repository access section "" "Verify that changes are not reflected in associated Repositories column and edit user group page when click 'Close' icon"

	@TC133 @TC142
	Scenario: Verify that associated repository is displayed under associated Repositories column of respective group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		Then Repository "Test Repository" should be displayed in Associated Repositories column for group "testUserGroup"
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  User click on "Save" in model window
		Then Repository "Not Set" should be displayed in Associated Repositories column for group "testUserGroup"

	@TC134
	Scenario: Verify that associated Repositories column for respective group contain 'more' link if multiple repository is associated

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click on "Save" in model window
		Then Validate associated Repositories column of respective group should contain more link "testUserGroup" "Verify that associated repositories list popup window displayed when click 'more' link"
		Then Validate associated repositories list popup window should be appeared when click more link "testUserGroup" "Test Repository,Test Repository2" "Verify that associated repositories list popup window displayed when click 'more' link"

	@TC135
	Scenario: Check that users of that user group is added in assigned repository via repository membership

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate User should be available in user list in Repository level "testuser@mail.com" "Check that users of that user group is added in assigned repository via repository membership"

	@TC136 @TC138
	Scenario: Validating Repository Membership window on User and License Management

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click RepositoryMembership view icon of "test user" User
		Then Validate assigned repository should be selected in Repository Membership window of user in user and license management page "Test Repository" "Verify that repositories associated with a User Group and the User Group itself are displayed in Repository Membership of users in that group"
		Then Validate associated group should be displayed in dropdown field of respective repository in repository membership window of user in user and license management page "Test Repository" "testUserGroup" "Verify that repositories associated with a User Group and the User Group itself are displayed in Repository Membership of users in that group"
		And  User close Pop Up model window
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click RepositoryMembership view icon of "test user" User
		Then Validate Repository should be unselected in Repository Membership window of user in user and license management page "Test Repository" "Verify that if repository removed from User Group then User Group and Associated Repositories are removed in Repository Membership of users in that group"
		Then Validate user group should be removed in dropdown field of respective repository in repository membership window of user in user and license management page "Test Repository" "Verify that if repository removed from User Group then User Group and Associated Repositories are removed in Repository Membership of users in that group"

	@TC137
	Scenario: Verify If Repository Membership is removed from User Group, Check that the group user is removed in Repository Users list

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Admin access to group
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove user in group "test user"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		Then Validate user should not have all repository menu access "Verify If Repository Membership is removed from User Group, Check that the group user is removed in Repository Users list"

	@TC139
	Scenario: Verify that the selected default dashboard is shown in the Edit User Group page when accessed via the respective repository’s user groups section

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  Select dashboard "Testing" for "Test Repository" in Repository Membership window
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate assigned dashboard should be displayed in dropdown field in Edit User Group page "Testing" "Verify that the selected default dashboard is shown in the Edit User Group page when accessed via the respective repository’s user groups section"

	@TC140 @TC141
	Scenario: Validating Select User Groups field in edit repository page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User click Edit on action column of "Test Repository" Repository
		Then Validate associated group should be displayed in dropdown field in respective repository edit page "testUserGroup" "Verify that the user group is displayed in the field Select User Groups on the edit page of the repository assigned to the user group"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User click Edit on action column of "Test Repository" Repository
		Then Validate associated group should not displayed in dropdown field in respective repository edit page "testUserGroup" "Verify that the user group is displayed in the Select user groups field on the edit page of the removed repository for the user group"

	@TC143
	Scenario: Validating active user group save properly and group status in table

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate "testUserGroup" user group status column should be shown "Active" "Check if group status shown in User Group management page or not"
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		Then Validate "testUserGroup" user group status column should be shown "Inactive" "Check if group status shown in User Group management page or not"

	@TC144 @TC145
	Scenario: Validating Pagination

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Pagination option should be shown "Check if pagination option shown or not"
		And  Adding multiple number of user group in user group management for checking pagination option (i = 20)
		Then Validate the page limit is reached 20 then balance is shown in next page "Check if based on pagination selection user group list shown or not"

	@TC146
	Scenario: Check if portal create user group url opened in registered user page or not

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  Copy current URL
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Validate portal create user group url should not opened in registered user page "TC68 Check if portal create user group url opened in registered user page or not"

	@TC147 @TC148
	Scenario:  Verify that the Portal user group is displayed in Repository level User Groups of the repository assigned to the user group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		Then User Group should be listed in User Group table "testUserGroup"
		And  User click "Add User Group" button
		And  User click "Add Existing User Group" button
		Then User Group should be listed in Add Existing User Group table "testUserGroup1"

	@TC149
	Scenario: Verify that Updated group name is properly changed in User Group Management page table

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		And  User enter "testAutoUserGroup" into "Name *"
		And  User click "Save" button
		Then User Group should be listed in User Group Management table "testAutoUserGroup"

	@TC150 @TC151 @TC152
	Scenario: Validating Created Date Column

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		Then Validate created date and time should displayed properly in respective column of the group "testUserGroup" "Verify that the user group creation date and time are listed correctly in the data table"
		Then Validate Created Date column should uneditable "Verify that the user group creation date and time cannot be changed"
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User click "Save" button
		Then Validate created date and time should not affect previous groups "testUserGroup" "testUserGroup1" "Verify that the creation date and time are listed correctly for all previously created user groups"

	@TC153
	Scenario: Verify that the 'Edit User Group' page opens when a user group is selected for editing

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Edit on action column of "testUserGroup" Group
		Then Validate user should be redirected to the edit user group page

	@TC154 @TC155
	Scenario: Verify that the 'Create User Group' page opens when click Copy button

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click Copy on action column of "testUserGroup" Group
		Then Validate user should navigate to create user group page "Verify that the 'Create User Group' page opens when click Copy button"
		Then Validate In Name field should have copied group name along with Copy in suffix "testUserGroup" "Verify that the copied user group name includes '-Copy' as a suffix"

	@TC156
	Scenario: Verify that when a User Group is copied, all configurations from the original group are retained in the copied group.

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "Super Admin"
		And  Give Repository "Test Repository" access to group
		And  Select the "Reviews" in Administrative Access
		And  User click "Save" button
		And  User click Copy on action column of "testUserGroup" Group
		Then Validate all configurations should retained from original group "Verify that when a User Group is copied, all configurations from the original group are retained in the copied group."

	@TC159
	Scenario: Verify that same named group cannot be created if empty space given before name

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter " testUserGroup" into "Name *"
		And  User click "Save" button
		Then User Group name input field should displayed error message "Unable to save the changes as the Group Name already exists!"

	@TC160
	Scenario: Verify that the table headers with filter options are displayed correctly in the User Groups page.

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		Then Validate User Group Management page table column header should contain filter option "Verify that the table headers with filter options are displayed correctly in the User Groups page."

	@TC161 @TC162 @TC163
	Scenario: Validating Status column filter

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click filter icon of Status column
		Then Validate dropdown filter dialog window should be displayed "Verify that the table headers with filter options are displayed correctly in the User Groups page."
		Then Validate status filter dropdown should be listed properly "Verify that filter dropdown listed 'Active' and 'Inactive' options"
		Then Validate user should able to remove the selected filter option by remove icon "Remove icon Available & remove the selection"

	@TC164
	Scenario: Validating Status column filter

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User enable the "Group Status" toggle
		And  User click "Save" button
		And  Note Active the groups
		And  Note Inactive the groups
		Then Validate table listed based on status column filter "Verify that table is filter based on status column filter applied"

	@TC165 @TC166
	Scenario: Validating Group Name column filter

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User click "Save" button
		And  User click filter icon of Group Name column
		Then Validate input field dialog window should be displayed "Verify that input text field dialog window displayed when click filter icon of Group Name header"
		Then Validate user should able to remove the typed text in group name filter input field by remove icon "Remove icon Available & remove the selection"

	@TC167
	Scenario: Validating Group Name column filter

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User click "Save" button
		Then Validate table listed based on Group name column filter "Column Filter Group name search based results listed"

	@TC168 @TC169 @TC170
	Scenario: Validating Associated Repositories column filter

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup3" into "Name *"
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  Note all associated Repositories
		And  User click filter icon of Associated Repositories column
		Then Validate multi select dropdown filter dialog window should be displayed "Verify that multi select filter dropdown dialog window displayed when click filter icon of Associated Repositories header"
		Then Validate Associated Repositories filter dropdown should be listed properly "Associated Repositories filter listing Repository with selection checkbox"
		Then Validate user should able to select multiple repositories in dropdown "Test Repository" "Test Repository2" "Verify that user can able to select multiple Repositories in filter dropdown"

	@TC171 @TC172
	Scenario: Verify that table is filter based on Associated Repositories column filter applied

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup3" into "Name *"
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  Note All the groups
		And  Note all associated Repositories
		And  User click filter icon of Associated Repositories column
		Then Validate table listed should based on associated repositories filter applied "Test Repository" "Test Repository2" "Verify that table is filter based on Associated Repositories column filter applied"

	@TC175
	Scenario: Verify Active User Groups from User Group Management are Listed in User Group Dropdown on Create Access Control Profile Page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User click "Save" button
		And  Note Active the groups
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		Then Validate user group dropdown should listed properly in create access control profile "Verify Active User Groups from User Group Management are Listed in User Group Dropdown on Create Access Control Profile Page"

	@TC176 @TC177
	Scenario: Verify Associated Repositories of selected group is displayed

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		Then Validate Associated repository should be shown when user group selected in user groups dropdown in create access control profile page "Test Repository" "testUserGroup" "Verify Associated Repositories of selected group is displayed "
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click Edit on action column of "Demo_ACP" ACP
		Then Validate Associated repository should be updated in Edit Access Control Profile page "Test Repository2" "testUserGroup" "Verify if Associated Repositories is updated for that selected user group User Group Management, the changes are reflected in the Edit Access Control Profile page."

	@TC178
	Scenario: Verify Active User Groups from User Group Management are Listed in Select User Groups Dropdown on Add Repository Page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User disable the "Group Status" toggle
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  User enable the "Group Status" toggle
		And  User click "Save" button
		And  Note Active the groups
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User click "Add Repository" button
		Then Validate user group dropdown should listed properly in Add Repository page "Verify Active User Groups from User Group Management are Listed in Select User Groups Dropdown on Add Repository Page"

	@TC179 @TC180 @TC181
	Scenario: Verify that the user group is displayed in the User/UserGroup dropdown list on the Access Permissions page of the associated repository for the user group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		Then Validate In Access Permission page user group should shown which is associated with that repository "testUserGroup" "Verify that the user group is displayed in the User/UserGroup dropdown list on the Access Permissions page of the associated repository for the user group"
		And  User select from dropdown "testUserGroup"
		And  User click "Add" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		Then Validate In Access Permission page user group should not shown which is Unassociated with that repository "testUserGroup" "Verify that the user group is Removed in the Access Permissions page user/usergroup dropdown list of the associated repository for the user group"
		Then Validate if user group should removed if already its assigned to any artifact "testUserGroup" "Verify that the user group is Removed in the assigned artifact on Access Permissions page of the associated repository for the user group"

	@TC182
	Scenario: Verify that user group is listed in add user page of associated repository of the that user group

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		Then Validate user group should listed in User Group Membership dropdown "testUserGroup" "Verify that user group is listed in add user page of associated repository of the that user group"

	@TC183
	Scenario: Verify that Assigned repository on while creating user group, user group and assigned repository is displayed in that group user profile

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "test user"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click Edit on action column of "Administrators" Group
		And  Add user in group "test user"
		And  User click "Save" button
		And  Note all associated Repositories
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		Then Validate associated repository and group should be shown my profile page "testUserGroup,Administrators" "Verify that Assigned repository on while creating user group, user group and assigned repository is displayed in that group user profile"

	@TC184
	Scenario: Verify that Assigned repository and group from repository membership is displayed in user profile

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "test user"
		And  User click "Save" button
		And  User click AssociatedRepositories edit icon of "testUserGroup" Group
		And  Give Repository "Test Repository" access to group
		And  User click on "Save" in model window
		And  Note all associated Repositories
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		Then Validate associated repository and group should be shown my profile page "testUserGroup" "Verify that Assigned repository and group from repository membership is displayed in user profile"

	@TC185
	Scenario: Verify that Assigned repository on while creating user group, user group and assigned repository is displayed in that group user profile

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Add user in group "test user"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click Edit on action column of "Administrators" Group
		And  Add user in group "test user"
		And  User click "Save" button
		And  Note all associated Repositories
		And  User click Edit on action column of "Administrators" Group
		And  Remove user in group "test user"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		Then Validate associated repository still shown and group section should be shown none in my profile page "testUserGroup" "Check whether the group name is displayed in the user profile when user removed from user group"

	@TC187
	Scenario:  Check if selected users are added to the Associated Repositories

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  Add user in group "test user"
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate User should be available in user list in Repository level "testuser@mail.com" "Check if selected users are added to the Associated Repositories"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  Remove Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		Then Validate User should not listed in user list in Repository level "testuser@mail.com" "Check that users of that user group is Removed from Repository when in assigned repository is Unassigned from group"