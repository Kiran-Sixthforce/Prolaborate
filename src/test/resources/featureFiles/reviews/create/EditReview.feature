#Author: Kirankumar
Feature: Edit and Update Review

  Background:
    Given Login as "Admin"
    When  User open "Test Repository" Repository in Repositories page
    And   User click top menu "Reviews"

  @TC01
  Scenario: Check if we can update the review name

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User enter "UpdatedReview" into "Review Name *"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "UpdatedReview" should be listed

  @TC02
  Scenario: Check if the Review start date is not allowed to edit when the review is active

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Review start date field should be disabled

  @TC03
  Scenario: Check if the Approve start date is not allowed to edit even when the review process alone started.

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Approval start date field should be disabled

  @TC04
  Scenario: Check if the user is not allowed to update the review end date beyond the Approval end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a To Date "5 Days From Now"
    And  User click "Next" button
    Then Validation message "End date should not be earlier than Review End Date" should be shown for Approval End Date

  @TC05
  Scenario: Check if the user is not allowed to update the Review end before the review start date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a To Date "Yesterday"
    And  User click "Next" button
    Then Validation message "End date should not be before Start date" should be shown for Review End Date

  @TC06
  Scenario: Check if the user is not allowed to update the Approval end date before the start date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "3 Days From Now"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a ApprovalEnd Date "2 Days From Now"
    And  User click "Next" button
    Then Validation message should be shown when Approval End Date is earlier than Approval Start Date

  @TC07
  Scenario: Check if the user is not allowed to update the review start date when the review is closed

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Review start date field should be disabled

  @TC08
  Scenario: Check if the user is not allowed to update the Approve start date when the review is closed

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Approval start date field should be disabled

  @TC09
  Scenario: Check if the user is able to update the Review start date and end date when the review is ON-Hold

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as On Hold" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a From Date "Tomorrow"
    And  Select a To Date "3 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "TestReview" should be listed

  @TC10
  Scenario: Check if the user is able to update the Approval Start date and end date when the review is On-Hold

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "2 Days From Now"
    And  Select a ApprovalEnd Date "3 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as On Hold" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a ApprovalStart Date "3 Days From Now"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "TestReview" should be listed

  @TC11
  Scenario: Check if the On-Hold review get active once we edit and save the review.

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as On Hold" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "TestReview" status should be "Active"

  @TC12
  Scenario: Check if the closed review get active when we edit and extend the review end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    Then Review "TestReview" status should be "Closed"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "TestReview" status should be "Active"

  @TC13
  Scenario: Check if the Archived review get Active when we edit and extend the review end date

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    Then Review "TestReview" status should be "Closed"

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Archived" button

    And  User click "Filters (0)" button
    And  User select from dropdown "Include Archived Reviews"
    And  User click "Apply" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    Then Review "TestReview" status should be "Active"

  @TC14
  Scenario: Check if the user is not allowed to update the review start date when the review is Archived

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    Then Review "TestReview" status should be "Closed"

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Archived" button

    And  User click "Filters (0)" button
    And  User select from dropdown "Include Archived Reviews"
    And  User click "Apply" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Review start date field should be disabled

  @TC15
  Scenario: Check if the user is not allowed to update the Approval start date when the review is Archived

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Closed" button

    Then Review "TestReview" status should be "Closed"

    And  User click "Change Status" button
    And  User selects the following review "TestReview"
    And  User click "Change Status" button
    And  User click "Set as Archived" button

    And  User click "Filters (0)" button
    And  User select from dropdown "Include Archived Reviews"
    And  User click "Apply" button

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then Approval start date field should be disabled

  @TC16
  Scenario: Check if the user can update the review start date when the review is Incomplete

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    Then Review "TestReview" status should be "Incomplete"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a From Date "Tomorrow"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then  "Review Start" date of Review should be "Tomorrow" shown in Field

  @TC17
  Scenario: Check if the user can update the Approveral start date when the review is Incomplete

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    Then Review "TestReview" status should be "Incomplete"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a ApprovalStart Date "2 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then  "Approval Start" date of Review should be "2 Days From Now" shown in Field

  @TC18
  Scenario: Check if the user can update the Review start date when the review is Not Yet Started

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    Then Review "TestReview" status should be "Not Yet Started"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a From Date "1 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then  "Review Start" date of Review should be "1 Days From Now" shown in Field

  @TC19
  Scenario: Check if the user can update the Approver start date when the review is Not Yet Started

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "3 Days From Now"
    And  User enable the "Review and Approval process start on different dates" toggle
    And  Select a ApprovalStart Date "Tomorrow"
    And  Select a ApprovalEnd Date "4 Days From Now"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    Then Review "TestReview" status should be "Not Yet Started"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  Select a ApprovalStart Date "2 Days From Now"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    Then  "Approval Start" date of Review should be "2 Days From Now" shown in Field

  @TC20
  Scenario: Check if the Incomplete review get Active when edit and add items in the review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    Then Review "TestReview" status should be "Incomplete"

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Update Review" button
    Then Review "TestReview" status should be "Active"

  @TC21
  Scenario: Check if the Invite Reviewer option is removed when we edit and disable the Invite Contributors

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User select role "Reviewer" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User clicks on review action dropdown
    And  User click "Invite Reviewers" button
    Then Invite Approver dialog should be displayed

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User disable the "Invite" toggle
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User clicks on review action dropdown
    And  User click "Invite Reviewers" button
    Then PB Alert message "The Moderator has disabled the capability to invite users to the Review. Please contact the Moderator." should be displayed

  @TC22
  Scenario: Check if the invite Approver option is removed when we edit and disable the Invite contributors

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User select role "Approver" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User clicks on review action dropdown
    And  User click "Invite Approvers" button
    Then Invite Approver dialog should be displayed

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User disable the "Invite" toggle
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User clicks on review action dropdown
    And  User click "Invite Approvers" button
    Then PB Alert message "The Moderator has disabled the capability to invite users to the Review. Please contact the Moderator." should be displayed

  @TC23
  Scenario: Check if we can edit and disable the Email Notification settings

    And  Mailpit inbox is cleared
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User enable the "Notifications" toggle
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window
    Then Email notification should be received for "registereduser@mail.com" with the following details:
      | Subject | You are invited to review "TestReview" |

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User disable the "Notifications" toggle
    And  User click "Next" button
    And  User click "Next" button
    And  User add contributor "Admin User"
    Then Email notification should not be received for "adminuser@mail.com"

  @TC24
  Scenario: Check if the user can edit and remove the items from Review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Charts1"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User click "Items" button
    Then Following review items should be list:
      | Charts1   |
      | Package1  |
      | Module1   |
      | ProlTask1 |
      | ProlTask2 |

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User remove item from review "ProlTask2"
    And  User click "Next" button
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User click "Items" button
    Then Following review items should be list:
      | Charts1   |
      | Package1  |
      | Module1   |
      | ProlTask1 |

  @TC25
  Scenario: Check if the user can edit and add the item in review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Charts1"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User click "Items" button
    Then Following review items should be list:
      | Charts1   |
      | Package1  |
      | Module1   |
      | ProlTask1 |
      | ProlTask2 |

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User click "Items" button
    Then Following review items should be list:
      | Charts1                       |
      | Package1                      |
      | Module1                       |
      | ProlTask1                     |
      | ProlTask2                     |
      | Enterprise Architecture Model |

  @TC26
  Scenario: Check if the user can edit and remove the contributor from review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "Admin User" should be added to review

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User remove contributor from review "Admin User"
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "Admin User" should be removed from review

  @TC27
  Scenario: Check if the moderator can't edit and remove the review creator from review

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

  @TC28
  Scenario: Check if the user can edit and add contributor to the review

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "Admin User" should be removed from review

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "Admin User" should be added to review

  @TC29
  Scenario: Check if the user is able to edit and invite the contributors

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "Admin User" should be removed from review

    And  User click top menu "Reviews"
    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Invite Contributors" button
    And  User enter "test@prolaborate.local" into "Email ID"
    And  User click "Invite & Add as Reviewer" in model window
    And  User click "Update Review" button

    And  Open review "TestReview"
    And  User click "Stats" button
    Then User "test@prolaborate.local" should be added to review

  @TC30
  Scenario: Check if the user can edit and update the role of multiple contributor using bulk action

    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User click "Next" button

    And  User add contributor "Admin User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" in model window

    And  User open actions for review "TestReview"
    And  User click "Edit" button
    And  User click "Next" button
    And  User click "Next" button
    And  User select contributor "Super Admin"
    And  User select contributor "Admin User"
    And  User click "Change Status" button
    And  User click "Set as Approver" button
    Then Contributor "Admin User" should have role "Approver"
    Then Contributor "Super Admin" should have role "Approver"