#Author: kirankumar

Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"

  @TC01 @TC02 @TC03 @TC11
  Scenario: Add Active Directory user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    Then PB Alert message "Active Directory user added successfully!" should be displayed
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Users page table should contain added user "Autotest user"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Users page table should contain added user "Autotest user"

  @TC04
  Scenario: Check if the default group is assigned to the AD user While adding

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user with UserGroupMembership "Administrators"
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "Administrators" Group
    Then Validate added users should be selected "Autotest user" "Check if the default group is assigned to the AD user While adding"

  @TC05 @TC06 @TC07
  Scenario: Active Directory Groups list in the Repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    Then PB Alert message "Active Directory group added successfully!" should be displayed
    And  User click "Active Directory Groups" in breadcrumbs
    Then Active Directory Groups page table should contain added user "AutotestGroup"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Active Directory Groups" button
    Then Active Directory Groups page table should contain added user "AutotestGroup"

  @TC08 @TC09
  Scenario: Active Directory Group user is added to the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Users page table should contain added user "Autotest groupuser"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Users page table should contain added user "Autotest groupuser"

  @TC10
  Scenario: TC10 Check if the AD Group is assigned default user group while adding

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group with UserGroupMembership "Administrators"
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "Administrators" Group
    Then Validate added users should be selected "AutotestGroup" "TC10 Check if the AD Group is assigned default user group while adding"

