#Author: kirankumar

Feature: UserGroup - Repository level TestCase

  Background:
    Given Login as "Admin"

  @TC01  @TC02
  Scenario: Prolaborate admins have access to this module

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user1"
    And  Add user in group "test user2"
    And  Give Repository "Test Repository" access to group
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should not have all repository menu access
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click Edit on action column of "testUserGroup" Group
    And  Select the "Users and User Groups" in Administrative Access
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  User click on burger menu
    Then Validate user should have selected repository menu access "Users,User Groups" ""

  @TC03
  Scenario: Verify that Existing Groups are Read-only mode

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "Administrators" Group
    Then Edit User Group should be non editable except Default dashboard field

  @TC04  @TC09
  Scenario: Verify that once group created,it will be read only mode while edit

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    Then User should navigate to create user group page
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroup" Group
    Then Edit User Group should be non editable except Default dashboard field

  @TC05
  Scenario: Verify that access restriction when unauthorized user pastes User Group URL

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  Copy current URL
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 5
    And  User click "Save" button
    And  Sign out the user
    And  User navigate to copied URL
    And  Login as "testuser5@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Access should be denied for unauthorized user

  @TC06
  Scenario: Verify Users Within the Repository Are Listed on the Create Page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User disable the "User Status" toggle
    And  User click "Save" button
    And  Note the active users from user list
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    Then Create User Group page should list all expected users "Verify Users Within the Repository Are Listed on the Create Page"

  @TC07
  Scenario: Verify 'Add User Group' Dropdown Displays Correct Options

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    Then Add User Group dropdown should list all expected options

  @TC08
  Scenario: Verify User Group Names Can Be Added in Multiple Languages

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "Ã¤Ã¶Ã¼andÃŸ" into "Name *"
    And  User click "Save" button
    Then PB Alert message "User Group added Successfully!" should be displayed
    Then User Group should be listed in User Group table "Ã¤Ã¶Ã¼andÃŸ"

  @TC10
  Scenario: Validating learn more link

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    Then Create user group page should contain learn more link
    And  User click "Learn More" link
    Then Validate user should navigate to appropriate page "Verify 'Learn More' Redirects to the Appropriate Website Page"

  @TC11
  Scenario: Verify Validation Message for Empty User Group Name

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User click "Save" button
    Then User Group name input field should displayed error message "Group name is required"

  @TC12
  Scenario: Verify All Access Menus Are Available to Group Users if 'Administrative Access' Is Selected

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Add user in group "test user"
    And  User enter "testUserGroup" into "Name *"
    And  Give Admin access to group
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access

  @TC13
  Scenario: Verify Discard Modal Window Appears on Clicking 'Cancel'


    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Cancel" button
    Then Discard window should be appeared

  @TC14
  Scenario: Verify Only Selected Users in a Group Have Access to the Chosen Prolaborate FEATURE Menu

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
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Add user in group "test user1"
    And  User enter "testUserGroup" into "Name *"
    And  Give Admin access to group
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should not have all repository menu access

  @TC15
  Scenario: Verify Admin Has Access to All Menus Under the Repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 15
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user15" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser15@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access

  @TC16
  Scenario: Verify Users from a User Group Can Be Created with Administrative Access

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 16
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC16" into "Name *"
    And  Add user in group "test user16"
    And  Give Admin access to group
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser16@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access

  @TC17
  Scenario: Verify New Users Can Be Added to a User Group

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 17
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC17" into "Name *"
    And  Add user in group "test user17"
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroupTC17" Group
    Then Validate added users should be selected "test user17" "TC17 Verify New Users Can Be Added to a User Group"

  @TC19 @TC23
  Scenario: Verify 'Save' and 'Cancel' Options Are Available on User Group create & edit Page

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    Then Validate save and cancel button should be contain create user group page "TC19 Save and Cancel buttons in create page"
    And  User enter "testUserGroupTC19" into "Name *"
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroupTC19" Group
    Then Validate user should be redirected to the edit user group page
    Then Validate save and cancel button should be contain create user group page "TC19 Save and Cancel buttons in edit page"

  @TC20 @TC22
  Scenario: Verify User Group is Saved Successfully on 'Save' Button Click

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC20" into "Name *"
    And  User click "Save" button
    Then PB Alert message "User Group added Successfully!" should be displayed
    And  User Group should be listed in User Group table "testUserGroupTC20"

  @TC21
  Scenario: Verify Discard Message and Proper Redirection on 'Cancel'

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC21" into "Name *"
    And  User click "Cancel" button
    Then Discard window should be appeared
    And  User click "Discard" in model window
    And  User click "Add User Group" button
    Then Add User Group dropdown should list all expected options

  @TC24
  Scenario: Verify that user able to update the default dashboard of group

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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 24
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC24" into "Name *"
    And  Add user in group "test user24"
    And  Select the "Users and User Groups" in Administrative Access
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroupTC24" Group
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser24@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "testDashboard"

  @TC25
  Scenario: Verify Page Access Based on Feature Set (Users and User Groups)

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 25
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC25" into "Name *"
    And  Add user in group "test user25"
    And  Select the "Users and User Groups" in Administrative Access
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser25@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then Validate user should have selected repository menu access "Users,User Groups" "TC25 Verify Page Access Based on Feature Set (Users and User Groups)"

  @TC26
  Scenario: Restrict Unauthorized Users from Accessing 'Edit User Group' Page via URL

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "Administrators" Group
    And  Copy current URL
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 26
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser26@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User navigate to copied URL
    Then Access should be denied for unauthorized user

  @TC27
  Scenario: Verify inside Repository Users Are Listed on the Edit User Group Page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User disable the "User Status" toggle
    And  User click "Save" button
    And  Note the active users from user list
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Edit User Group page should list all expected users "TC27 Verify inside Repository Users Are Listed on the Edit User Group Page"

  @TC28
  Scenario: Verify Selected Users only listed in User Group Editing

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroupA" into "Name *"
    And  Give Repository "Test Repository" access to group
    And  Add user in group "test user1"
    And  User click "Save" button
    And  User click "Create User Group" button
    And  User enter "testUserGroupB" into "Name *"
    And  Give Repository "Test Repository" access to group
    And  Add user in group "test user2"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "testUserGroupA" Group
    Then Validate users listed in Edit User Group page should be "test user1" "TC28 Validate users listed in repository-level Group A"
    And  User click "User Groups" in breadcrumbs
    And  User click Edit on action column of "testUserGroupB" Group
    Then Validate users listed in Edit User Group page should be "test user2" "TC28 Validate users listed in repository-level Group B"

  @TC30
  Scenario: Verify Discard Message and Proper Redirection on 'Cancel' in Edit User Group page

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroupTC30" into "Name *"
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroupTC30" Group
    And  Select Default Dashboard "test"
    And  User click "Cancel" button
    Then Discard window should be appeared
    And  User click "Discard" in model window
    And  User click "Add User Group" button
    Then Add User Group dropdown should list all expected options

  @TC29 @TC32
  Scenario: Verify portal level update in user group applied to Associated repository level

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Users and User Groups" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click Edit on action column of "testUserGroup" Group
    And  Unselect the "Users and User Groups" in Administrative Access
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "testUserGroup" Group
    Then In Administrative Access Featured should be selected "Dashboards"
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then Validate user should have selected repository menu access "Dashboards" "TC29 Verify Users in the Group Gain Access to Updated Feature Set (on portal level)"

  @TC33 @TC39
  Scenario: Verify portal level update in user group applied to Associated repository level

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroup" Group
    Then In Administrative Access Featured should be selected "Dashboards"
    Then Administrative Access section should be disabled

  @TC38 @TC40 @TC43 @High
  Scenario: Verify all Feature menu check box is selected in Administrative Access, When Admin Access Checkbox is Checked

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Give Admin access to group
    Then All check box in administrative access should be checked and disabled
    Then Validate tooltip message should be shown in all check box when admin access checked "Verify Tooltip Visibility for Disabled Options when admin access Checkbox is Checked"
    And  Revoke Admin access to group
    Then All check box in administrative access should be Unchecked

  @TC42
  Scenario: Verify Feature Sets Can Be Checked and Unchecked Properly

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Select the "Analyzer" in Administrative Access
    And  Select the "Dashboards" in Administrative Access
    And  Select the "Integrations" in Administrative Access
    And  Select the "Modeling Languages" in Administrative Access
    And  Select the "Pages" in Administrative Access
    And  Select the "Repository Settings" in Administrative Access
    And  Select the "Reviews" in Administrative Access
    And  Select the "Sections and Access Permissions" in Administrative Access
    And  Select the "Survey Management" in Administrative Access
    And  Select the "Users and User Groups" in Administrative Access
    Then All check box in administrative access should be checked
    And  Unselect the "Analyzer" in Administrative Access
    And  Unselect the "Dashboards" in Administrative Access
    And  Unselect the "Integrations" in Administrative Access
    And  Unselect the "Modeling Languages" in Administrative Access
    And  Unselect the "Pages" in Administrative Access
    And  Unselect the "Repository Settings" in Administrative Access
    And  Unselect the "Reviews" in Administrative Access
    And  Unselect the "Sections and Access Permissions" in Administrative Access
    And  Unselect the "Survey Management" in Administrative Access
    And  Unselect the "Users and User Groups" in Administrative Access
    Then All check box in administrative access should be Unchecked

  @TC44 @TC51
  Scenario: Verify Tooltip Message for 'Administrative Access' Is Displayed

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    Then Validate Tooltip should be appears when mouse hover the help icon of Administrative Access and Admin Access "Verify that the tooltip appears when the mouse hovers over the help icon of Administrative Access and Admin Access."

  @TC54
  Scenario: Verify Administrator and Default Groups Are Not Created Automatically with New Repository

    When User click "Add Repository" button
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
    And  User click on the "User Groups" option under Repository Configuration
    Then Verify User Groups empty state page is displayed

  @TC55  @TC56
  Scenario: Verify ‘Group Name’ Column Displays the Assigned Name of User Groups

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    Then User Group should be listed in User Group table "testUserGroup"
    And  User click "testUserGroup" in data table
    Then Validate user should be redirected to the edit user group page

  @TC58
  Scenario: Verify that a user group can be created with an 'Active' status.

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    Then Validate "testUserGroup" user group status column should be shown "Active"

  @TC60 @TC61
  Scenario: Validating Register User get access based on group Status

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then Validate user should have selected repository menu access "Dashboards" "Verify If group is active, that the registered user in that group get repository access based on Features selected"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click Edit on action column of "testUserGroup" Group
    And  User disable the "Group Status" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  User click on burger menu
    Then User should not have all repository menu access

  @TC63
  Scenario: Validating Status Toggle in Create and Edit User Group Page

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    Then Status toggle should Available
    And  User click "Save" button
    And  User click Edit on action column of "testUserGroup" Group
    Then Status toggle should Available

  @TC65  @TC66  @TC67
  Scenario: Verify that the 'Create User Group' page opens when click Copy button

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click Copy on action column of "testUserGroup" Group
    Then User should navigate to create user group page
    Then In Name field should have copied group name along with Copy in suffix "testUserGroup"

  @TC68 @TC69 @TC70 @TC71
  Scenario: Verify that when a User Group is copied, all configurations from the original group are retained in the copied group.

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "Super Admin"
    And  Select the "Reviews" in Administrative Access
    And  User click "Save" button
    And  User performs browser action Refresh
    And  User click Copy on action column of "testUserGroup" Group
    Then Validate all configurations should retained from original group "Verify that when a User Group is copied, all configurations from the original group are retained in the copied group."
    And  User click "Save" button
    Then PB Alert message "User Group added Successfully!" should be displayed
    Then User Group should be listed in User Group table "testUserGroup-Copy"

  @TC72 @TC79
  Scenario: Verify Admin Can Remove a User Group from the Repository

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click Remove on action column of "testUserGroup" Group
    Then Remove Confirmation window should be shown for User Group
    And  User click "Remove" in model window
    Then "testUserGroup" should not exist in table "Groups" column 2

  @TC73
  Scenario: if user group removed ,users from the group are also removed if they not in a different group within the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Add user in group "test user1"
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click Remove on action column of "testUserGroup" Group
    And  User click "Remove" in model window
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then User should be not listed in users table "test user1"

  @TC74 @TC75 @TC76
  Scenario: users remove option is disabled ,if user gain access from user group

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  Add user in group "test user1"
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Tooltip should be appears when hover the check box of the "test user1" User
    And  User click More on action column of "test user1" User
    Then Remove option should be disabled
    Then Tooltip should appears when hover the Remove option
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click Edit on action column of "testUserGroup" Group
    And  Remove user in group "test user1"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "test user1" User
    And  User click "Remove" button
    Then Confirmation PopUp window should be displayed for Remove user from Repository

  @TC77
  Scenario: Verify User Group Removed from Repository Remains Available at Portal Level

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user1"
    And  Give Admin access to group
    And  User click "Save" button
    And  User click Remove on action column of "testUserGroup" Group
    And  User click "Remove" in model window
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    Then User Group should be listed in User Group Management table "testUserGroup"

  @TC85  @TC86  @TC87  @TC89  @TC93
  Scenario: Validating Add Existing User Group

    When User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add Existing User Group" button
    Then User should navigate to Add Existing User Group Page
    Then Pagination option should be shown "Verify Pagination is Displayed on the Existing User Group Page"
    Then Add button should be disabled in Add Existing User Group Page
    And  User selects checkbox for "testUserGroup" in the table
    Then Add button should be in enabled in Add Existing User Group Page
    And  User click bulk select check box
    And  User click "Add" button
    Then PB Alert message "User Groups added Successfully!" should be displayed
    Then User Group should be listed in User Group table "testUserGroup"
    And  User click "Add User Group" button
    And  User click "Add Existing User Group" button
    Then Verify Add Existing User Groups empty state page is displayed

  @TC88
  Scenario: Restrict Unauthorized Users from Accessing URL

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add Existing User Group" button
    And  Copy current URL
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 5
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser5@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User navigate to copied URL
    Then Access should be denied for unauthorized user

  @TC90 @TC91 @TC92
  Scenario: Validating Add Existing User Group List

    When User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Give Repository "Test Repository2" access to group
    And  User click "Save" button
    And  Note all associated Repositories
    When User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add Existing User Group" button
    Then Unassociated User Groups should listed for repository "Test Repository"
    Then Repository "Test Repository2" should be displayed in Associated Repositories column for group "testUserGroup"

  @TC94  @TC95
  Scenario: Validating Add Existing User Group

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click "Create User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user1"
    And  Give Admin access to group
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add Existing User Group" button
    And  User selects checkbox for "testUserGroup" in the table
    And  User click "Add" button
    And  User click Edit on action column of "testUserGroup" Group
    Then All check box in administrative access should be checked and disabled
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    Then User should have all repository menu access

  @TC106
  Scenario: Validating Group Name column filter

    When User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup1" into "Name *"
    And  User click "Save" button
    And  User click filter icon of Group Name column
    Then Validate input field dialog window should be displayed "Verify that input text field dialog window displayed when click filter icon of Group Name header"

