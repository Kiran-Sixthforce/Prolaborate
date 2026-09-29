#Author: kirankumar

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

# -----------------------------------------------
# Delete User
# -----------------------------------------------
  @TC01
  Scenario: TC01 Delete the user from portal user management and check whether it is fully deleted from the Prolaborate application are not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User select checkbox of "test user" in table
    And  User click "Delete" button
    And  User click "Delete Anyway" in model window
    Then "test user" should not exist in table "Users" column 2
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then "test user" should not exist in table "Users" column 2

  @TC02
  Scenario: TC02 Delete the user from the portal user management and check if the confirmation model window occurs or not

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click More on action column of "test user" User
    And  User click "Delete" button
    Then Confirmation PopUp window should be displayed for Delete user from Portal

  @TC03
  Scenario: TC03 Check if the user is removed from the Access Permissions users list

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select "Enterprise Architecture Model" from repository browser
    Then User and UserGroup dropdown in access permissions page should list "test user" User
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "Delete" button
    And  User click "Delete" in model window
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select "Enterprise Architecture Model" from repository browser
    Then User and UserGroup dropdown in access permissions page should not list "test user" User

  @TC04
  Scenario: TC04 Check if the user is removed from the User Group

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  Add user in group "test user"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "Delete" button
    And  User click "Delete" in model window
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click Edit on action column of "testUserGroup" Group
    Then Edit User Group page should not list user "test user"

  @TC05
  Scenario: TC05 Check if the user is removed from the existing Review

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "demo" into "Review Name *"
    And  User create one review with added user
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "Delete" button
    And  User click "Delete" in model window
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  Open review "demo"
    Then Added user should be removed from the existing Review

  @TC06
  Scenario: TC06 Check if we are abe to delete multiple users from the portal

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User click "Save" button
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Delete" button
    And  User click "Delete Anyway" in model window
    Then "test user1,test user2" should not exist in table "Users" column 2
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then "test user1,test user2" should not exist in table "Users" column 2

  @TC07
  Scenario: TC07 Check if a admin user can delete another admin user in the portal

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Admin user should able to delete admin user "test user2"

# -----------------------------------------------
# Get Users Details
# -----------------------------------------------

  @TC01
  Scenario: Validating the add user details in edit user page

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    Then Email ID , First Name and Last Name of the user should be visible "test" "user" "testuser@mail.com"
    Then The toggle status of "Status" in edit user page for "test user" should be "Active"
    Then The toggle status of "Manage Account Access" in edit user page for "test user" should be "Unblock"
    Then The toggle status of "Make Super Admin" in edit user page for "test user" should be "Yes"
    Then MFA Enforced toggle state label should be No
    Then The toggle status of "Require EA Authentication" in edit user page for "test user" should be "No"

  @tag2
  Scenario: Validating the add ADuser details in edit user page

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "Autotest user" User
    Then User should not able to edit the name and email
    Then Email ID , First Name and Last Name of the user should be visible "Autotest" "user" "autotestuser@mail.com"

  @tag3
  Scenario: Validating the add SAMLuser details in edit user page

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "kiran kumar" User
    Then Email ID , First Name and Last Name of the user should be visible "kiran" "kumar" "kiran.elangovan@6thforce.com"

# -----------------------------------------------
# Users Table
# -----------------------------------------------

  @TC01
  Scenario: TC01 Check if the added registered user listed properly with email,username,type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC02
  Scenario: TC02 Check if the added admin user listed properly with email,username,type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuser@mail.com", type "Prolaborate Admin" and status "Active"

  @TC03
  Scenario: TC03 Check if the added ADuser listed properly with email,username,type,license type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Validate user is listed with name "Autotest user", email "autotestuser@mail.com", type "Active Directory User" and status "Active"

  @TC04
  Scenario: TC04 Check if the added ADgroupuser listed properly with email,username,type,license type,status

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Validate user is listed with name "Autotest groupuser", email "autotestgroupuser@mail.com", type "Active Directory Group User" and status "Active"

  @TC05
  Scenario: TC05 Check if the added SAMLuser listed properly with email,username,type,license type,status

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then Validate user is listed with name "kiran kumar", email "kiran.elangovan@6thforce.com", type "Identity Provider User" and status "Active"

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
    Then Repository Membership column should have View option for all users
    And  User click RepositoryMembership view icon of "test user" User
    Then Validate Repository Membership window should be appeared for "test user" "TC03 Check if edit option is redirect to respective model window"
    Then Validate all active repositories should be shown in Repository Membership window "TC04 Check Repository membership model window shows repository list"
    And  User click "Close" in model window
    Then Validate the repository membership window is disappeared when click close button

# -----------------------------------------------
# Update Users
# -----------------------------------------------

  @TC01 @TC02
  Scenario: TC01 TC02 Update First name of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "testUpdate" into "First Name"
    And  User click "Save" button
    Then Validate user is listed with name "testUpdate user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC03
  Scenario: TC03 Update Last name of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "userUpdate" into "Last Name"
    And  User click "Save" button
    Then Validate user is listed with name "test userUpdate", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC04 @TC05
  Scenario: TC04 TC05 Update mail of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enter "testuserUpdate@mail.com" into "Email"
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuserUpdate@mail.com", type "Registered User" and status "Active"

  @TC06
  Scenario: TC06 Update status of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User disable the "User Status" toggle
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuser@mail.com", type "Registered User" and status "Inactive"

  @TC07
  Scenario: TC07 Check if the user can edit the non-editable fields

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "Autotest user" User
    Then User should not able to edit the name and email

  @TC08
  Scenario: TC08 Update role of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click Edit on action column of "test user" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    Then Validate user is listed with name "test user", email "testuser@mail.com", type "Prolaborate Admin" and status "Active"

  @TC09
  Scenario: TC09 Update temporary password of user and check whether it is updated properly

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User performs browser action Refresh
    And  User click More on action column of "test user" User
    And  User click "Set Temporary Password" button
    And  User enter "Welcome@4321" into "Password *"
    And  User enter "Welcome@4321" into "Confirm Password *"
    And  User click "Set" in model window
    Then PB Alert message "Password updated successfully!" should be displayed
    And  Sign out the user
    Then Validate the user can able to login by temporary password "Welcome@4321"
