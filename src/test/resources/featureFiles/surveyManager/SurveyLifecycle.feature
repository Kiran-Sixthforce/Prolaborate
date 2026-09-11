@surveyManager
Feature: Survey publish, status and close lifecycle

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N028
	Scenario: Publishing an immediate survey sets it Active

		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then survey "TestSurvey" should have the following values
			| Status | Active |

	@TC-SURV-N029
	Scenario: Publishing with a future Start Date sets the survey Scheduled

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then survey "TestSurvey" should have the following values
			| Status | Scheduled |

	@TC-SURV-N030
	Scenario: A published survey cannot be reverted to Draft

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click Edit on action column of "TestSurvey" Survey
		Then "Save Draft" button should not be visible

	@TC-SURV-N034
	Scenario: An authorised role can manually close an Active survey

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		Then survey "TestSurvey" should have the following values
			| Status | Closed |
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then survey "TestSurvey" should have the following values
			| My Status | Closed |

	@TC-SURV-N035
	Scenario: A plain participant cannot close a survey

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a From Date "Today"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then More option should not be visible

	@TC-SURV-N036
	Scenario: A Closed survey can be reopened and becomes Active

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		Then survey "TestSurvey" should have the following values
			| Status | Closed |
		And  User click More on action column of "TestSurvey" Survey
		And  User click "Reopen" button
		Then survey "TestSurvey" should have the following values
			| Status | Active |

	@TC-SURV-N125
	Scenario: Closing a survey moves an Open participant to Closed

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User open "TestSurvey" from the "Manage Surveys" table
		Then Overview participant "Registered User" should have status "Open"

		When User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		And  User open "TestSurvey" from the "Manage Surveys" table
		Then Overview participant "Registered User" should have status "Closed"

	@TC-SURV-N230
	Scenario: A Closed survey whose end date has not passed reopens directly to Active

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		Then survey "TestSurvey" should have the following values
			| Status | Closed |

		When User click More on action column of "TestSurvey" Survey
		And  User click "Reopen" button
		Then survey "TestSurvey" should have the following values
			| Status | Active |
		When User open "TestSurvey" from the "Manage Surveys" table
		Then Overview participant "Registered User" should have status "Open"

	@TC-SURV-N287
	Scenario: A question added while publishing a Draft is persisted

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Save Draft" button

		When User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then survey "TestSurvey" should have the following values
			| Status | Active |

		When User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		Then Survey should contain 2 questions
		And  survey questions should be displayed in the following order
			| What is your full name?                      |
			| Please share your feedback about our product |

	@TC-SURV-N203
	Scenario: A deleted In Progress participant does not block closing or aggregating the survey

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "test user"
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer    |
			| What is your full name? | test user |
		And  User click "Save Progress" button

		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click More on action column of "test user" User
		And  User click "Remove" button
		And  User click "Remove" in model window

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		When User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		Then survey "TestSurvey" should have the following values
			| Status | Closed |

	@TC-SURV-N314
	Scenario: Renaming a survey sends no notification or email to its members

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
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
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Signup user"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When User click Edit on action column of "TestSurvey" Survey
		And  User enter "Renamed Survey" into "Survey Name *"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "test@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received
		And  survey "scope-modified" email should not be received for "registereduser@mail.com"

	@TC-SURV-N315
	Scenario: Changing only the end date sends no notification or email to its members

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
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
		And  Select a To Date "Today"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Signup user"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When User click Edit on action column of "TestSurvey" Survey
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "test@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received
		And  survey "scope-modified" email should not be received for "registereduser@mail.com"