#		-----------------------------------------------
#		Add Existing Users
#   -----------------------------------------------
  @TC01 @TC02 @AddExistingUser
  Scenario: To Check whether all Repository have Add Existing User option

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    Then Add Existing User Tab option should be available near Add User Tab "TC01 Check whether Add Existing User option is available for Repository"
    And  User click "Add Existing Users" button
    Then Add Existing Users page should be shown "TC02 Check whether Add Existing User Tab is Displayed when clicked on Add Existing User"

  @TC03 @TC04 @TC05 @TC06 @TC07 @TC11 @TC12 @TC21 @TC27 @TC36 @AddExistingUser
  Scenario: Validating search option

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Search option should be shown "TC03 Check whether Search option is available"
    Then Validating search results shown properly based on username "TC04 Check whether Search shows results based on User Name"
    Then Validating search results shown properly based on mail "TC05 Check whether Search shows results based on Email"
    Then Validating search results shown properly based on type "TC06 Check whether Search shows results based on Type of User"
    Then Validating search results shown based on search content contains "TC07 Check whether it shows results based on search content contains"
    Then Validate username is not clickable
    Then Validate column search results is shown properly based on search (column 2) (searchContent 1) "TC21 Check whether Search Option based on User Name  Below  User Name Column should display results as per search"
    Then Validate column search results is shown properly based on search (column 3) (searchContent 2) "TC27 Check whether Search Option based on Email  Below  Email Column should display results as per search"
    Then Validate type column search results is shown properly based on search (searchContent "Prolaborate Admin") "TC36 Check whether Search Option based on Type of User  Below  Type of User Column should display results as per search"

  @TC08 @TC09 @TC10 @TC75 @TC76 @TC77 @TC78 @AddExistingUser
  Scenario: Checking Pagination in add existing user list page

    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User open Number of rows to show by default dropdown
    And  User select from dropdown "10"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 30)
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Pagination option should be shown "TC08 check if pagination options is shown properly"
    Then Validate the user can able to change pagination value to 20
    Then Validate the user limit is reached 10 then balance user is shown in next page "TC10 Check whether it shown list based on chose pagination value"
    Then Validate Next and previous should be shown "TC75 Check whether Next/previous  Page Option is Available"
    Then Validate next and previous button redirect to respective page "TC76 Check whether Next/previous Page directs respective page when clicked"
    Then Validate FirstPage FinalPage Option is shown "TC77 Check whether First Page/Final Page Option is Available"
    Then Validate FirstPage FinalPage directs respective page when clicked "TC78 Check whether First Page/Final Page directs respective page when clicked"

  @TC18 @TC19 @TC20 @TC24 @TC25 @TC26 @TC33 @TC34 @TC35 @AddExistingUser
  Scenario: checking Sorting in add existing user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal for checking sort option (i = 3)
      | A | B | C | D |
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then The following Users table headers should be sortable
      | User Name |
      | Email     |
      | Type      |
    And  User click column header "User Name"
    Then Validate list should be ascending order in User Name column in Add Existing Users page
    And  User click column header "User Name"
    Then Validate list should be descending order in User Name column in Add Existing Users page
    And  User click column header "Email"
    Then Validate list should be ascending order in Email column in Add Existing Users page
    And  User click column header "Email"
    Then Validate list should be descending order in Email column in Add Existing Users page
    And  User click column header "Type"
    Then Validate list should be ascending order in Type column in Add Existing Users page
    And  User click column header "Type"
    Then Validate list should be descending order in Type column in Add Existing Users page


  @TC13 @TC14 @TC15 @TC16 @TC17 @AddExistingUser
  Scenario: Checking another repository users shown in add existing user list page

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
    And  User click on the "SAML Single Sign On" option under Portal Settings
    And  User open select profile dropdown
    And  User select from dropdown "Demo_ACP"
    And  User enter "123456" into "Certificate Password *"
    And  User click "Save" button

    And  User click prolaborate header
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button

    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button

    And  User click "Users" in breadcrumbs
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button

    And  Sign out the user

    And  Login as "SAML User"
    And  Sign out the user

    And  Login as "Admin"

    And  User open "Test Repository2" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Add Existing Users page table should contain added user "test user"
    Then Add Existing Users page table should contain added user "Autotest user"
    Then Add Existing Users page table should contain added user "AutotestGroup"
    Then Add Existing Users page table should contain added user "kiran kumar"

  @TC44 @TC45 @TC46 @TC47 @TC48 @TC49 @TC50 @TC51 @AddExistingUser
  Scenario: checking checkbox in add existing user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Validate select all checkbox should be shown "TC44 Check whether  select all CheckBox is available in add existing user list page"
    Then Validate individual checkbox should be shown for users "TC45 Check whether individual CheckBox is available for users in the list"
    Then All user should be selected and unselected by using table header checkbox
    And  User performs browser action Refresh
    Then Validate user should be able to select individual user "TC48 Check whether users are selected when check box is selected"
    And  User performs browser action Refresh
    Then Validate user should be able to unselect individual user "TC49 Check whether users are unselected when check box is unselected"
    And  User performs browser action Refresh
    Then Validate selected user count option should be shown "TC50 Check whether No of selected user option is available"
    Then Validate selected user count should be properly shown "TC51 Check whether No of selected users are displayed properly when selected"

  @TC55 @TC62 @AddExistingUser
  Scenario: Checking user group membership in add existing user list page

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
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Add Existing User page should contain User Group Membership dropdown "TC55 Check whether User Group Membership Dropdown box is available"
    Then User Group Membership dropdown should list the groups which is associated with repository "Test Repository"

  @TC63 @TC64 @TC66 @TC67 @TC68 @AddExistingUser
  Scenario: Adding user to Repository from Add Existing Users Page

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
    And  User click on the "SAML Single Sign On" option under Portal Settings
    And  User open select profile dropdown
    And  User select from dropdown "Demo_ACP"
    And  User enter "123456" into "Certificate Password *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click "Users" in breadcrumbs
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open "Test Repository2" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Validate add users button should be shown "TC63 Check whether Add User button is available"

    And  User select checkbox of "test user" in table
    And  User click "Add Users" button
    Then Users page table should contain added user "test user"

    And  User click "Add User" button
    And  User click "Add Existing Users" button
    And  User select checkbox of "Autotest user" in table
    And  User click "Add Users" button
    Then Users page table should contain added user "Autotest user"

    And  User click "Add User" button
    And  User click "Add Existing Users" button
    And  User select checkbox of "kiran kumar" in table
    And  User click "Add Users" button
    Then Users page table should contain added user "kiran kumar"

    And  User click "Add User" button
    And  User click "Add Existing Users" button
    And  User select checkbox of "AutotestGroup" in table
    And  User click "Add Users" button
    And  User click "Active Directory Groups" button
    Then Active Directory Groups page table should contain added user "AutotestGroup"

