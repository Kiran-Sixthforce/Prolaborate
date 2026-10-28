#Author: Kirankumar
Feature: Update Review Status Scenarios

	Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration

	@TC01	@TC04
	Scenario: TC01 Check if a reviewer is not allowed to update the review status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Enable

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC02
	Scenario: TC02 Check if the Approve is not allowed to update the review status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC03
	Scenario: TC03 Check if the Moderator is able to choose the review to update the status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User select role "None" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Enable

	@TC05
	Scenario: TC05 Check if the contributor with Reviewer and Moderator role can able to change the review status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Enable

	@TC06
	Scenario: TC06 Check if the contributor with Approve and Moderator role can able to change the review status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Enable

	@TC07
	Scenario: TC07 Check if the Moderator can update the status of the review from Active to On Hold

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button
		Then Review "TestReview" status should be "On Hold"

	@TC08	@TC09	@TC14
	Scenario: TC08 Check if the Moderator can change the status of the review from Active to Closed

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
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

		Then Review "TestReview" status should be "Archived"
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC10
	Scenario: TC10 Check if the moderator is not allowed to choose the Incomplete review to change the status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC11
	Scenario: TC11 Check if the moderator is not allowed to change the Not Yet Started review status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC12
	Scenario: TC12 Check if the moderator is not allowed to change the status of On Hold Review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		Then The review "TestReview" checkbox should be Disable

	@TC13
	Scenario: TC13 Check if the moderator is not allowed to change the status of Active review to Archived

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button
		Then PB Alert message "Reviews with status 'Active' cannot be changed to archived" should be displayed

	@TC15
	Scenario: TC15 Check if the moderator is not allowed to change the closed review status to Active

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		Then Review "TestReview" status should be "Closed"


		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Update Review" button
		Then Review "TestReview" status should be "Active"

	@TC16
	Scenario: TC16 Check if the moderator is not allowed to change the closed review to ON Hold status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		Then Review "TestReview" status should be "Closed"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button
		Then PB Alert message "Closed review status can be changed only to archive" should be displayed

	@TC17
	Scenario: TC17 Check if the moderator is not allowed to change the status of the Active and closed review at same time

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "TestReview2" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview1"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		Then Review "TestReview1" status should be "Closed"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview1"
		And  User selects the following review "TestReview2"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button
		Then PB Alert message "Closed review status can be changed only to archive" should be displayed

	@TC18
	Scenario: TC18 Check if the moderator can change the status of multiple active reviews to ON Hold

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "TestReview2" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview1"
		And  User selects the following review "TestReview2"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button
		Then PB Alert message "The status of Reviews updated successfully to Hold" should be displayed
		Then Review "TestReview1" status should be "On Hold"
		Then Review "TestReview2" status should be "On Hold"

	@TC19	@TC20
	Scenario: TC19 Check if the moderator can change the status of the multiple active reviews to closed

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "TestReview2" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Change Status" button
		And  User selects the following review "TestReview1"
		And  User selects the following review "TestReview2"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		Then PB Alert message "The status of Reviews updated successfully to Closed" should be displayed
		Then Review "TestReview1" status should be "Closed"
		Then Review "TestReview2" status should be "Closed"

		And  User click "Change Status" button
		And  User selects the following review "TestReview1"
		And  User selects the following review "TestReview2"
		And  User click "Change Status" button
		And  User click "Set as Archived" button
		Then PB Alert message "The status of Reviews updated successfully to Archived" should be displayed

		And  User click "Filters (0)" button
		And  User select from dropdown "Include Archived Reviews"
		And  User click "Apply" button

		Then Review "TestReview1" status should be "Archived"
		Then Review "TestReview2" status should be "Archived"
