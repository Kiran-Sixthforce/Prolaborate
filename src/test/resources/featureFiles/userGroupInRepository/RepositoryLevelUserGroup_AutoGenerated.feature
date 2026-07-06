# Auto-generated from RepositoryLevelUserGroup.xlsx (reuse-first skeleton)
@UserGroupInRepository
Feature: Repository Level User Group - Excel Generated

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 - Prolaborate admins have access to this module
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as Prolaborate admin. Open the module. Verify the module is accessible. Verify all module functions are available for admin"
    Then User validate repository-level expected result "Module is accessible for Prolaborate admins" for "TC01"

  @TC02
  Scenario: TC02 - Users with feature set access to user and user groups will have access to this module
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Assign feature set access for Users and User Groups to a user. Login as that user. Open the module. Verify the module is accessible as per feature set"
    Then User validate repository-level expected result "Module is accessible as per assigned feature set" for "TC02"

  @TC03
  Scenario: TC03 - Verify that Existing Groups are Read-only mode
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Existing User Groups page. Open an existing group. Verify all fields are in read-only mode. Verify no edit or save option is available"
    Then User validate repository-level expected result "Existing groups are displayed in read-only mode" for "TC03"

  @TC04
  Scenario: TC04 - Verify that once group created,it wiill be read only mode while edit
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Create a new user group. Open the same group in Edit mode. Verify fields are displayed in read-only mode. Verify no modification is allowed"
    Then User validate repository-level expected result "Group details are not editable after creation" for "TC04"

  @TC05
  Scenario: TC05 - Verify that access restriction when unauthorized user pastes User Group URL.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as an unauthorized user. Copy a User Group page URL. Paste the URL in browser address bar. Press Enter. Verify access is denied or redirected. Verify proper unauthorized message is displayed"
    Then User validate repository-level expected result "Access is denied and unauthorized message shown" for "TC05"

  @TC06
  Scenario: TC06 - Verify Users Within the Repository Are Listed on the Create User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Open users list section. Verify all repository users are listed on the create page"
    Then User validate repository-level expected result "All repository users are displayed" for "TC06"

  @TC07
  Scenario: TC07 - Verify 'Add User Group' Dropdown Displays Correct Options
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group dropdown. Verify correct options are displayed in the dropdown"
    Then User validate repository-level expected result "Dropdown displays valid options" for "TC07"

  @TC08
  Scenario: TC08 - Verify User Group Names Can Be Added in Multiple Languages
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Enter group name in different languages. Click Save. Verify the group name is saved and displayed correctly"
    Then User validate repository-level expected result "Group name saved and displayed correctly" for "TC08"

  @TC09
  Scenario: TC09 - Verify 'Create User Group' Page Opens When 'Add User Group' Button Is Selected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group button. Verify Create User Group page is opened"
    Then User validate repository-level expected result "Create User Group page is opened." for "TC09"

  @TC10
  Scenario: TC10 - Verify 'Learn More' Redirects to the Appropriate Website Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to the page with Learn More link. Click Learn More. Verify it redirects to the correct website page"
    Then User validate repository-level expected result "Redirects to correct website page" for "TC10"

  @TC11
  Scenario: TC11 - Verify Validation Message for Empty User Group Name
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Leave group name empty. Click Save. Verify validation message is displayed for empty name"
    Then User validate repository-level expected result "Validation message is displayed" for "TC11"

  @TC12
  Scenario: TC12 - Verify All Access Menus Are Available to Group Users if 'Administrative Access' Is Selected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Create or edit a user group. Enable Administrative Access for the group. Login as a user from that group. Verify all access menus are available"
    Then User validate repository-level expected result "All menus are accessible to group users" for "TC12"

  @TC13
  Scenario: TC13 - Verify Discard Modal Window Appears on Clicking 'Cancel'
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group or edit an existing group. Make any changes on the page. Click Cancel button. Verify discard modal window is displayed"
    Then User validate repository-level expected result "Discard confirmation modal appears" for "TC13"

  @TC14
  Scenario: TC14 - Verify Only Selected Users in a Group Have Access to the Chosen Prolaborate FEATURE Menu
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Create or edit a user group. Add only specific users to the group. Assign a particular Prolaborate Feature Menu to the group. Login as a user added to the group. Verify the assigned feature menu is accessible. Login as a user not in the group. Verify the feature menu is not accessible"
    Then User validate repository-level expected result "Feature menu visible only to selected users" for "TC14"

  @TC15
  Scenario: TC15 - Verify Admin Has Access to All Menus Under the Repository
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as repository Admin. Open the repository. Check all available menus. Verify admin has access to all menus under the repository."
    Then User validate repository-level expected result "All repository menus are accessible" for "TC15"

  @TC16
  Scenario: TC16 - Verify Users from a User Group Can Be Created with Administrative Access
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Create a user group. Add users to the group. Enable Administrative Access. Save the group. Login as a user from the group. Verify the user has administrative access."
    Then User validate repository-level expected result "Users receive admin privileges" for "TC16"

  @TC17
  Scenario: TC17 - Verify New Users Can Be Added to a User Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select an existing user group. Click Add Users. Select new users to add. Click Save. Open the user group again. Verify the new users are listed in the group"
    Then User validate repository-level expected result "Users are added successfully" for "TC17"

  @TC18
  Scenario: TC18 - Verify Removing Users from Group Revokes Only Feature Set Access & access 