#	@TC107
#	Scenario: Validating Status column filter
#
#		And  User click on burger menu
#		And  User click on the "User Group Management" option under Portal Settings
#		And  User click "Create User Group" button
#		And  User enter "testUserGroup" into "Name *"
#		And  User disable the "Group Status" toggle
#		And  Give Repository "Test Repository" access to group
#		And  User click "Save" button
#		And  User click on burger menu
#		And  User click on the "Repositories" option under Portal Settings
#		When User open repository
#		And  User click on burger menu
#		And  User click on the "User Groups" option under Repository Configuration
#		And  User click "Add User Group" button
#		And  User click "Add New User Group" button
#		And  User enter "testUserGroup1" into "Name *"
#		And  User click "Save" button
#		And  Note Active the groups
#		And  Note Inactive the groups
#		Then Validate table listed based on status column filter "Verify that table is filter based on status column filter applied"

  @TC108 @TC113
  Scenario: Verify that the user sees the default dashboard of the repository they are associated with.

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

  @TC109
  Scenario: Verify that the group assigned dashboard is displayed when the user is associated with a single group.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup1" into "Name *"
    And  Select Default Dashboard "testDashboard"
    And  Add user in group "test user1"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "testDashboard"

  @TC110
  Scenario: Verify that the dashboard of the first added group is displayed when the user belongs to multiple groups.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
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
    And  User click "Save" in model window
    And  User enter "testDashboard1" into "Name *"
    And  User click "Save" button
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
    And  User click "Save" in model window
    And  User enter "testDashboard2" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup1" into "Name *"
    And  Select Default Dashboard "testDashboard1"
    And  Add user in group "test user"
    And  User click "Save" button
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup2" into "Name *"
    And  Select Default Dashboard "testDashboard2"
    And  Add user in group "test user"
    And  User click "Save" button
    And  User performs browser action Refresh
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "testDashboard1"

  @TC111 @TC112
  Scenario: Verify that a dashboard assigned directly to the user is displayed on login.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Select Default Dashboard "testDashboard"
    And  Add user in group "test user1"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "test user1" User
    And  Select Default Dashboard "Prolaborate - Start Here"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "Prolaborate - Start Here"

  @TC114
  Scenario: Verify that the dashboard marked as Make Default by the user is displayed on login.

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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 4
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user4"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser4@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
#		And  User click "Make Default" link
    And  User click "Make Default" button
    And  Sign out the user
    And  Login as "testuser4@mail.com"
    Then User should redirected to default dashboard page "testDashboard"

  @TC115
  Scenario: Verify dashboard priority order: User > Group > Repository.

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
    And  User click "Save" in model window
    And  User enter "testDashboard1" into "Name *"
    And  User click "Save" button

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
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
    And  User click "Save" in model window
    And  User enter "testDashboard2" into "Name *"
    And  User click "Save" button

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  Select Default Dashboard "testDashboard1"
    And  User click "Save" button

    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Select Default Dashboard "testDashboard2"
    And  Add user in group "test user1"
    And  User click "Save" button
    And  User performs browser action Refresh
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "testDashboard1"

