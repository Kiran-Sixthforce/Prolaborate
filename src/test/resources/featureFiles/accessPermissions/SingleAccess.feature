#Author: kirankumar
@AccessPermission
Feature: This is for Access Permission

  Background:
    Given Login as "Admin"

  @TC01 @TC02 @TC03 @TC04 @TC05 @TC06 @TC07
  Scenario: Validating single access

    When User open repository
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User select Single Access radio button
    Then PB Alert message "Settings Updated Successfully!" should be displayed
    Then Single Access should be selected
    Then Validate single access help icon mouseover text "TC03 Verifying the single access help icon mouse over text is shown properly"
    Then Validate select field shown all access by default "TC04 Check the selected field is shown all access by default(read,write,collaborate)"
    Then Validate apply button show properly
    And  User click Home Button
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC08 @TC09
  Scenario: Validating single access

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "test" into "Review Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    Then Repository browser section should shown "Enterprise Architecture Model"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Discard" in model window
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC10
  Scenario: Check if the repository browser in reports shows all the artifacts based on sections or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC11
  Scenario: Check if the repository browser in hyper link widget shows all the artifacts based on sections or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Hyperlinks" widget plus icon
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC12
  Scenario: Check if the repository browser in Diagram widget shows all the artifacts based on sections or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget plus icon
    Then Repository browser section should shown "Enterprise Architecture Model"

  @TC13
  Scenario: Check whether the super admin can able to do all the operation properly

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click Home Button
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC14 @TC20
  Scenario: Validating Single access Read, Write, Collaborate for Admin user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC15 @TC21
  Scenario: Validating Single access Read, Write, Collaborate for Registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC16 @TC22
  Scenario: Validating Single access Read, Write, Collaborate for AD user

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
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC17  @TC23
  Scenario: Validating Single access Read, Write, Collaborate for AD group user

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
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC18 @TC24
  Scenario: Validating Single access Read, Write, Collaborate for identity user

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Customized Access radio button
    And  User select Single Access radio button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC19  @TC25
  Scenario: Validating Single access Read, Write, Collaborate for invite user

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User click Home Button
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    Then Validate user access with permissions "Read,Write,Collaborate"

  @TC26 @TC27
  Scenario: Validating the read and write operations only can be performed admin user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC28 @TC29
  Scenario: Validating the read and write operations only can be performed for registered users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC30 @TC31
  Scenario: Validating the read and write operations only can be performed for AD users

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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC32 @TC33
  Scenario: Validating the read and write operations only can be performed for AD group users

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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC34 @TC35
  Scenario: TC35 TC34 Apply Read and Write access and check whether the identity user can do read and write operation alone or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC36 @TC37
  Scenario: Validating the read and write operations only can be performed for invite users

    When User open repository
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Invite user via email
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Write"

  @TC38 @TC39
  Scenario: Validating the read and collaborate operations only can be performed admin user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC40 @TC41
  Scenario: Validating the read and collaborate operations only can be performed for registered users
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC42 @TC43
  Scenario: Validating the read and collaborate operations only can be performed for AD users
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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC44 @TC45
  Scenario: Validating the read and collaborate operations only can be performed for AD group users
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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC46 @TC47
  Scenario: TC46 TC47 Apply Read and collaborate access and check whether the identity user can do read and collaborate operation alone or not
    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC48 @TC49
  Scenario: Validating the read and collaborate operations only can be performed for invite users

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User click "Apply" button
    And  User click Home Button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Invite user via email
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read,Collaborate"

  @TC50 @TC51
  Scenario: Validating the read operations only can be performed admin user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "test user1" User
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC52 @TC53
  Scenario: Validating the read operations only can be performed for registered users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC54 @TC55
  Scenario: Validating the read operations only can be performed for AD users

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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD user"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC56 @TC57
  Scenario: Validating the read operations only can be performed for AD group users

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
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "AD groupuser"
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC58 @TC59
  Scenario: TC58 TC59 Apply Read access and check whether the identity user can do read operation alone or not

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the artifacts under the sections
    And  User click on burger menu
    And  Sign out the user
    And  Login as "SAML User"
    And  User open repository
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC60 @TC61
  Scenario: Validating the read operations only can be performed for invite users

    When User open repository
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  Invite user via email
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    And  User open permission selector dropdown in Access Permissions page
    And  User unselect from dropdown "Write"
    And  User unselect from dropdown "Collaborate"
    And  User click "Apply" button
    And  Sign out the user
    And  Get the invite link from mail
    And  Fill the porlaborate registration
    And  User click on Header Profile icon
    And  User click "Login as user" button
    And  Login as "inviteUser"
    And  User click "Skip for now" link
    And  User expand the "Local test package"
    And  Select artifact in repository browser "Actork"
    Then Validate user access with permissions "Read"

  @TC62
  Scenario: Verify that the read access check box is selected by default and disabled condition

    When User open repository
    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  User select Single Access radio button
    Then Read check box should be selected and Disable by default