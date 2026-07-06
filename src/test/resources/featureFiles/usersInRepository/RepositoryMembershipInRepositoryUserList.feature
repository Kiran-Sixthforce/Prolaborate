#Author: kirankumar
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"

  @Repository_membership_in_repository_user_list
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
		And  User click on "Save" in model window
		Then PB Alert message "Repository Membership saved successfully!" should be displayed
