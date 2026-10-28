#Author: Kirankumar
Feature: Verifying Review card details

	Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration

	@TC01	@TC02
	Scenario: Validating Author name of Review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Author name should be displayed as "Super Admin" for Review "TestReview"

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Super Admin" User
		And  User enter "Admin2" into "Last Name"
		And  User click "Save" button

		And  User click top menu "Reviews"
		Then Author name should be displayed as "Super Admin2" for Review "TestReview"

	@TC05
	Scenario: Check if the status of the Review is Active when the review is started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Active"

	@TC06
	Scenario: Check if the status of the review is Not Yet Started when the start date is in future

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
		Then Review "TestReview" status should be "Not Yet Started"

	@TC07
	Scenario: Check if the status of the review is Incomplete when the items are not added and review start date is in future date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Incomplete"

	@TC08
	Scenario: Check if the status of the review is incomplete when the items are not added and review start date is in current date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Incomplete"

	@TC13 @TC37
	Scenario: Validating status and Days left when the review start date and end date is same day

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Active"
		Then Review days left should be displayed as "1 Day left" for Review "TestReview"

	@TC16
	Scenario: Check if the review status is active when the Approval process starts between review start date and end date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Today"
		And  Select a To Date "3 Days From Now"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Tomorrow"
		And  Select a ApprovalEnd Date "4 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Active"

	@TC17
	Scenario: Check if the Incomplete review is not visible to the contributor with Reviewer role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should not be listed

	@TC18
	Scenario: Check if the Incomplete review is not visible to the contributor with Approver role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should not be listed

	@TC19
	Scenario: Check if the Incomplete review is not visible to the contributor with Approver role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed

	@TC20
	Scenario: Check if the Incomplete review is not visible to the contributor with Approver role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed

	@TC21
	Scenario: Check if the no of days to start count is shown correctly when the review start date is not reached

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
		Then Review days left should be displayed as "1 Day To Start" for Review "TestReview"

	@TC23 @TC28 @TC30
	Scenario: Check if the No of days left count is shown correctly when the review is started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review days left should be displayed as "2 Days left" for Review "TestReview"

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		Then Review days left should be displayed as "" for Review "TestReview"

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button
		And  User click "Filters (0)" button
		And  User select from dropdown "Include Archived Reviews"
		And  User click "Apply" button
		Then Review days left should be displayed as "" for Review "TestReview"

	@TC31
	Scenario: Check if the days count is not shown for the On Hold review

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
		Then Review days left should be displayed as "" for Review "TestReview"

	@TC32
	Scenario: Check if the days count is not shown for the Incomplete review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Review days left should be displayed as "" for Review "TestReview"

	@TC35	@TC36
	Scenario: Validating Days left for Reviewer and Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "2 Days left" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "2 Days left" for Review "TestReview"

	@TC38	@TC39
	Scenario: Validating Days left for Reviewer and Approver with Moderator Role

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "3 Days left" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "2 Days left" for Review "TestReview"

	@TC40
	Scenario: Validating Days left for Reviewer and Approver with Moderator Role

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Tomorrow"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "1 Day To Start" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review days left should be displayed as "2 Days left" for Review "TestReview"

	@TC41	@TC42
	Scenario: Validating My Status for Reviewer and Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Tomorrow"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "Not Yet Started" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "Not Yet Started" for Review "TestReview"

	@TC43	@TC44
	Scenario: Validating My Status for Reviewer and Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "In Progress" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "In Progress" for Review "TestReview"

	@TC45
	Scenario: Validating My Status for Reviewer and Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Tomorrow"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "Not Yet Started" for Review "TestReview"

	@TC49	@TC50
	Scenario: Validating My Status for Reviewer and Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Mark All as Approved" button
		And  User click top menu "Reviews"
		Then My status should be displayed as "Completed" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button
		And  User click top menu "Reviews"
		Then My status should be displayed as "Completed" for Review "TestReview"

	@TC51	@TC52	@TC53
	Scenario: Validating My Status for Reviewer and Approver with Moderator

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then My status section should not be displayed for "TestReview"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "In Progress" for Review "TestReview"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "In Progress" for Review "TestReview"