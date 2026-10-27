#Author: Kirankumar
Feature: Verifying Review Action Menu Scenarios

	Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration

	@TC01 @TC02	@TC03 @TC04
	Scenario: Validating Action menu visibility for Not Yet Started Review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible

	@TC05
	Scenario: Check if the Moderator has edit review option when the review is not yet started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should be visible

	@TC06 @TC07 @TC08	@TC09
	Scenario: Validating Action menu visibility for Closed Review and Action dropdown at inside the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC10
	Scenario: Validating Action menu visibility for Closed Review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should be visible

	@TC11 @TC12 @TC13	@TC14
	Scenario: Validating Action menu visibility for Hold Review and Action dropdown at inside the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC15 @TC16 @TC17
	Scenario: Validating Action menu visibility for Archived Review and Action dropdown at inside the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		When User select "Include Archived Reviews" in the Reviews filter
		And  User click "Apply" button
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Archived Review" button
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC18
	Scenario: Check if the Moderator has edit review option when the review is Archived

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		When User select "Include Archived Reviews" in the Reviews filter
		And  User click "Apply" button
		Then Action menu for "TestReview" should be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Archived Review" button
		Then Action menu for "TestReview" should be visible

	@TC19 @TC20	@TC21
	Scenario: Validating Action menu visibility for Active Review and Action dropdown at inside the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "2 Days From Now"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "In Progress" for Review "TestReview"
		Then Action menu for "TestReview" should not be visible
		And  Open review "TestReview"
		Then Review action dropdown button should be visible

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then My status should be displayed as "Not Yet Started" for Review "TestReview"
		Then Action menu for "TestReview" should not be visible

	@TC22
	Scenario: Check if the Action menus are not visible for Approver when the Approver status is In Progress

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "Tomorrow"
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
		Then Action menu for "TestReview" should not be visible