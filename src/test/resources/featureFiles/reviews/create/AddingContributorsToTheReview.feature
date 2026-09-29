#Author: Kirankumar
Feature: Adding Contributors To Review

  Background:
    Given Login as "Admin"
    When User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration

  @TC01
  Scenario: Check if the review creator is by default added as moderator

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then Moderator checkbox for "Super Admin" should be checked

  @TC02
  Scenario: Check if the review creator moderator role cant be removed

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select role "Reviewer" for contributor "Admin User"
    And  User mark contributor "Admin User" as Moderator
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button

    Then Moderator checkbox for "Super Admin" should be checked
    Then Moderator checkbox for "Super Admin" should not be editable
    Then Moderator checkbox tooltip should be displayed for "Super Admin"

  @TC03
  Scenario: Check if the review creator cant be removed from selected contributors list by their own

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select role "Reviewer" for contributor "Admin User"
    And  User mark contributor "Admin User" as Moderator
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    Then "Super Admin" should not be removable from review
    Then Remove icon tooltip should be displayed for "Super Admin"

  @TC04 @TC12
  Scenario: Check if the Review creator cant be removed by another moderator of the review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    Then Contributor should list only:
      | Super Admin |
      | Admin User  |
    And  User select role "Reviewer" for contributor "Admin User"
    And  User mark contributor "Admin User" as Moderator
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window

    And  Sign out the user
    And  Login as "adminuser@mail.com"

    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User open actions for review "TestReview"
    And User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    Then "Super Admin" should not be removable from review

  @TC05
  Scenario: Check if the review creators moderator role cant be removed by another moderator of the review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select role "Reviewer" for contributor "Admin User"
    And  User mark contributor "Admin User" as Moderator
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window

    And  Sign out the user
    And  Login as "adminuser@mail.com"

    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User open actions for review "TestReview"
    And User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button

    Then Moderator checkbox for "Super Admin" should be checked
    Then Moderator checkbox for "Super Admin" should not be editable

  @TC08 @TC09 @TC10 @TC11
  Scenario: Check if the active system users are visible in users list

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button

    And  User click "Add User" button
    And  User enter the user credentials userNo 2
    And  User disable the "User Status" toggle
    And  User click "Save" button

    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button

    And  Sign out the user
    And  Login as "AD groupuser"

    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user

    And  User click "Sign Up" button
    And Create User with details and click Create Account:
      | First Name | Signup                 |
      | Last Name  | user                   |
      | Email      | test@prolaborate.local |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "test@prolaborate.local"
    And  User click "Skip for now" link
    And  Sign out the user
    And  Mailpit inbox is cleared

    And  Login as "Admin"

    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then Contributors picker should list only:
      | Admin User         |
      | Registered User    |
      | Autotest user      |
      | Autotest groupuser |
      | Signup User        |
      | test user1         |
      | kiran kumar        |

  @TC13
  Scenario: Check if the contributors by default given Reviewer role

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    Then Contributor "Admin User" should have role "Reviewer"

  @TC14  @TC27
  Scenario: Check if the moderator can change the contributor role from Reviewer to Approver

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    Then Contributor "Admin User" should have role "Reviewer"
    And  User select role "Approver" for contributor "Admin User"
    Then Contributor "Admin User" should have role "Approver"

  @TC15  @TC16
  Scenario: Check if we can give Reviewer role to the review creator

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    Then Contributor "Super Admin" should have role "None"
    And  User select role "Reviewer" for contributor "Super Admin"
    Then Contributor "Super Admin" should have role "Reviewer"
    And  User select role "Approver" for contributor "Super Admin"
    Then Contributor "Super Admin" should have role "Approver"

  @TC17
  Scenario: Check if we can't leave the contributors without any role in review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    Then Contributor "Admin User" should have role "Reviewer"
    And  User select role "None" for contributor "Admin User"
    Then Cannot Remove Role popup should be displayed

  @TC18  @TC23
  Scenario: Check if the bulk action enables when the users are chosen from contributors list

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User add contributor "Registered User"
    Then Change Status option should not be displayed
    And  User select contributor "Super Admin"
    Then Change Status option should be displayed

  @TC19 @TC20 @TC22
  Scenario: Check if we are able to change the Reviewer to Approver role for multiple contributors at a same time

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select contributor "Super Admin"
    And  User select contributor "Admin User"
    And  User click "Change Status" button
    And  User click "Set as Approver" button
    Then Contributor "Admin User" should have role "Approver"
    Then Contributor "Super Admin" should have role "Approver"

    And  User click "Change Status" button
    And  User click "Set as Reviewer" button
    Then Contributor "Admin User" should have role "Reviewer"
    Then Contributor "Super Admin" should have role "Reviewer"

  @TC21
  Scenario: Check if we are able to give moderator role for multiple contributors at a same time

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select contributor "Super Admin"
    And  User select contributor "Admin User"

    And  User click "Change Status" button
    And  User click "Set as Moderator" button
    Then Moderator checkbox for "Super Admin" should be checked
    Then Moderator checkbox for "Admin User" should be checked

  @TC24 @TC25
  Scenario: Check if we can assign Reviewer and Moderator role to a contributor

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User select contributor "Super Admin"
    And  User select contributor "Admin User"

    And  User click "Change Status" button
    And  User click "Set as Moderator" button
    And  User click "Set as Approver" button

    Then Contributor "Admin User" should have role "Approver"
    Then Contributor "Super Admin" should have role "Approver"

    Then Moderator checkbox for "Super Admin" should be checked
    Then Moderator checkbox for "Admin User" should be checked

    And  User click "Change Status" button
    And  User click "Set as Reviewer" button

    Then Contributor "Admin User" should have role "Reviewer"
    Then Contributor "Super Admin" should have role "Reviewer"

    Then Moderator checkbox for "Super Admin" should be checked
    Then Moderator checkbox for "Admin User" should be checked

  @TC26
  Scenario: Check if we can assign moderator role alone to a contributor

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"

    And  User mark contributor "Admin User" as Moderator
    And  User select role "None" for contributor "Admin User"
    Then Moderator checkbox for "Admin User" should be checked
    Then Contributor "Admin User" should have role "None"

  @TC28
  Scenario: Check if the Active user groups alone listed in contributor group list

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
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then Contributors picker should list only following groups:
      | Administrators    |
      | Test2Without Dash |
      | Test1With Dash    |

  @TC29
  Scenario: Check if we can able to add user groups in review contributors list

    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button

    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor group "testUserGroup"
    Then Contributor should list only:
      | Super Admin   |
      | testUserGroup |

  @TC30
  Scenario: Check if the we can able to apply the moderator role to the user group

    And  User click on burger menu
    And  User click on the "User Groups" option under Repository Configuration
    And  User click "Add User Group" button
    And  User click "Add New User Group" button
    And  User enter "testUserGroup" into "Name *"
    And  User click "Save" button

    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor group "testUserGroup"
    And  User mark contributor "testUserGroup" as Moderator
    Then Moderator checkbox for "testUserGroup" should be checked

  @TC31 @TC32 @TC33
  Scenario: Check if the role applied to the user group is applied to the group user who are already a contributor

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Registered User"
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click top menu "Reviews"
    And  Open review "TestReview"
    Then "Mark All as Reviewed" button should be visible

    And  Sign out the user
    And  Login as "Admin"
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User add contributor group "Test1With Dash"
    And  User select role "Approver" for contributor "Test1With Dash"
    And  User click "Update Review" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click top menu "Reviews"
    And  Open review "TestReview"
    Then "Mark All as Approved" button should be visible

    And  Sign out the user
    And  Login as "Admin"
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User remove contributor from review "Test1With Dash"
    And  User click "Update Review" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click top menu "Reviews"
    And  Open review "TestReview"
    Then "Mark All as Reviewed" button should be visible

    And  Sign out the user
    And  Login as "Admin"
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User remove contributor from review "Registered User"
    And  User click "Update Review" button

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    Then Contributor should list only:
      | Super Admin |

  @TC34
  Scenario: Check if the number of contributors added in the review is shown in the create review success message

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Registered User"
    And  User select role "Reviewer" for contributor "Registered User"
    And  User click "Add New Review" button
    Then Review created successfully message should be displayed with "1" total items and "2" contributors

