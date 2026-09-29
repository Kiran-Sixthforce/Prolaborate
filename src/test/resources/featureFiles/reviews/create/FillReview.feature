#Author: Kirankumar
Feature: Review Details Step 1 Filling

  Background:
    Given Login as "Admin"
    When  User open "Test Repository" Repository in Repositories page
    And   User click top menu "Reviews"

  @TC01 @TC15 @TC17 @TC18
  Scenario: Check if the user can save the review with Name

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC02
  Scenario: Check if the proper error message shown the user tries to save the Review without name

    And  User click "Create Review" button
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    Then Review Name mandatory validation message should be displayed

  @TC03
  Scenario: Check if the Review Start Date is by default showing the current date

    And  User click "Create Review" button
    Then "Review Start" date of Review should be "Today" shown in Field

  @TC04
  Scenario: Check if the user can't set Review Start date earlier than current date

    And  User click "Create Review" button
    And  Select a From Date "Yesterday"
    Then Validation message "Review start date should not be earlier than today's date" should be shown for Review Start Date

  @TC05
  Scenario: Check if the proper error message shown when user save the review without End date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  User click "Next" button
    Then Validation message "End Date should not be blank" should be shown for Review End Date

  @TC06
  Scenario: Check if the user is not allowed to set the End date prior to Start date

    And  User click "Create Review" button
    And  Select a To Date "Yesterday"
    Then Validation message "End date should not be before Start date" should be shown for Review End Date

  @TC07
  Scenario: Check if the user can create the review with same start date and end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC08
  Scenario: Check if the user can create the review with same Review start date and Approval start date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Today"
    And  Select a ApprovalEnd Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC09
  Scenario: Check if the user can set Approval start date after the review end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "2 Days From Now"
    And  Select a ApprovalEnd Date "3 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC10
  Scenario: Check if the user can set same start date and end date for process starting after review end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "2 Days From Now"
    And  Select a ApprovalEnd Date "2 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC11
  Scenario: Check if the proper error message shown when user try to save review without Approval start date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalEnd Date "2 Days From Now"
    And  User click "Next" button
    Then Validation message "Start Date should not be blank" should be shown for Approval Start Date

  @TC12
  Scenario: Check if the proper error message shown when the use tries to save the review without Approval end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "2 Days From Now"
    And  User click "Next" button
    Then Validation message "End Date should not be blank" should be shown for Approval End Date

  @TC13
  Scenario: Check if the proper error message is shown when user tries to save review with Approval end date before Approval start date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Today"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "2 Days From Now"
    And  Select a ApprovalEnd Date "Tomorrow"
    And  User click "Next" button
    Then Validation message "End date should not be less than Approve Start date" should be shown for Approval End Date

  @TC16
  Scenario: Check if the user can create review with description

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User enter review description "Automation Testing"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed

  @TC19
  Scenario: Check if the review get created with Email Notifications option enabled

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User disable the "Invite" toggle
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Review "TestReview" should be listed
