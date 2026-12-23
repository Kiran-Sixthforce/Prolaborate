#Author: Kirankumar
Feature: Delete Review Scenarios

  Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration
    
  @TC01 @TC03
  Scenario: TC01 Check if the delete review option is visible to the review moderator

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
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		Then Confirmation popup should be shown

  @TC02
  Scenario: TC02 Check if the delete review option is visible to the review creator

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
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		Then Confirmation popup should be shown

  @TC04
  Scenario: TC04 Check if the deleted review is not listed in manage reviews page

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
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window
		Then Review "TestReview" should not be listed

  @TC05 @TC06
  Scenario: TC05 Check if the access applied through review get deleted when the review is deleted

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

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		Then "Admin User" should be listed as having access to the selected artifact

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		Then Repository browser section should shown "Enterprise Architecture Model"

		And  Sign out the user
		And  Login as "Admin"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		Then "Admin User" should not listed as having access to the selected artifact

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		Then Repository browser section should shown error message

  @TC07
  Scenario: TC07 Check if the access applied through the review alone get removed when the review is deleted

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "7 Levels"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "TestReview2" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Integration map"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "7 Levels"
		Then "Admin User" should be listed as having access to the selected artifact
		And  Select artifact in repository browser "Integration map"
		Then "Admin User" should be listed as having access to the selected artifact

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		Then Repository browser section should shown "7 Levels,Integration map"

		And  Sign out the user
		And  Login as "Admin"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User open actions for review "TestReview1"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "7 Levels"
		Then "Admin User" should not listed as having access to the selected artifact
		And  Select artifact in repository browser "Integration map"
		Then "Admin User" should be listed as having access to the selected artifact

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		Then Repository browser section should shown "Integration map"

  @TC08
  Scenario: TC08 Check if the proper message is shown when user access the invite In-app notification of deleted review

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

		And  User navigate to incognito browser and get "https://meta.sparxsaas.com/Account/Login?"
		And  Switch to incognito window
		And  Login as "adminuser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to review 'TestReview'" should be received

		And  Switch to normal window
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  Switch to incognito window
		And  User click "Super Admin has invited you to review 'TestReview'" notification
		Then Access should be denied for unauthorized user

  @TC10
  Scenario: TC10 Check if the proper message is shown when user access the invite email notification of deleted review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window
	  And  Get the invite link from mail

		Then Access should be denied for unauthorized user

	@TC11
	Scenario: TC11 Check if the proper message is shown when newly invited contributor accesses the  invite email notification of deleted review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User click "Invite Contributors" button
		And  User enter "testuser@mail.com" into "Email ID"
		And  User click "Invite & Add as Reviewer" in model window
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  Get the invite link from mail

		Then Access should be denied for unauthorized user

  @TC12
  Scenario: TC12 Check if the proper message is shown when user access the review completed email notification of deleted review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User mark contributor "Admin User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  Mailpit inbox is cleared

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button
		And  User click top menu "Reviews"

		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window
		Then Email notification should be received for "admin@prolaborate.com" with the following details:
			| Subject | Admin User has completed the Review "TestReview" |
		And  Get the invite link from mail
		Then Access should be denied for unauthorized user

  @TC13
  Scenario: TC13 Check if the proper message is shown when user access the review completed In-app notification of deleted review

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
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button
		And  User click top menu "Reviews"

		And  User navigate to incognito browser and get "https://meta.sparxsaas.com/Account/Login?"
		And  Switch to incognito window
		And  Login as "Admin"
		And  User click on Header Notification icon
		Then In-app notification "Admin User has completed the review 'TestReview'" should be received

		And  Switch to normal window
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  Switch to incognito window
		And  User click "Admin User has completed the review 'TestReview'" notification
		Then Access should be denied for unauthorized user

	@TC15
	Scenario: TC15 Check if the proper message is shown when user access the role change email notification of deleted review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Mailpit inbox is cleared

		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User mark contributor "Admin User" as Moderator
		And  User click "Update Review" button

		Then Email notification should be received for "adminuser@mail.com" with the following details:
			| Subject | Your role has been changed in the review "TestReview" |

		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  Get the invite link from mail
		Then Access should be denied for unauthorized user

	@TC16
	Scenario: TC16 Check if the proper message is shown when user access the role change In-app  notification of deleted review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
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
		And  User mark contributor "Admin User" as Moderator
		And  User click "Update Review" button

		And  User navigate to incognito browser and get "https://meta.sparxsaas.com/Account/Login?"
		And  Switch to incognito window
		And  Login as "adminuser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has assigned you a new role in review 'TestReview'" should be received

		And  Switch to normal window
		And  User open actions for review "TestReview"
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  Switch to incognito window
		And  User click "Super Admin has assigned you a new role in review 'TestReview'" notification
		Then Access should be denied for unauthorized user