#	-----------------------------------------------
#    Add Users
#   -----------------------------------------------

  @TC01 @AddUser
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

  @TC02 @AddUser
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

  @TC03 @AddUser
  Scenario: TC03 Check if the user is added when there is no default dashboard is chose

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    Then Added User should be available in Table

  @TC05 @AddUser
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

  @TC06 @TC07 @AddUser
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
    And  User click "Import" in model window
    Then Added User should be available in Table

  @TC08 @TC17 @AddUser
  Scenario: TC17 Invite user to a repository and check whether the invited user list listed in Invited collaborators list,
  TC08 Check if the new user is added with the email ID of Invited Collaborator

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
    And  User click "Invited Collaborators" button
    Then Added user should listed in Users table "test@prolaborate.local"

  @TC09 @AddUser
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

  @TC10 @AddUser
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

  @TC11 @AddUser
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
    And  User click "Save" in model window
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

  @TC12 @AddUser
  Scenario: TC12 Check if the add user cannot be done by leaving the mandatory fields empty

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  Select User Group Membership "Administrators"
    And  Select Default Dashboard "Prolaborate - Start Here"
    And  User click "Save" button
    Then Mandatory fields error message should displayed

  @TC13 @AddUser
  Scenario: TC13 Check if the user cannot be added when the email is specified without domain

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the email without specified domain
    And  User click "Save" button
    Then Email field error message should displayed for without domain

  @TC14 @AddUser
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
    And  User click "Save" in model window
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

  @TC15 @AddUser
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
#    Then User should be see active user groups in dropdown

  @TC16 @AddUser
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

#	-----------------------------------------------
#   Delete Users
#   -----------------------------------------------

  @TC01 @TC02 @TC03 @DeleteUser
  Scenario: Validating Remove From Repository user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click More on action column of "test user" User
    And  User click "Remove" link
    Then Confirmation PopUp window should be displayed for Remove user from Repository
    And  User click "Remove" in model window
    Then User should be not listed in users table "test user"
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select "Enterprise Architecture Model" from repository browser
    Then User and UserGroup dropdown in access permissions page should not list "test user" User

  @TC04 @DeleteUser
  Scenario: TC04 Check if the removed users access permissions are removed

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select "Enterprise Architecture Model" from repository browser
    And  Select User in Access Permissions page "test user"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "test user" User
    And  User click "Remove" link
    And  User click "Remove" in model window
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select "Enterprise Architecture Model" from repository browser
    Then User should not listed in access control list in access permission page "test user"

  @TC06 @DeleteUser
  Scenario: TC06 Check if the user is removed from the existing Review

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
    And  User create one review with added user
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "test user" User
    And  User click "Remove" button
    And  User click "Remove" in model window
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  Open review "demo"
    Then Added user should be removed from the existing Review

  @TC07 @DeleteUser
  Scenario: TC07 Check if the user removed from a repository wont have access to that repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should redirected to default dashboard page "Prolaborate - Start Here"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "testuser" User
    And  User click "Remove" button
    And  User click "Remove" in model window
    And  Sign out the user
    And  Login as "testuser"
    Then User should redirected to Welcome to Prolaborate Page

  @TC08 @DeleteUser
  Scenario: TC08 Check if the user removed from the Repository is still visible in the List of Prolaborate Users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click More on action column of "testuser" User
    And  User click "Remove" button
    And  User click "Remove" in model window
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Added User should be available in Table

  @TC09 @DeleteUser
  Scenario: TC09 Check if we are able to delete a user from Repository by selecting the check box

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User select checkbox of "testuser" in table
    And  User click "Remove" button
    And  User click "Remove Anyway" in model window
    Then User should be not listed in users table "test user"

  @TC10 @DeleteUser
  Scenario: TC10 Check if we are abe to delete multiple users from the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Remove" button
    And  User click "Remove Anyway" in model window
    Then "test user1,test user2" should not exist in table "Users" column 2

  @TC11 @DeleteUser
  Scenario: TC11 Check if a admin user can delete another admin user in the repository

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
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Admin user should able to delete admin user "test user2"

