#Author: kirankumar
@Add_ADusers_to_Repository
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