permission from group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open an existing user group. Remove a user from the group. Click Save. Login as the removed user. Verify feature set access from that group is revoked"
    Then User validate repository-level expected result "Only group feature access is revoked" for "TC18"

  @TC19
  Scenario: TC19 - Verify 'Save' and 'Cancel' Options Are Available on User Group create & edit Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Verify Save and Cancel buttons are displayed. Open an existing user group for edit. Verify Save and Cancel buttons are displayed"
    Then User validate repository-level expected result "Both buttons are displayed" for "TC19"

  @TC20
  Scenario: TC20 - Verify User Group is Saved Successfully on 'Save' Button Click
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Enter valid group details. Click Save button. Verify the user group is created successfully"
    Then User validate repository-level expected result "Group is saved successfully" for "TC20"

  @TC21
  Scenario: TC21 - Verify Discard Message and Proper Redirection on 'Cancel' in User Group Management
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group or open an existing group. Make any changes to the form. Click Cancel button. Verify discard confirmation message is displayed. Confirm discard action. Verify user is redirected to User Groups page"
    Then User validate repository-level expected result "Discard message shown and redirected" for "TC21"

  @TC22
  Scenario: TC22 - Verify 'User Group Created Successfully' Message is Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Enter valid group details. Click Save button. Verify \"User Group Created Successfully\" message is displayed"
    Then User validate repository-level expected result "User Group Created Successfully” shown" for "TC22"

  @TC23
  Scenario: TC23 - The 'Edit User Group' page opens when 'Edit' is selected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select an existing user group. Click Edit option. Verify Edit User Group page is opened"
    Then User validate repository-level expected result "Edit User Group page is opened" for "TC23"

  @TC24
  Scenario: TC24 - The admin should be able to edit the user group default dashboard only
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin user. Go to Users & Groups menu. Open an existing user group. Navigate to Default Dashboard settings. Edit the default dashboard selection. Click Save. Verify the dashboard is updated for the user group. Verify other group settings are not editable"
    Then User validate repository-level expected result "Only default dashboard is editable" for "TC24"

  @TC25
  Scenario: TC25 - Verify Page Access Based on Feature Set (Users and User Groups)
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Assign a feature set to a user group. Login as a user from that group. Open Users page and verify access as per feature set. Open User Groups page and verify access as per feature set."
    Then User validate repository-level expected result "Access follows feature set rules" for "TC25"

  @TC26
  Scenario: TC26 - Restrict Unauthorized Users from Accessing 'Edit User Group' Page via URL
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as a non-admin user. Copy the Edit User Group page URL. Paste the URL in browser address bar. Press Enter. Verify access is denied or redirected. Verify proper unauthorized message is displayed"
    Then User validate repository-level expected result "Access denied" for "TC26"

  @TC27
  Scenario: TC27 - Verify inside Repository Users Are Listed on the Edit User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select a user group and click Edit. Open users list inside the page. Verify all repository users are displayed"
    Then User validate repository-level expected result "All users are displayed." for "TC27"

  @TC28
  Scenario: TC28 - Verify Selected Users only listed in User Group Editing
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select a user group and click Edit. Open selected users section. Verify only users added to that group are listed"
    Then User validate repository-level expected result "Only group users are shown" for "TC28"

  @TC29
  Scenario: TC29 - Verify Users in the Group Gain Access to Updated Feature Set (on portal level)
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Update feature set for a user group. Login as a user from that group. Open portal pages. Verify access is updated as per new feature set"
    Then User validate repository-level expected result "Access updated for users." for "TC29"

  @TC30
  Scenario: TC30 - Verify Discard Modal Appears on 'Cancel' Action
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group or edit a group. Make any changes. Click Cancel button. Verify discard confirmation modal appears"
    Then User validate repository-level expected result "Discard modal appears" for "TC30"

  @TC31
  Scenario: TC31 - Verify Default Dashboard Can Be Updated in User Group Editing
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select a user group and click Edit. Change the Default Dashboard. Click Save. Verify the dashboard is updated successfully"
    Then User validate repository-level expected result "Dashboard updated successfully" for "TC31"

  @TC32
  Scenario: TC32 - Verify portal level update in user group applied to Associated repository level
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open portal as admin. Update user group settings at portal level. Open associated repository. Go to Users & Groups menu. Open the same user group. Verify portal level updates are reflected at repository level"
    Then User validate repository-level expected result "Changes applied at repository level" for "TC32"

  @TC33
  Scenario: TC33 - Verify tooltip while hover over Feature set
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Hover over Feature Set field. Verify tooltip is displayed with correct information"
    Then User validate repository-level expected result "Tooltip displayed" for "TC33"

  @TC34
  Scenario: TC34 - Verify Default Dashboard Dropdown Lists All Active Dashboards from the Repository
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Click Default Dashboard dropdown. Verify all active dashboards from the repository are listed"
    Then User validate repository-level expected result "All active dashboards listed" for "TC34"

  @TC35
  Scenario: TC35 - Verify Admin-Selected Default Dashboard is Shown to Users When No Personal Default is Set
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Set a Default Dashboard for a user group. Ensure the user has no personal default dashboard set. Login as a user from that group. Verify the admin-selected default dashboard is displayed"
    Then User validate repository-level expected result "Admin dashboard shown when no personal default" for "TC35"

  @TC36
  Scenario: TC36 - Verify User Group Is Assigned Access Permissions for the Default Dashboard
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Open a user group and set a Default Dashboard. Assign required access permissions. Login as a user from that group. Verify the user has access to the default dashboard"
    Then User validate repository-level expected result "User has dashboard access." for "TC36"

  @TC37
  Scenario: TC37 - Verify Dashboard Priority Order (Repository > User Group(s) > User > User Default)
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Set a default dashboard at Repository level. Set a different default dashboard at User Group level. Set another default dashboard for an individual User. Set a User Default dashboard. Login as that user. Verify dashboard is shown based on priority: Repository > User Group > User > User Default"
    Then User validate repository-level expected result "Dashboard follows defined priority." for "TC37"

  @TC38
  Scenario: TC38 - Verify 'Admin Access' Automatically Selects and Disables Repository-Related Permissions
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Enable Admin Access option. Verify repository-related permissions are automatically selected. Verify those permissions are disabled for editing"
    Then User validate repository-level expected result "Permissions auto-selected & disabled" for "TC38"

  @TC39
  Scenario: TC39 - Verify Feature Sets Can Be Selected Individually
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Select individual Feature Sets. Click Save. Verify selected feature sets are applied"
    Then User validate repository-level expected result "Individual selection allowed." for "TC39"

  @TC40
  Scenario: TC40 - Verify Tooltip Message for Greyed-Out Feature Set on Hover
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Locate a greyed-out Feature Set. Hover over the greyed-out option. Verify tooltip message is displayed correctly"
    Then User validate repository-level expected result "Tooltip displayed" for "TC40"

  @TC41
  Scenario: TC41 - Pointer Cursor is Applied to Selection Menus
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to any selection menu in the page. Hover the mouse over the menu. Verify pointer cursor is displayed. Verify cursor changes correctly for all selection menus"
    Then User validate repository-level expected result "Pointer cursor shown" for "TC41"

  @TC42
  Scenario: TC42 - Verify Feature Sets Can Be Checked and Unchecked Properly
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create page. Check a Feature Set option. Uncheck the same option. Verify selection updates correctly"
    Then User validate repository-level expected result "Selection works correctly" for "TC42"

  @TC43
  Scenario: TC43 - Verify Repository Permissions Are Unchecked When 'Admin Access' Is Unselected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Enable Admin Access option. Then unselect Admin Access option. Verify repository permissions are unchecked automatically"
    Then User validate repository-level expected result "Permissions removed" for "TC43"

  @TC44
  Scenario: TC44 - Verify Tooltip Message for 'Administrative Access' Is Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Hover over Administrative Access option. Verify tooltip message is displayed"
    Then User validate repository-level expected result "Tooltip displayed." for "TC44"

  @TC45
  Scenario: TC45 - Verify 'Admin Access' Automatically Selects and Disables Repository-Related Permissions
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Select Admin Access option. Verify repository permissions are auto-selected. Verify those permissions are disabled for editing"
    Then User validate repository-level expected result "Option available" for "TC45"

  @TC46
  Scenario: TC46 - Verify Tooltip Message for Greyed-Out Feature Set on Hover
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Find a greyed-out Feature Set. Hover over it. Verify tooltip message is displayed"
    Then User validate repository-level expected result "Option available" for "TC46"

  @TC47
  Scenario: TC47 - Pointer Cursor is Applied to Selection Menus
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Navigate to the page with selection menus. Hover mouse over any selection menu. Verify pointer cursor is displayed"
    Then User validate repository-level expected result "No auto groups created." for "TC47"

  @TC48
  Scenario: TC48 - Verify Feature Sets Can Be Checked and Unchecked Properly
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Check a Feature Set. Uncheck the same Feature Set. Verify the change is reflected correctly"
    Then User validate repository-level expected result "Names displayed correctly" for "TC48"

  @TC49
  Scenario: TC49 - Verify Repository Permissions Are Unchecked When 'Admin Access' Is Unselected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Select Admin Access option. Unselect Admin Access option. Verify repository permissions are unchecked automatically."
    Then User validate repository-level expected result "Redirect to view page" for "TC49"

  @TC50
  Scenario: TC50 - Verify Tooltip Message for 'Administrative Access' Is Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Hover over Administrative Access option. Verify tooltip message is displayed"
    Then User validate repository-level expected result "tatus displayed correctly." for "TC50"

  @TC51
  Scenario: TC51 - Verify Tooltip Message for 'Admin Access' is Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository.  Go to Users & Groups menu.  Open user group create or edit page.  Hover over Admin Access option.  Verify tooltip message is displayed"
    Then User validate repository-level expected result "Active group created" for "TC51"

  @TC52
  Scenario: TC52 - Verify 'Add New Group' Option is Available on New Repository Landing Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open a new repository.  Navigate to repository landing page.  Locate Add New Group option.  Verify the option is available and visible."
    Then User validate repository-level expected result "Inactive group created" for "TC52"

  @TC53
  Scenario: TC53 - The new repository landing page should have an option to add an existing group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open a new repository.  Go to repository landing page.  Locate Add Existing Group option.  Verify the option is available and visible"
    Then User validate repository-level expected result "Menus visible as per feature" for "TC53"

  @TC54
  Scenario: TC54 - Verify Administrator and Default Groups Are Not Created Automatically with New Repository
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Create a new repository.  Open Users & Groups menu.  Check the list of user groups.  Verify Administrator group is not created automatically.  Verify Default group is not created automatically"
    Then User validate repository-level expected result "Menus not visible" for "TC54"

  @TC55
  Scenario: TC55 - Verify ‘Group Name’ Column Displays the Assigned Name of User Groups
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups list page. Check Group Name column. Verify the assigned names of user groups are displayed correctly"
    Then User validate repository-level expected result "Status updated" for "TC55"

  @TC56
  Scenario: TC56 - Verify Clicking a Group Name Redirects to the ‘View User Group’ Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups list page. Click on any Group Name. Verify it redirects to View User Group page"
    Then User validate repository-level expected result "Toggle displayed" for "TC56"

  @TC57
  Scenario: TC57 - Verify ‘Status’ Column Displays Active or Inactive Group Status
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups list page. Check Status column. Verify it shows Active or Inactive for each group"
    Then User validate repository-level expected result "Color changes correctly." for "TC57"

  @TC58
  Scenario: TC58 - Verify Group Can Be Created with Status Set to Active
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Enter group details. Set status to Active. Click Save. Verify the group is created with Active status"
    Then User validate repository-level expected result "Create page opened" for "TC58"

  @TC59
  Scenario: TC59 - Verify Group Can Be Created with Status Set to Inactive
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Enter group details. Set status to Inactive. Click Save. Verify the group is created with Inactive status"
    Then User validate repository-level expected result "Group copied" for "TC59"

  @TC60
  Scenario: TC60 - Verify Menu Visibility Based on Feature Set When Group is Active
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Ensure the user group status is Active. Assign a specific Feature Set to the group. Login as a user from that group. Verify only menus allowed in the feature set are visible"
    Then User validate repository-level expected result "Suffix added" for "TC60"

  @TC61
  Scenario: TC61 - Verify Menu Invisibility When Group is Inactive
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Set the user group status to Inactive. Assign a feature set to the group. Login as a user from that group. Verify menus related to that group are not visible"
    Then User validate repository-level expected result "Details copied" for "TC61"

  @TC62
  Scenario: TC62 - Verify Status Toggle Between Active and Inactive
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open a user group for edit. Change status from Active to Inactive. Click Save and verify update. Change status back to Active. Click Save and verify update"
    Then User validate repository-level expected result "Displayed in list" for "TC62"

  @TC63
  Scenario: TC63 - Verify Status Toggle Button Visibility on 'Create' and 'Edit' Pages
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Click Add User Group. Verify status toggle button is visible on create page. Open an existing user group for edit. Verify status toggle button is visible on edit page"
    Then User validate repository-level expected result "Name shown correctly" for "TC63"

  @TC64
  Scenario: TC64 - Verify Toggle Button Color Based on Group Status
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open user group create or edit page. Set status to Active and verify toggle color. Set status to Inactive and verify toggle color"
    Then User validate repository-level expected result "Success message shown" for "TC64"

  @TC65
  Scenario: TC65 - Verify 'Create User Group' Page Opens When 'Copy' is Selected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select an existing user group. Click Copy option. Verify Create User Group page is opened"
    Then User validate repository-level expected result "Group removed" for "TC65"

  @TC66
  Scenario: TC66 - Verify Admin Can Copy a User Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Select an existing user group. Click Copy option. Modify details if required. Click Save. Verify the user group is copied successfully."
    Then User validate repository-level expected result "Users also removed." for "TC66"

  @TC67
  Scenario: TC67 - Verify Copied Group Name Has Suffix ‘-Copy’
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select an existing user group. Click Copy option. Verify the group name is displayed with suffix “-Copy”."
    Then User validate repository-level expected result "Remove option disabled" for "TC67"

  @TC68
  Scenario: TC68 - Verify Selected Users and Feature Sets Are Copied from Original Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select an existing user group. Click Copy option. Open the copied group details. Verify selected users are same as original group. Verify feature sets are copied from original group"
    Then User validate repository-level expected result "Remove option enabled" for "TC68"

  @TC69
  Scenario: TC69 - Verify Copied User Groups Are Listed on the User Groups Listing Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Copy an existing user group. Open the user groups listing page. Verify the copied user group is displayed in the list."
    Then User validate repository-level expected result "Tooltip shown" for "TC69"

  @TC70
  Scenario: TC70 - Verify Group Name is Displayed Correctly on User Groups Listing Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups listing page. Check the Group Name column. Verify group names are displayed correctly"
    Then User validate repository-level expected result "Still available at portal" for "TC70"

  @TC71
  Scenario: TC71 - Verify Success Message Is Displayed After Copying User Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Select a user group and click Copy. Click Save to create copied group. Verify success message is displayed after copying"
    Then User validate repository-level expected result "Access revoked" for "TC71"

  @TC72
  Scenario: TC72 - Verify Admin Can Remove a User Group from the Repository
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Select a user group. Click Remove/Delete option. Confirm the action. Verify the user group is removed from the repository"
    Then User validate repository-level expected result "Group not shown." for "TC72"

  @TC73
  Scenario: TC73 - if user group removed ,users from the group are also removed if they not in a 