#	-----------------------------------------------
#   Get Users Details
#   -----------------------------------------------

  @TC01 @GetUserDetail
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
    And  User click "Save" in model window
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

  @TC02 @GetUserDetail
  Scenario: TC02 Check if the Prolaborate Start here dashboard is shown under Default Dashboard label when the user added without any default dashboard

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    Then Chosen dashboard should be show under default dashboard "Prolaborate - Start Here"

  @TC05 @GetUserDetail
  Scenario: TC05 Check if the Time Zone is by default showing as (UTC) Coordinate Universal Time

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    Then Default time zone should be shown under the time zone

  @TC06 @TC07 @TC08 @GetUserDetail
  Scenario: TC06 TC07 TC08 Check if the Email ID , First Name and Last Name of the user is Properly visible

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    Then Email ID , First Name and Last Name of the user should be visible "test" "user" "testuser@mail.com"

#   -----------------------------------------------
#   Users Table
#   -----------------------------------------------

  @TC01 @TC02 @TC03 @TC04 @TC08 @TC09 @UserTable
  Scenario: Validating Registered and Admin user Listed Properly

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
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User disable the "User Status" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Validate user is listed with name "test user1", email "testuser1@mail.com", type "Prolaborate Admin" and status "Active"
    Then Validate user is listed with name "test user2", email "testuser2@mail.com", type "Registered User" and status "Inactive"

  @TC05 @UserTable
  Scenario: TC05 Check if the Type shows Active Directory User for the AD user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Validate user is listed with name "Autotest user", email "autotestuser@mail.com", type "Active Directory User" and status "Active"

  @TC06 @UserTable
  Scenario: TC06 Check if the Type shows Active Directory Group User when the AD group user is added

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Validate user is listed with name "Autotest groupuser", email "autotestgroupuser@mail.com", type "Active Directory Group User" and status "Active"

  @TC07 @UserTable
  Scenario: TC07 Check if the Type shows Identity User if the SSO user is added

    When User open repository
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Validate user is listed with name "kiran kumar", email "kiran.elangovan@6thforce.com", type "Identity Provider User" and status "Active"

  @Pagination_in_repository_user_list @UserTable
  Scenario: checking Pagination in repository user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Pagination option should be shown "TC01 check if pagination options is shown properly"
#    Change form 10 to 20
    Then The pagination should be by default "20" "TC02 check if pagination number of user in a table limit is upto 10 by default"
    Then Validate the user can able to change pagination value to 10
    #Then Validate the user can able to change pagination value "TC03 check if user can change the number of user value in pagination dropdown"
    #Change from 100 to 50
    And  Adding multiple number of users in portal (i = 50)
#    Change form 10 to 20
    Then Validate the user limit is reached 20 then balance user is shown in next page "TC04 check if user limit reached to 10,then balance users move to next page and shown as two page"
    # Change from 20 to 30
    Then Validate if user select pagination option 30,user list shown based on pagination "TC05 check if user select value 10 to 20 ,then number of user shown upto 20 if available"
