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
		And Create User with details and click Create Account:
			| First Name | Signup                 |
			| Last Name  | user                   |
			| Email      | test@prolaborate.local |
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
		Then survey email notification should be received for "test@prolaborate.local" with the following details:
			| Subject       | Prolaborate — You've been invited to a survey: TestSurvey |
			| Survey        | TestSurvey                                                |
			| Repository    | Test Repository                                           |
			| CustomMessage | Please respond by Friday                                  |

	@TC-SURV-N060 @TC-SURV-N065
	Scenario: In-app notification is still sent when the survey email toggle is off

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                 |
			| Last Name  | user                   |
			| Email      | test@prolaborate.local |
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

	@TC-SURV-N148 @TC-SURV-N149
	Scenario: The Notification Settings Surveys section lists five toggles and persists them

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		Then Notification Settings Surveys section should list toggles:
			| Invited         |
			| Scope Modified  |
			| Completed       |
			| Expiry Reminder |
			| Co-Author Added |

		When User disable the "Expiry Reminder" toggle
		And  User click "Save" button
		And  User performs browser action Refresh
		And  User click on burger menu
		And  User click on the "Notification Settings" option under Portal Settings
		Then Notification toggle "Expiry Reminder" should be "off"
		And  Notification toggle "Invited" should be "on"

	@TC-SURV-N129
	Scenario: A co-author is notified via mail when a participant completes the survey

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                 |
			| Last Name  | user                   |
			| Email      | test@prolaborate.local |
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
		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User open Co-Authors dropdown
		And  User select from dropdown "Signup user"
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
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  Mailpit inbox is cleared
		And  User click "Submit" button

		Then survey invitation email should be received for "test@prolaborate.local"
		Then survey email notification should be received for "test@prolaborate.local" with the following details:
			| Subject       | Prolaborate — Survey response received: TestSurvey           |
			| Survey        | TestSurvey                                                   |
			| Repository    | Test Repository                                              |
			| CustomMessage | Registered User has completed their response to your survey. |

	@TC-SURV-N130
	Scenario: Removing a co-author sends no scope-update notification to participants

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                 |
			| Last Name  | user                   |
			| Email      | test@prolaborate.local |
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
		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User open Co-Authors dropdown
		And  User select from dropdown "Signup user"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  Mailpit inbox is cleared
		And  User click "Submit" button

		Then survey invitation email should be received for "test@prolaborate.local"
		Then survey email notification should be received for "test@prolaborate.local" with the following details:
			| Subject       | Prolaborate — Survey response received: TestSurvey           |
			| Survey        | TestSurvey                                                   |
			| Repository    | Test Repository                                              |
			| CustomMessage | Registered User has completed their response to your survey. |

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click Edit on action column of "TestSurvey" Survey
		Then User removes "Signup user" from Co-Authors
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Next" button
		And  Mailpit inbox is cleared
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer     |
			| What is your full name? | Admin User |
		And  Mailpit inbox is cleared
		And  User click "Submit" button
		Then survey invitation email should not be received for "test@prolaborate.local"

	@TC-SURV-N112
	Scenario: A manual reminder skips participants who already completed the survey

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                 |
			| Last Name  | user                   |
			| Email      | test@prolaborate.local |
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
		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Signup user"
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "test@prolaborate.local"
		And  User open "Test Repository" Repository in Repositories page
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer      |
			| What is your full name? | Signup user |
		And  User click "Submit" button

		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  Mailpit inbox is cleared
		When User click More on action column of "TestSurvey" Survey
		And  User click "Send Reminder" button
		Then PB Alert message "Reminder sent to pending participants \"TestSurvey\"." should be displayed
		Then survey invitation email should not be received for "test@prolaborate.local"

	@TC-SURV-N293
	Scenario: Publishing a Draft notifies every participant added across all edit sessions

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user1                   |
			| Email      | test1@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test1@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Mailpit inbox is cleared
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user2                   |
			| Email      | test2@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test2@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Signup user1"
		And  User click "Save Draft" button

		When User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User click "Next" button
		And  User add participant "Signup user2"
		And  User click "Next" button
		And  User click "Publish Survey" button

		Then survey invitation email should be received for "test1@prolaborate.local"
		Then survey invitation email should be received for "test2@prolaborate.local"

	@TC-SURV-N294 @TC-SURV-N295 @TC-SURV-N311
	Scenario: A scope change notifies existing participants once without re-inviting them

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user1                   |
			| Email      | test1@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test1@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Mailpit inbox is cleared
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user2                   |
			| Email      | test2@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test2@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "Signup user1"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then survey invitation email should be received for "test1@prolaborate.local"

		When Mailpit inbox is cleared
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "What is your legal name?"
		And  User drag survey question "Q2" above "Q1"
		And  User click "Next" button
		And  User add participant "Signup user2"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "test1@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should be received
		Then survey invitation email should be received for "test2@prolaborate.local"
		Then survey email notification should be received for "test1@prolaborate.local" with the following details:
			| Subject       | Prolaborate — Survey updated: TestSurvey                                               |
			| Survey        | TestSurvey                                                                             |
			| CustomMessage | The survey "TestSurvey" that you are participating in has been updated by Super Admin. |

	@TC-SURV-N297 @TC-SURV-N316
	Scenario: The editing author gets no self-notification while a co-author edit notifies the author

		When Sign out the user
		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user1                   |
			| Email      | test1@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test1@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Mailpit inbox is cleared

		And  User click "Sign Up" button
		And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user2                   |
			| Email      | test2@prolaborate.local |
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "test2@prolaborate.local"
		And  User click "Skip for now" link
		And  Sign out the user

		And  Mailpit inbox is cleared

		And  Login as "test1@prolaborate.local"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User open Co-Authors dropdown
		And  User select from dropdown "Signup user2"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When Mailpit inbox is cleared

		And  Sign out the user
		And  Login as "test2@prolaborate.local"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "What is your legal name?"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received
		Then survey invitation email should not be received for "test2@prolaborate.local"

		When Sign out the user
		And  Login as "test1@prolaborate.local"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should be received
		Then survey email notification should be received for "test1@prolaborate.local" with the following details:
			| Subject       | Prolaborate — Survey updated: TestSurvey                                              |
			| Survey        | TestSurvey                                                                            |
			| CustomMessage | The survey "TestSurvey" that you are participating in has been updated by Signup user |

	@TC-SURV-N312 @TC-SURV-N313
	Scenario: Adding a co-author notifies only that co-author, not existing participants

		And  Mailpit inbox is cleared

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
		And  User open Co-Authors dropdown
		And  User select from dropdown "test user"
		And  User enable the "Email Notifications" toggle
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  Mailpit inbox is cleared
		And  User click "Publish Survey" button

		And  User click Edit on action column of "TestSurvey" Survey
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Next" button
		When Mailpit inbox is cleared
		And  User click "Publish Survey" button

		Then survey email notification should be received for "adminuser@mail.com" with the following details:
			| Subject       | Prolaborate — You've been added as a co-author: TestSurvey           |
		And  survey "scope-modified" email should not be received for "registereduser@mail.com"
		And  survey "invitation" email should not be received for "registereduser@mail.com"
		And  survey "scope-modified" email should not be received for "testuser@mail.com"

		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has added you as a co-author in survey 'TestSurvey'" should be received

		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received

	@TC-SURV-N114
	Scenario: A co-author who updates the survey receives no update mail for their own action

		And  Mailpit inbox is cleared
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  Mailpit inbox is cleared
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "What is your legal name?"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click on Header Notification icon
		Then In-app notification "Survey 'TestSurvey' has been updated" should not be received
		And  survey "scope-modified" email should not be received for "adminuser@mail.com"

	@TC-SURV-N200
	Scenario: A deleted group member is not resolved as a participant and is not notified

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  Select User Group Membership "Administrators"
		And  User click "Save" button

		And  User click prolaborate header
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
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  Mailpit inbox is cleared
		And  User click "Publish Survey" button

		And  survey "invitation" email should be received for "testuser@mail.com"

		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click More on action column of "test user" User
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  User click prolaborate header
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "Test User name?"
		And  User click "Next" button
		And  User click "Next" button
		And  Mailpit inbox is cleared
		When User click "Publish Survey" button
		And  survey "scope-modified" email should not be received for "testuser@mail.com"

	@TC-SURV-N150 @TC-SURV-N151
	Scenario: An AD individual user added as a direct participant is invited by email and in-app

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User click "Add Active Directory User" button
		And  Select the active directory domain
		And  Select AD user
		And  User click "Add Users" button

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
		And  User add participant "Autotest user"
		And  User click "Next" button
		And  Mailpit inbox is cleared
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "AD user"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to survey 'TestSurvey'" should be received
		And  survey "invitation" email should be received for "autotestuser@mail.com"

	@TC-SURV-N152 @TC-SURV-N153
	Scenario: Members of an AD group nested in a portal group are invited by email and in-app

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with UserGroupMembership "Administrators"
		And  User click "Add Groups" button

		And  Sign out the user
		And  Login as "AD groupuser"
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
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  Mailpit inbox is cleared
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "AD groupuser"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has invited you to survey 'TestSurvey'" should be received
		And  survey "invitation" email should be received for "autotestgroupuser@mail.com"

	@TC-SURV-N154 @TC-SURV-N157
	Scenario: An AD user reached through a co-author group receives the co-author invite

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with UserGroupMembership "Administrators"
		And  User click "Add Groups" button

		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Test1With Dash" Group
		And  Add user in group "AutotestGroup"
		And  User click "Save" button

		And  Sign out the user
		And  Login as "AD groupuser"
		And  Sign out the user

		And  Login as "Admin"
		And  User open repository
		And  Mailpit inbox is cleared
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Email Notifications" toggle
		And  User open Co-Authors dropdown
		And  User select from dropdown "Administrators"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Test1With Dash"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "AD groupuser"
		And  User click on Header Notification icon
		Then In-app notification "Super Admin has added you as a co-author in survey 'TestSurvey'" should be received
		And  survey "co-author" email should be received for "autotestgroupuser@mail.com"

