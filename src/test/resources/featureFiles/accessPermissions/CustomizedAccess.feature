#Author: kirankumar
Feature: This is for Access Permission

  Background:
    Given Login as "Admin"

  @TC01 @TC02 @TC03 @TC04 @TC05 @TC06 @TC07 @TC08
  Scenario: Validating Customized access

    When User open repository
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User select Customized Access radio button
    Then Customized Access should be selected
    Then PB Alert message "Settings Updated Successfully!" should be displayed
    Then Validate customized access help icon mouseover text
    Then Repository browser section should shown "Enterprise Architecture Model"
    Then Validate the user or group tap is disabled state until user choose repository browser
    Then Validate the read and collaborate access is selected by default in customized access permission
    Then Validate the apply recursively toggle button is on by default
    Then Validate add button is shown properly

  @TC09
  Scenario: TC09 Check whether user is add in user or group list when click add button

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    Then "test user1" should be listed as having access to the selected artifact

  @TC10  @TC11  @TC12  @TC13  @TC14
  Scenario: Validating Customized access

    When User open repository
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User removes "Super Admin" from artifact access permissions
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User in Access Permissions page "Super Admin"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "test" into "Review Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    Then Repository browser section should shown "LifeCycleRoadMap"
    And  User click "Cancel" button
    And  User click "Discard" in model window
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    Then Repository browser section should shown "Enterprise Architecture Model"
    And  User click "Cancel" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    Then Repository browser section should shown "Enterprise Architecture Model"
    And  User click "Cancel" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Hyperlinks" widget plus icon
    Then Repository browser section should shown "Enterprise Architecture Model"
    And  User click "Cancel" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Diagrams" widget plus icon
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC15
  Scenario: TC15 Check if the admin user shows the artifacts based on access permission or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC16
  Scenario: Check if the Registered user shows the artifacts based on access permission or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC17
  Scenario: Check if the AD user shows shows the artifacts based on access permission or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User in Access Permissions page "Autotest user"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD user"
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC18
  Scenario: Check if the AD group user shows the artifacts based on access or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User Group in Access Permissions page "AutotestGroup"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD groupuser"
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC19
  Scenario: Check if the group user shows the artifacts based on access or not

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User Group in Access Permissions page "Test2"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC20
  Scenario: Check if the identity user shows the artifacts based on access or not

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "LifeCycleRoadMap"
    And  Select User Group in Access Permissions page "kiran kumar"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    Then Repository browser section should shown "LifeCycleRoadMap"

  @TC21
  Scenario: Check if the invite user shows the artifacts based on access or not

    When User open repository
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    Then Repository browser section should shown "Local test package"

  @TC22
  Scenario: Check if the admin user can do Read, write and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC23
  Scenario: Check if the registered user can do Read, write and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC24
  Scenario: Check if the AD user can do Read, write and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Autotest user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC25
  Scenario: Check if the AD Group user can do Read, write and collaborate operation on accessed artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "AutotestGroup"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC26
  Scenario: Check if the Group user can do Read, write and collaborate operation on accessed artifacts or not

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "Test2"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC27
  Scenario: Check if the identity user can do Read, write and collaborate operation on accessed artifacts or not

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "kiran kumar"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC28
  Scenario: Check if the invited user can do Read, write and collaborate operation on accessed artifacts or not

    When User open repository
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Select User in Access Permissions page "Signup user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC29 @TC30
  Scenario: Check if admin user my Diagrams shown properly based on accessed artifacts

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC31 @TC32
  Scenario: Check if registered user my Diagrams shown properly based on accessed artifacts

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC33 @TC34
  Scenario: Check if AD user my Diagrams shown properly based on accessed artifacts

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Autotest user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD user"
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC35 @TC36
  Scenario: Check if AD group user my Diagrams shown properly based on accessed artifacts

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "AutotestGroup"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC37 @TC38
  Scenario: Check if identity user my Diagrams shown properly based on accessed artifacts

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "kiran kumar"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC39 @TC40
  Scenario: Check if group user my Diagrams shown properly based on accessed artifacts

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "Test2"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC41 @TC42
  Scenario: Check if invite user my Diagrams shown properly based on accessed artifacts

    When User open repository
    And  User select "Enterprise Architecture Model" from repository browser
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Signup user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User click top menu "Diagrams"
    Then Validate my Diagrams shown properly

  @TC43 @TC44
  Scenario: Check if the admin user can do Read and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC45 @TC46
  Scenario: Check if the registered user can do Read and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC47 @TC48
  Scenario: Check if the AD user can do Read and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Autotest user"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC49 @TC50
  Scenario: Check if the AD group user can do Read and collaborate operation on accessed artifacts or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "AutotestGroup"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC51 @TC52
  Scenario: Check if the group user can do Read and collaborate operation on accessed artifacts or not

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "Test2"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC53 @TC54
  Scenario: Check if the identity user can do Read and collaborate operation on accessed artifacts or not

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "kiran kumar"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC55 @TC56
  Scenario: Check if the invite user can do Read and collaborate operation on accessed artifacts or not

    When User open repository
    And  User select "Enterprise Architecture Model" from repository browser
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Signup user"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