#    Change from 100 to 50
    Then Validate if user select pagination option 50,user list shown based on pagination "TC06 check if user increase select value upto 100 maximum and 10 decrease value  to 10 minimum"
    Then Validate Next and previous should be shown "TC07 check if user switch from one page to another page you want ,by simply click on next or page number you shown"
    Then Validate next and previous button redirect to respective page "TC07 check if user switch from one page to another page you want ,by simply click on next or page number you shown"

  @Repository_membership_in_repository_user_list @UserTable
  Scenario: checking Repository Membership in repository user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Repository membership column should be shown "TC01 check if  Repository Membership column is available in user datatable"
    Then Repository Membership column should have Edit option for all users
    And  User click "Add User" button
    And  User enter the user credentials
    And  Select User Group Membership "Administrators"
    And  User click "Save" button
    And  User click RepositoryMembership edit icon of "test user" User
    Then Validate assigned group should be displayed in dropdown field of respective repository in repository membership window "Test Repository" "Administrators" "Verify that the default dashboard selected at the time of creation is displayed in the dropdown field"
    And  Remove group "Administrators" for "Test Repository" in Repository Membership window
    And  User click "Save" in model window
    Then PB Alert message "Repository Membership saved successfully!" should be displayed

  @SearchField @UserTable
  Scenario: check search option in repository user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then Search option should be shown "TC01 check if in users module  user search options is available"
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
    Then Validating search results shown properly based on username "TC03 check if based on value enter in search options ,only shown in datatable"
    And  User click "Add User" button
    And  User enter the valid user credentials "@" "$"
    And  User click "Save" button
    Then List will be shown based on search with special character "@" "$" "TC02 check if user can enter all kind of  special character in search text successful"
    Then Proper message should shown for no match for search "No Users were found to match your search"

# -----------------------------------------------
# Update Users
# -----------------------------------------------

  @TC01 @TC03 @UpdateUser
  Scenario: TC01 Check if we are able to edit and save the First name of the registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "testUpdate" into "First Name"
    And  User click "Save" button
    Then Validate user is listed with name "testUpdate user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC02 @TC04 @UpdateUser
  Scenario: TC02 Check if we are able to edit and save the last name of the registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "userUpdate" into "Last Name"
    And  User click "Save" button
    Then Validate user is listed with name "test userUpdate", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC07 @UpdateUser
  Scenario: TC07 Check if the Updated First Name is visible in the users Profile

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "testUpdate" into "First Name"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on Header Profile icon
    And  User click "My Profile" button
    Then Updated name should be visible in users profile "testUpdate user"

  @TC08 @UpdateUser
  Scenario: TC08 Check if the updated last Name is visible in the users Profile

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "userUpdate" into "Last Name"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on Header Profile icon
    And  User click "My Profile" button
    Then Updated name should be visible in users profile "test userUpdate"

  @TC09 @TC10 @TC11 @TC12 @UpdateUser
  Scenario: Update the email address of a registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "testuserUpdate@mail.com" into "Email"
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuserUpdate@mail.com", type "Registered User" and status "Active"
    And  Sign out the user
    And  Login as "testuserUpdate@mail.com"
    Then Set Password window should be shown
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on Header Profile icon
    And  User click "My Profile" button
    Then Updated mailId should be visible in users profile "testuserUpdate@mail.com"

  @TC13 @TC14 @UpdateUser
  Scenario: Update Default Dashboard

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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "test user" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC15 @UpdateUser
  Scenario: TC15 Check if we are not allowed to edit the Name and Email for AD users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Autotest user" User
    Then User should not able to edit the name and email

  @TC16 @UpdateUser
  Scenario: TC16 Check if we are not allowed to edit the Name and Email for the SAML users

    When User open repository
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "kiran kumar" User
    Then User should not able to edit the name and email

  @TC17 @UpdateUser
  Scenario: TC17 Check if the Default Dashboard updated for the AD user is visible in their account Dashboards page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Autotest user" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "AD user"
    Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC18 @UpdateUser
  Scenario: TC18 Check if the Default Dashboard updated for the SAML user is visible in their account

    When User open repository
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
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
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "kiran kumar" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open "Test Repository" Repository in Repositories page
    Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC32 @TC33 @UpdateUser
  Scenario: Update the User Groups Membership from the edit Repository membership window.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click RepositoryMembership edit icon of "test user" User
    And  Select group "Administrators" for "Test Repository" in Repository Membership window
    And  User click "Save" in model window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Associated repositories should be listed in repository page "Test Repository,Test Repository2"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click RepositoryMembership edit icon of "test user" User
    And  Remove group "Administrators" for "Test Repository" in Repository Membership window
    And  User click "Save" in model window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    Then User should not have all repository menu access