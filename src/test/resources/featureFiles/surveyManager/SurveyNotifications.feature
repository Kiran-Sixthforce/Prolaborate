@surveyManager
Feature: Survey invitation, completion and reminder notifications

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N047
	Scenario: An AD group member resolved through a portal group is invited and sees the survey

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with UserGroupMembership "Administrators"
		And  User click "Add Groups" button
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "AD groupuser"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then survey "TestSurvey" should have the following values
			| My Status | Open |

	@TC-SURV-N059  @TC-SURV-N061
	Scenario: Publishing sends an in-app notification and an invitation email to every participant

		When Sign out the user
		And  User click "Sign Up" button
		And  Create User with details and click Create Account
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "inviteUser"
		And  User click "Skip for now" link
		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User enter invite message "Please respond by Friday"
		And  User add participant "Signup user"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "test@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to survey 'TestSurvey'" should be received
		Then survey invitation email should be received for "test@prolaborate.local"
		Then survey invitation email should be received for "test@prolaborate.local" with the following details:
			| Subject       | Prolaborate — You've been invited to a survey: TestSurvey |
			| Survey        | TestSurvey                                                |
			| Repository    | Test Repository                                           |
			| CustomMessage | Please respond by Friday                                  |

	@TC-SURV-N060 @TC-SURV-N065
	Scenario: In-app notification is still sent when the survey email toggle is off

		When Sign out the user
		And  User click "Sign Up" button
		And  Create User with details and click Create Account
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "inviteUser"
		And  User click "Skip for now" link
		And  Sign out the user
		And  Mailpit inbox is cleared
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User disable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Signup user"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "test@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to survey 'TestSurvey'" should be received
		Then survey invitation email should not be received for "test@prolaborate.local"

	@TC-SURV-N062
	Scenario: The author and co-author are notified when a participant completes the survey

		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		When User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User click on Header Notification icon
		Then In-app notification "Registered User completed the survey 'TestSurvey'" should be received
		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Registered User completed the survey 'TestSurvey'" should be received

	@TC-SURV-N066
	Scenario: Disabling a survey notification event suppresses that notification

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		And  User disable the "Invited" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Event Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		When User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to survey 'TestSurvey'" should not be received

	@TC-SURV-N066
	Scenario: Disabling a survey notification event suppresses that notification

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		And  User disable the "Co-Author Added" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Event Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Registered User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		When User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has added you as a co-author in survey 'TestSurvey'" should not be received

	@TC-SURV-N066
	Scenario: Disabling a survey notification event suppresses that notification

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		And  User disable the "Scope Modified" toggle
		And  User click "Save" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Event Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		When User click "Publish Survey" button
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "Test User name?"
		And  User click "Next" button
		And  User click "Next" button
		When User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received

	@TC-SURV-N066
	Scenario: Disabling a survey notification event suppresses that notification

		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		And  User disable the "Completed" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		When User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User click on Header Notification icon
		Then In-app notification "Registered User completed the survey 'TestSurvey'" should not be received

