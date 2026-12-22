@surveyManager
Feature: Survey Detail page - overview, responses and export

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository

	@TC-SURV-N038
	Scenario: Survey Detail page shows Overview and Responses tabs with breadcrumb

		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And User click the "Create Survey" card
		And User enter "TestSurvey" into "Survey Name *"
		And Select a To Date "today"
		And User click "Save Draft" button
		And User open "TestSurvey" from the "Manage Surveys" table
		Then Survey Detail should show "Overview" and "Responses" tabs
		And Breadcrumbs should shown "Test Repository / Repository Configuration / Manage Surveys / TestSurvey"

	@TC-SURV-N039 @TC-SURV-N169
	Scenario: Overview tab shows the five info cards with a days-left sub-label

		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And User click the "Create Survey" card
		And User enter "TestSurvey" into "Survey Name *"
		And Select a To Date "Tomorrow"
		And User click "Save Draft" button
		And User open "TestSurvey" from the "Manage Surveys" table
		Then Overview should show info cards:
			| PARTICIPANTS |
			| RESPONDED    |
			| IN PROGRESS  |
			| OPEN         |
			| DUE DATE     |
		And Due Date card should show a days-left sub-label "Tomorrow"

	@TC-SURV-N040
	Scenario: Responses tab applies the recommendation logic per question type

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
		And  Select a To Date "today"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Multiple Choice" question "Which programming languages do you know?" with options:
			| Java       |
			| Python     |
			| C#         |
			| JavaScript |
		And  User add a Q4 "Dropdown" question "Select your department" with options:
			| QA          |
			| Development |
			| Finance     |
		And  User add a Q5 "Single Choice" question "Have you written test cases?" with options:
			| Yes |
			| No  |
		And  User add a Q6 "Rating" question "How satisfied are you with our application?"
		And  User add a Q7 "Date" question "What is your preferred joining date?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User add participant "Registered User"
		And  User add participant "test user"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                                     | Answer                                       |
			| What is your full name?                      | Registered User                              |
			| Please share your feedback about our product | Good for daily tasks and very user-friendly. |
			| Which programming languages do you know?     | Java,Python                                  |
			| Have you written test cases?                 | Yes                                          |
			| Select your department                       | QA                                           |
			| How satisfied are you with our application?  | 4                                            |
			| What is your preferred joining date?         | 30/Jul/2026                                  |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                                     | Answer                                       |
			| What is your full name?                      | Admin User                                   |
			| Please share your feedback about our product | Good for daily tasks and very user-friendly. |
			| Which programming languages do you know?     | Java,Python                                  |
			| Have you written test cases?                 | Yes                                          |
			| Select your department                       | QA                                           |
			| How satisfied are you with our application?  | 4                                            |
			| What is your preferred joining date?         | 30/Jul/2026                                  |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then Recommendation percentage should be calculated correctly for "What is your full name?"

	@TC-SURV-N041
	Scenario: A participant cannot view the Responses tab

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
		And  User add participant "Admin User"
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		Then Proper message should display for no data "No Surveys Available! Click 'Create Survey' or use a template to get started. Learn More"

	@TC-SURV-N042
	Scenario: Response export downloads an XLSX with the confirmed columns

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
		And  User add participant "Admin User"
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User click "Export" button
		Then Downloaded survey file "TestSurvey.xlsx" should have sheet "Responses" with columns:
			| Participant  |
			| Question     |
			| Answer       |
			| Completed On |

	@TC-SURV-N043
	Scenario: Only author, co-author can export responses

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Registered User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User add participant "test user"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then  the Survey sidebar should list the following options:
			| My Surveys |
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		Then "Export" button should be visible

	@TC-SURV-N044
	Scenario: Response export is downloadable within five seconds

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
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User clears the downloaded file "TestSurvey.xlsx"
		When User click "Export" button
		Then Downloaded file "TestSurvey.xlsx" should be available within 5 seconds

	@TC-SURV-N071
	Scenario: A participant cannot read another participant's individual responses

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
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Responses tab should not be available

	@TC-SURV-N090 @EA_DB_Update
	Scenario: An element-sourced recommended value can be applied to the EA model

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then Recommendation percentage should be calculated correctly for source "Actork" attribute "demo"
		And User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Value applied to EA model successfully." should be displayed

	@TC-SURV-N091 @EA_DB_Update
	Scenario: Apply to Model is denied when the user lacks EA element write access

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User removes "Super Admin" from artifact access permissions
		And  User click "Add" button
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		And User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Your account lacks write permissions. Please contact Prolaborate administrator." should be displayed

	@TC-SURV-N170
	Scenario: The Overview participant table renders all five columns with per-participant state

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
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table

		Then Overview participant table should contain columns:
			| Participant Name |
			| Email            |
			| Status           |
			| Completed On     |
			| Actions          |
		And  Overview participant "Registered User" should have status "Completed"
		And  Overview participant "Admin User" should have status "Open"

	@TC-SURV-N171 @TC-SURV-N172
	Scenario: The author can open an individual participant's submitted answers read-only

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Multiple Choice" question "Which programming languages do you know?" with options:
			| Java   |
			| Python |
			| C#     |
		And  User add a Q4 "Dropdown" question "Select your department" with options:
			| QA          |
			| Development |
		And  User add a Q5 "Single Choice" question "Have you written test cases?" with options:
			| Yes |
			| No  |
		And  User add a Q6 "Rating" question "How satisfied are you with our application?"
		And  User add a Q7 "Date" question "What is your preferred joining date?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                                     | Answer                                       |
			| What is your full name?                      | Registered User                              |
			| Please share your feedback about our product | Good for daily tasks and very user-friendly. |
			| Which programming languages do you know?     | Java,Python                                  |
			| Have you written test cases?                 | Yes                                          |
			| Select your department                       | QA                                           |
			| How satisfied are you with our application?  | 4                                            |
			| What is your preferred joining date?         | 30/Jul/2026                                  |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  View the answers of user "Registered User"
		Then "Registered User" responses should be:
			| What is your full name?                      | Registered User                              |
			| Please share your feedback about our product | Good for daily tasks and very user-friendly. |
			| Which programming languages do you know?     | Java, Python                                 |
			| Select your department                       | QA                                           |
			| Have you written test cases?                 | Yes                                          |
			| How satisfied are you with our application?  | 4                                            |
			| What is your preferred joining date?         | 30/07/2026                                   |
		And  User click "Close" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  View the answers of user "Registered User"
		Then "Registered User" responses should be:
			| What is your full name?                      | Registered User                              |
			| Please share your feedback about our product | Good for daily tasks and very user-friendly. |
			| Which programming languages do you know?     | Java, Python                                 |
			| Select your department                       | QA                                           |
			| Have you written test cases?                 | Yes                                          |
			| How satisfied are you with our application?  | 4                                            |
			| What is your preferred joining date?         | 30/07/2026                                   |

	@TC-SURV-N123
	Scenario: A participant's saved progress is not visible to the author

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
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Save Progress" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then All survey questions should show no responses yet

	@TC-SURV-N176
	Scenario: The Overview renders an empty state when the survey resolves to zero participants

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Test1With Dash"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration
		And  User click Remove on action column of "Test1With Dash" Group
		And  User click "Remove" in model window

		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Delete on action column of "Test1With Dash" Group
		And  User click "Delete" in model window

		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		Then Overview cards should show zero counts

	@TC-SURV-N198 @TC-SURV-N199
	Scenario: A deleted responder is archived but their submitted response is retained in the export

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
		And  User click "Next" button
		And  User add participant "test user"
		And  User add participant "Registered User"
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
		And  User click "Submit" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button

		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click More on action column of "test user" User
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		When User select "Responses" tab
		Then deleted user response should be shown as archived user with answer "test user"
		And  User clears the downloaded file "TestSurvey.xlsx"
		And  User click "Export" button
		Then Downloaded survey file "TestSurvey.xlsx" should have sheet "Responses" with columns:
			| Participant  |
			| Question     |
			| Answer       |
			| Completed On |

	@TC-SURV-N342
	Scenario: The Export button exposes a descriptive tooltip and takes keyboard focus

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
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then Export button tooltip should contain "Download as Excel"
		And  Export button should be keyboard focusable

	@TC-SURV-N265
	Scenario: Current Value is shown only for EA-linked questions

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer     |
			| What is your full name? | Admin User |
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then Responses tab should not show a Current Value "N/A" for question "What is your full name?"
		Then Current Value for source "Actork" attribute "demo" should be "2"

	@TC-SURV-N144 @TC-SURV-N267 @EA_DB_Update
	Scenario: Apply to Model writes the recommended value back and Current Value reflects it

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab

		When User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Value applied to EA model successfully." should be displayed
		When User performs browser action Refresh
		And  User select "Responses" tab
		Then Current Value for source "Actork" attribute "demo" should be "3"
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then In element overview page attribute value of "demo" should be
			| 3 |

	@TC-SURV-N276 @TC-SURV-N277 @EA_DB_Update
	Scenario: Apply to Model is withdrawn when the mapped tagged value leaves the MDG profile

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hides specific property "demo" in form designer
		And  User click "Save" button

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		Then Current Value for source "Actork" attribute "demo" should be "N/A"
		When User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Your account lacks write permissions. Please contact Prolaborate administrator." should be displayed

	@TC-SURV-N338 @EA_DB_Update
	Scenario: A user who can read a tagged value but not write it is denied Apply to Model

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		And User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Your account lacks write permissions. Please contact Prolaborate administrator." should be displayed

	@TC-SURV-N273 @EA_DB_Update
	Scenario: A user who can read a tagged value but not write it is denied Apply to Model

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And User removes write access from specific property "demo" in form designer
		And  User click "Save" button

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		And  User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Your account lacks write permissions. Please contact Prolaborate administrator." should be displayed

	@TC-SURV-N268 @TC-SURV-N274 @EA_DB_Update
	Scenario: Apply to Model writes each tagged value type in its EA-correct format

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo    |
			| adHoc   |
			| Integer |
			| script  |
			| Date    |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer      |
			| Actork | demo      | 3           |
			| Actork | adHoc     | Yes         |
			| Actork | script    | Ongoing     |
			| Actork | integer   | 2           |
			| Actork | Date      | 26/Jun/2026 |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab

		When User applies recommended value to model for source "Actork" attribute "script"
		Then PB Alert message "Value applied to EA model successfully." should be displayed
		When User applies recommended value to model for source "Actork" attribute "Date"
		Then PB Alert message "Value applied to EA model successfully." should be displayed

		When User performs browser action Refresh
		And  User select "Responses" tab
		Then Current Value for source "Actork" attribute "script" should be "Ongoing"
		And  Current Value for source "Actork" attribute "Date" should be "26/06/2026"
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then In element overview page attribute value of "script" should be
			| Ongoing |
		Then In element overview page attribute value of "Date" should be
			| 2026-06-26 |

	@TC-SURV-N146 @TC-SURV-N299 @TC-SURV-N302 @EA_DB_Update
	Scenario: A chart bound to the tagged value reflects the Apply to Model change

		When User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Local test package            |
			| Specify Type                | Activity                      |
			| Specify Stereotype          |                               |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     | Basic Properties              |
			| Property Search             | Name                          |
			| Condition                   |                               |
			| Filter Value(s)             | Actork                        |
			| Build Chart based on        | Tagged Values                 |
			| Build Chart based on Search | demo                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Chart should render based on following "2"

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User open the element attribute modal
		And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
		And  User click "Next" in model window
		And  User select attributes for element "Actork":
			| demo |
		And  User click "Next" in model window
		And  User click "Add" button
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Source | Attribute | Answer |
			| Actork | demo      | 3      |
		And  User click "Submit" button
		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		And  User select "Responses" tab
		And  User applies recommended value to model for source "Actork" attribute "demo"
		Then PB Alert message "Value applied to EA model successfully." should be displayed

		When User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User open "testDashboard" from the "Dashboards" table
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "3"

