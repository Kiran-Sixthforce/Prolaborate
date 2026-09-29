#Author: Kirankumar
Feature: Invite Contributors check

  Background:
    Given Login as "Admin"

  @TC01 @TC03
  Scenario: Check if the Invite contributors option is disabled when the mailer is not enabled

    When User click on burger menu
    And  User click on the "Mailer Configuration" option under Portal Settings
    And  User Disable Mailer Configuration
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then "Invite Contributors" button should be disable

    And  User click "Cancel" button
    And  User click "Discard" in model window

    When User click on burger menu
    And  User click on the "Mailer Configuration" option under Portal Settings
    And  User Enable Mailer Configuration
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then "Invite Contributors" button should be enable

  @TC02
  Scenario: Check if the Invite Contributors option is disabled when the option is disabled in Enter Review Details form

    When User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User disable the "Invite" toggle
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    Then "Invite Contributors" button should be disable

  @TC04
  Scenario: Check if the proper message is shown when we invite without any email ID

    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User click "Invite & Add as Reviewer" in model window
    Then Validation message should be shown for filed in Invite Contributor PopUp "Email ID should not be blank"

  @TC05
  Scenario: Check if we are allowed to invite existing system user

    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "adminuser@mail.com" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Validation message should be shown for filed in Invite Contributor PopUp "Email ID already exists"

  @TC06
  Scenario: Check if we are not allowed to invite existing AD user

    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select the active directory domain
    And  Select AD user
    And  User click "Add Users" button

    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "autotestuser@mail.com" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Validation message should be shown for filed in Invite Contributor PopUp "Email ID already exists"

  @TC07
  Scenario: Check if we are not allowed to invite existing SAML user

    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"

    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "kiran.elangovan@6thforce.com" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Validation message should be shown for filed in Invite Contributor PopUp "Email ID already exists"

  @TC08
  Scenario: Check if we are not allowed to invite existing invited collaborator user

    And  User open "Test Repository" Repository in Repositories page
    And  User select "Enterprise Architecture Model" from repository browser
    And  Invite user via email

    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "test@prolaborate.local" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Validation message should be shown for filed in Invite Contributor PopUp "Email ID already exists"

  @TC09 @TC10
  Scenario: Check if we are able to invite a contributor with new email ID

    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "test@prolaborate.local" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Contributor "test@prolaborate.local" should have role "Reviewer"

  @TC11
  Scenario: Check  the invited contributor is not visible in users list when it is removed before the review is saved

    And  User open "Test Repository" Repository in Repositories page
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "test@prolaborate.local" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    Then Contributor "test@prolaborate.local" should have role "Reviewer"
    And  User remove contributor from review "test@prolaborate.local"
    And  User click "Add New Review" button

    And  User click "Open Reviews List" in model window
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Invited Collaborators" button
    Then "tst@prolaboreate.local" should not exist in table "Users" column 2