different  group within the repository
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Select a user group that contains users. Ensure those users are not part of any other group. Remove the selected user group. Verify users from that group are also removed from the repository"
    Then User validate repository-level expected result "Proper warning/handling" for "TC73"

  @TC74
  Scenario: TC74 - users remove option is disabled ,if user gain access from user group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Open a user who gets access through a user group. Check Remove User option. Verify remove option is disabled for that user"
    Then User validate repository-level expected result "Proper warning/handling" for "TC74"

  @TC75
  Scenario: TC75 - once user groups removed for user ,remove option is enabled
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Remove the user from all assigned user groups. Open that user details. Verify Remove User option is enabled"
    Then User validate repository-level expected result "Proper warning/handling" for "TC75"

  @TC76
  Scenario: TC76 - Tooltip for Grayed-Out 'Remove' Checkbox/Button
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Open a user with group-based access. Locate the grayed-out Remove checkbox/button. Hover over the disabled option. Verify tooltip message is displayed"
    Then User validate repository-level expected result "Proper warning/handling" for "TC76"

  @TC77
  Scenario: TC77 - Verify User Group Removed from Repository Remains Available at Portal Level
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Remove a user group from the repository. Open Portal level User Groups section. Verify the same user group is still available at portal level"
    Then User validate repository-level expected result "Proper warning/handling" for "TC77"

  @TC78
  Scenario: TC78 - Verify Feature Access is Revoked When User Group is Removed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Remove a user group from the repository. Login as a user from that group. Try to access features from that group. Verify feature access is revoked"
    Then User validate repository-level expected result "Access as per role." for "TC78"

  @TC79
  Scenario: TC79 - Verify User group List is Updated After User Group Removal
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Remove a user group. Open the user groups listing page. Verify the removed group is no longer displayed"
    Then User validate repository-level expected result "Button enabled" for "TC79"

  @TC80
  Scenario: TC80 - Deletion of a User Group Associated with Dashboards
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Identify a user group linked to dashboards. Go to Users & Groups menu. Attempt to delete that user group. Verify appropriate warning or handling for dashboard association. Confirm deletion behavior is as expected"
    Then User validate repository-level expected result "Message displayed." for "TC80"

  @TC81
  Scenario: TC81 - Deletion of a User Group Associated with MDG
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Identify a user group associated with MDG. Go to Users & Groups menu. Attempt to delete that user group. Verify appropriate warning or restriction is shown for MDG association. Confirm deletion behavior is as expected"
    Then User validate repository-level expected result "Access denied." for "TC81"

  @TC82
  Scenario: TC82 - Deletion of a User Group Associated with a Revie
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Identify a user group associated with a Review. Go to Users & Groups menu. Attempt to delete that user group. Verify appropriate warning or restriction is displayed. Confirm deletion behavior is as expected."
    Then User validate repository-level expected result "Redirect successful" for "TC82"

  @TC83
  Scenario: TC83 - Deletion of a User Group Associated with Pages
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Identify a user group associated with Pages. Go to Users & Groups menu. Attempt to delete that user group. Verify appropriate warning or restriction is displayed. Confirm deletion behavior is as expected"
    Then User validate repository-level expected result "List shown" for "TC83"

  @TC84
  Scenario: TC84 - Deletion of a User Group Associated with an ACP
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Identify a user group associated with an ACP. Go to Users & Groups menu. Attempt to delete that user group. Verify appropriate warning or restriction is displayed. Confirm deletion behavior is as expected"
    Then User validate repository-level expected result "Portal groups visible" for "TC84"

  @TC85
  Scenario: TC85 - Verify Module Access for Prolaborate Admins and Authorized Users
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as Prolaborate Admin. Open the required module. Verify admin user has full access. Login as an authorized user. Open the same module. Verify access is allowed as per permissions"
    Then User validate repository-level expected result "Linked groups shown" for "TC85"

  @TC86
  Scenario: TC86 - Verify 'Add Group' Button is Enabled Only After Group Selection
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open the page with Add Group button. Verify Add Group button is disabled by default. Select a group from the list. Verify Add Group button becomes enabled"
    Then User validate repository-level expected result "Group added" for "TC86"

  @TC87
  Scenario: TC87 - Display Message When No Groups Are Available to Add
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open Add Existing Group option. Ensure no groups are available to add. Verify proper message is displayed indicating no groups available"
    Then User validate repository-level expected result "Admin access applied" for "TC87"

  @TC88
  Scenario: TC88 - Restrict Unauthorized Users from Accessing URL
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Login as an unauthorized user. Copy a restricted page URL. Paste the URL in browser address bar. Press Enter. Verify access is denied or redirected. Verify proper unauthorized message is shown"
    Then User validate repository-level expected result "Admin access available" for "TC88"

  @TC89
  Scenario: TC89 - Clicking 'Add Existing Group' Redirects to Existing User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Navigate to repository landing page. Click Add Existing Group option. Verify it redirects to existing user group page"
    Then User validate repository-level expected result "Disabled by default" for "TC89"

  @TC90
  Scenario: TC90 - Existing User Group Page Displays User Group List
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Open existing user group page. Verify the user group list is displayed"
    Then User validate repository-level expected result "Enabled after selection." for "TC90"

  @TC91
  Scenario: TC91 - Portal-Level User Groups Displayed on Existing User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Open existing user group page. Verify portal-level user groups are displayed in the list"
    Then User validate repository-level expected result "Pagination visible" for "TC91"

  @TC92
  Scenario: TC92 - Portal-Level User Groups Associated with Repositories Are Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Open existing user group page. Verify portal-level user groups linked to repositories are displayed"
    Then User validate repository-level expected result "Group added" for "TC92"

  @TC93
  Scenario: TC93 - Add Existing Portal-Level User Groups from Existing User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Open existing user group page. Select a portal-level user group. Click Add Group button. Verify the group is added to the repository"
    Then User validate repository-level expected result "Success message shown" for "TC93"

  @TC94
  Scenario: TC94 - Repository-Level User Group Admin Access Permissions Are Applied
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository as admin. Go to Users & Groups menu. Open a repository-level user group. Enable Admin Access for the group. Login as a user from that group. Verify admin permissions are applied in the repository"
    Then User validate repository-level expected result "Name displayed." for "TC94"

  @TC95
  Scenario: TC95 - Portal-Level User Groups Have Administrative Access Permissions
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open portal as admin. Open a portal-level user group. Verify Administrative Access permissions are enabled. Login as a user from that group. Verify admin access is available at portal level"
    Then User validate repository-level expected result "Repo name shown." for "TC95"

  @TC96
  Scenario: TC96 - Verify 'Add' Button is Disabled by Default
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Navigate to the page with Add button. Verify Add button is disabled by default"
    Then User validate repository-level expected result "All names shown" for "TC96"

  @TC97
  Scenario: TC97 - Verify 'Add' Button is Enabled Only After User Group is Selected
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Navigate to the page with Add button. Verify Add button is disabled by default. Select a user group from the list. Verify Add button becomes enabled"
    Then User validate repository-level expected result "Repository removed." for "TC97"

  @TC98
  Scenario: TC98 - Verify Pagination is Displayed on the Existing User Group Page
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Open existing user group page. Verify pagination is displayed."
    Then User validate repository-level expected result "Active/Inactive shown" for "TC98"

  @TC99
  Scenario: TC99 - Verify Selected Existing Group is Added on Clicking 'Add' Button
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Select an existing user group. Click Add button. Verify the selected group is added successfully"
    Then User validate repository-level expected result "Filtered correctly" for "TC99"

  @TC100
  Scenario: TC100 - Verify Success Message is Displayed After Adding an Existing User Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Click Add Existing Group option. Select a user group and click Add. Verify success message is displayed after adding the group"
    Then User validate repository-level expected result "Filtered by status" for "TC100"

  @TC101
  Scenario: TC101 - Verify 'Group Name' Column Displays the Assigned User Group Name
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups list. Check Group Name column. Verify the assigned user group names are displayed correctly"
    Then User validate repository-level expected result "Group names displayed correctly" for "TC101"

  @TC102
  Scenario: TC102 - Verify Repository Name Associated with the User Group is Displayed
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups list page. Check Repository Name column. Verify the correct repository name is displayed for each user group"
    Then User validate repository-level expected result "Repository name displayed correctly." for "TC102"

  @TC103
  Scenario: TC103 - Verify All Associated Repository Names Are Listed for a User Group
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open the user groups list page. Check the Repository Name column for a user group. Verify all associated repository names are listed correctly"
    Then User validate repository-level expected result "All associated repositories listed" for "TC103"

  @TC104
  Scenario: TC104 - Verify Close Icon is Available and Functional in the Associated Repositroies
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open a user group with associated repositories. Locate the Close (X) icon near repository name. Click the close icon. Verify the repository is removed from the list"
    Then User validate repository-level expected result "Close icon visible and functional" for "TC104"

  @TC105
  Scenario: TC105 - Verify ‘Status’ Column Displays Active or Inactive Group Status
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. View the user groups listing page. Check the Status column. Verify each group shows Active or Inactive status correctly."
    Then User validate repository-level expected result "Status shows Active/Inactive correctly" for "TC105"

  @TC106
  Scenario: TC106 - User group name can be filtered based on search
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Locate the search/filter field. Enter a user group name. Verify the list is filtered based on the search text"
    Then User validate repository-level expected result "Search filters user groups correctly." for "TC106"

  @TC107
  Scenario: TC107 - User group status can be filtered based on selection
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "Open repository. Go to Users & Groups menu. Open status filter option. Select Active or Inactive status. Verify the user group list is filtered based on selection"
    Then User validate repository-level expected result "Status filter works correctly" for "TC107"

  @TC108
  Scenario: TC108 - Verify that the user sees the default dashboard of the repository they are associated with.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Login as a user associated with a repository. 2. Sees the dashboard after successful login."
    Then User validate repository-level expected result "The default dashboard of the associated repository is displayed." for "TC108"

  @TC109
  Scenario: TC109 - Verify that the group assigned dashboard is displayed when the user is associated with a single group.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to one group. 2. Assign a dashboard to that group. 3. Login as the user."
    Then User validate repository-level expected result "The dashboard assigned to the group is displayed on login." for "TC109"

  @TC110
  Scenario: TC110 - Verify that the dashboard of the first added group is displayed when the user belongs to multiple groups.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to Group A (first). 2. Assign a dashboard to Group A. 3. Assign the user to Group B (second). 4. Assign a different dashboard to Group B. 5. Login as the user."
    Then User validate repository-level expected result "The dashboard assigned to Group A (first-added group) is displayed." for "TC110"

  @TC111
  Scenario: TC111 - Verify that a dashboard assigned directly to the user is displayed on login.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to a repository. 2. Assign the user to one or more groups with dashboards. 3. Assign a specific dashboard directly to the user. 4. Login as the user."
    Then User validate repository-level expected result "The user-level assigned dashboard is displayed." for "TC111"

  @TC112
  Scenario: TC112 - Verify that updating the user’s dashboard changes the dashboard shown on login.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to one group. 2. Assign a dashboard A to that group. 3. Login and verify Dashboard A is displayed. 3. Update a specific Dashboard B directly to the user. 4. Logout and login again."
    Then User validate repository-level expected result "Dashboard B is displayed after re-login." for "TC112"

  @TC113
  Scenario: TC113 - Verify system behavior when no group is assigned.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to one group. 2. Assign a dashboard to that group. 3. Login and verify group Dashboard is displayed. 3. Remove user from assigned group 4. Logout and login again."
    Then User validate repository-level expected result "Repository default dashboard is displayed." for "TC113"

  @TC114
  Scenario: TC114 - Verify that the dashboard marked as Make Default by the user is displayed on login.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign the user to one group. 2. Assign a dashboard to that group.(DashboardA) 3. Login and verify group Dashboard is displayed. 4. Make Default Dashboard user him self (DashboardB)"
    Then User validate repository-level expected result "The dashboard marked as Default is displayed immediately after login." for "TC114"

  @TC115
  Scenario: TC115 - Verify dashboard priority order: User > Group > Repository.
    When User open repository
    And User click on burger menu
    And User click on the "User Groups" option under Repository Configuration
    And User execute repository-level testcase steps "1. Assign a dashboard to the repository. 2. Assign a different dashboard to the user’s group. 3. Assign another dashboard directly to the user. 4. Login as the user."
    Then User validate repository-level expected result "Dashboard priority followed:  1.User-level dashboard  2.Group-level dashboard  3.Repository-level dashboard" for "TC115"


