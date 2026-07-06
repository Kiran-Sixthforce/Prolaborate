#Author: kirankumar
@Configure_Defaultdashboard_to_Group
Feature: UserGroup in Repository TestCase

  Background:
    Given User login as admin

  @tag1
  Scenario: TC01 Check if the default dashboard set to the user group is visible to the Dashboard of Registered user and TC06 Check if the default dashboard set to the user group is properly visible in default dashboard field

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And User click on "Add User"
    And User enter the user credentials (userNo 4)
    And User click on "Save"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And User create dashboard "testDashboard1"
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And User click on "Create User Group"
    And User enter a groupname "Test1"
    And User select default dashboard "testDashboard1"
    And User add the users in group (registeredUser 4)
    And User click on "Save"
    Then Default dashboard set to the user group is properly visible in default dashboard field (groupName "Test1") (dashboard "testDashboard1") (row 43) "TC06 Check if the default dashboard set to the user group is properly visible in default dashboard field"
    And Logout the user
    And Login the added user (registeredUser 4)
    And Skip OTP authenticator
    Then Default dashboard set to the user group is visible to the Dashboard of Registered user (registeredUser 4) (dashboard "testDashboard1") (row 38) "TC01 Check if the default dashboard set to the user group is visible to the Dashboard of Registered user"

  @tag2
  Scenario: TC02 Check if the default dashboard set to the user group is visible to the Dashboard of AD group
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And User click on "Active Directory Groups"
    And User click on "Add Group"
    And Select the active directory domain
    And Select the group by search in advanced search ("Jeff_Group")
    And User click on "Add Groups"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And User create dashboard "testDashboard2"
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And User click on "Create User Group"
    And User enter a groupname "Test2"
    And User select default dashboard "testDashboard2"
    And User add the users in group (ADgroup "Jeff_Group")
    And User click on "Save"
    And Logout the user
    Then Default dashboard set to the user group is visible to the Dashboard of ADgroup (ADgroupuser "aduser01") (dashboard "testDashboard2") (row 39) "TC02 Check if the default dashboard set to the user group is visible to the Dashboard of AD group"

  @tag3
  Scenario: TC03 Check if the default dashboard set to the user group is visible to the Dashboard of AD group user
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And User click on "Active Directory Groups"
    And User click on "Add Group"
    And Select the active directory domain
    And Select the group by search in advanced search ("Jeff_Group")
    And User click on "Add Groups"
    And Logout the user
    And Login as "AD groupuser"
    And Logout the user
    And User login as admin
    And  User click on burger menu
    And User click "Repositories" under portal settings
    And User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And User create dashboard "testDashboard3"
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And User click on "Create User Group"
    And User enter a groupname "Test3"
    And User select default dashboard "testDashboard3"
    And User add the users in group (ADgroupUser "AD Testing")
    And User click on "Save"
    And Logout the user
    Then Default dashboard set to the user group is visible to the Dashboard of ADgroupuser (ADgroupUser "aduser01") (dashboard "testDashboard3") (row 40) "TC03 Check if the default dashboard set to the user group is visible to the Dashboard of AD group user"

  @tag4
  Scenario: TC04 Check if the default dashboard set to the user group is visible to the Dashboard of AD user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And User click on "Add User"
    And User click on "Add Active Directory User"
    And Select the active directory domain
    And Select the active directory user "abdul"
    And User click on "Add Users"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And User create dashboard "testDashboard4"
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And User click on "Create User Group"
    And User enter a groupname "Test4"
    And User select default dashboard "testDashboard4"
    And User add the users in group (ADuser "abdul abdul")
    And User click on "Save"
    And Logout the user
    Then Default dashboard set to the user group is visible to the Dashboard of ADuser (ADuser "abdul") (dashboard "testDashboard4") (row 41) "TC04 Check if the default dashboard set to the user group is visible to the Dashboard of AD user"

  @tag5
  Scenario: TC05 Check if the default dashboard set to the user group is visible to the Dashboard of SAML user

    When Logout the user
    And User login with sso
    And Logout the user
    And User login as admin
    And  User click on burger menu
    And User click "Repositories" under portal settings
    And User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And User create dashboard "testDashboard5"
    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And User click on "Create User Group"
    And User enter a groupname "Test5"
    And User select default dashboard "testDashboard5"
    And User add the users in group (SAMLuser "kiran kumar")
    And User click on "Save"
    And Logout the user
    And User login with sso
    Then Default dashboard set to the user group is visible to the Dashboard of SAMLuser (SAMLuser "kiran kumar") (dashboard "testDashboard5") (row 42) "TC05 Check if the default dashboard set to the user group is visible to the Dashboard of SAML user"