#---------------------------------------------------------------------------------------------
  @TC57 @TC58
  Scenario: Check if the admin user can do Read and write operation on accessed artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC59 @TC60
  Scenario: Check if the registered user can do Read and collaborate operation on accessed artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC61 @TC62
  Scenario: Check if the AD user can do Read and write operation on accessed artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Autotest user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC63 @TC64
  Scenario: Check if the AD group user can do Read and write operation on accessed artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "AutotestGroup"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And Login as "AD groupuser"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC65 @TC66
  Scenario: Check if the group user can do Read and write operation on accessed artifacts or not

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  Select the "Dashboards" in Administrative Access
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "Test2"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC67 @TC68
  Scenario: Check if the identity user can do Read and write operation on accessed artifacts or not

    When Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User Group in Access Permissions page "kiran kumar"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC69 @TC70
  Scenario: Check if the invite user can do Read and write operation on accessed artifacts or not

    When User open repository
    And  User select "Enterprise Architecture Model" from repository browser
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "Signup user"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC71
  Scenario: Check by adding access recursively to the package and check whether the access applied recursively or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Note the artifacts under the selected package "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    Then Validate the child artifacts of the selected package is shown properly

  @TC72
  Scenario: Apply non-recursive access to a single artifact and check whether the access is applied to the child artifacts or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Note the artifacts under the selected package "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User disable the "Apply recursively" toggle
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    Then Validate the child artifacts of the selected package is not shown

  @TC73
  Scenario: Apply non-recursive access to child artifact and then apply recursive access to that parent package and check whether the parent access is applied to the child artifact or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Note the artifacts under the selected package "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User disable the "Apply recursively" toggle
    And  User click "Add" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User enable the "Apply recursively" toggle
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    Then Validate the child artifacts of the selected package is shown properly based on parent package access

  @TC74
  Scenario: Verify that system correctly combines permissions from group and user level.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User disable the "Apply recursively" toggle
    And  User click "Add" button

    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User enable the "Apply recursively" toggle
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User select from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC75
  Scenario: Apply access to inactive user group and check whether the access is applied to that group user or not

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Select User Group in Access Permissions page "Test2"
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "User Group Management" option under Portal Settings
    And  User click Edit on action column of "Test2" Group
    And  User disable the "Group Status" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should not accessible inactive usergroup access "TC75 Apply access to inactive user group and check whether the access is applied to that group user or not"

  @TC76
  Scenario: Apply read and write access to group level and read and collaborate to user level && check whether user can able to do read write and collaborate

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
    And  User enter "Test2" into "Name *"
    And  Add user in group "test user1"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Select User Group in Access Permissions page "Test2"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User removes "Test2" from artifact access permissions
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User removes "test user1" from artifact access permissions
    And  Select User Group in Access Permissions page "Test2"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC79
  Scenario: Check if the user can get add the element option to Prolaborate only when the user has write access

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Select User in Access Permissions page "test user1"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  Select artifact in repository browser "Enterprise Architecture Model"
    Then Add element option should not visible to the user
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User removes "test user1" from artifact access permissions
    And  Select User in Access Permissions page "test user1"
    And  User open permission selector dropdown in Access Permissions page
    And  User select from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Add" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Select artifact in repository browser "Enterprise Architecture Model"
    Then Add element option should be visible to the user