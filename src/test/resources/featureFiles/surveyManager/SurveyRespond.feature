@surveyManager
Feature: Survey respond - My Surveys, answering, save progress and submit

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N046
	Scenario: My Surveys lists each assigned survey with its participation status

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
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		When User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name | My Status |
			| TestSurvey  | Open      |
		And  Breadcrumbs should shown "Test Repository / Repository Configuration / My Surveys"

	@TC-SURV-N048
	Scenario: Saving progress sets the participant status to In Progress and persists answers

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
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
		And  User click "Save Progress" button
		Then PB Alert message "Survey saved successfully." should be displayed
		When User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name | My Status   |
			| TestSurvey  | In Progress |
		When User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		Then Survey answers should be retained:
			| Question                | Answer          |
			| What is your full name? | Registered User |

	@TC-SURV-N049
	Scenario: Submitting finalises the response and locks further edits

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
		Then PB Alert message "Survey submitted successfully." should be displayed
		Then My Surveys should list the following surveys:
			| Survey Name | My Status |
			| TestSurvey  | Completed |
		And  User open "TestSurvey" from the "My Survey" table
		Then Completed survey answers should be:
			| Question                | Answer          |
			| What is your full name? | Registered User |

	@TC-SURV-N050
	Scenario: A scheduled survey cannot be answered before its Start Date

		And  User click the "Create Survey" card
		And  User enter "Future Survey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Survey page should display message "Scheduled to begin on" when hover in survey name "Future Survey"

	@TC-SURV-N051
	Scenario: Submitting with an unanswered required question is rejected and nothing is saved

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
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
		Then PB Alert message "Please answer all required questions before submitting. 1 required question(s) unanswered." should be displayed
		When User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then My Surveys should list the following surveys:
			| Survey Name | My Status |
			| TestSurvey  | Open      |

	@TC-SURV-N052
	Scenario: A Completed participant sees a read-only view of the survey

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
		And  User click "Submit" button
		And  User open "TestSurvey" from the "My Survey" table
		Then completed survey should be in read-only mode

	@TC-SURV-N053
	Scenario: Closing a survey preserves an In Progress participant's partial answers read-only

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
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
		When User click More on action column of "TestSurvey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window
		Then survey "TestSurvey" should have the following values
			| Status | Closed |
		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name | My Status |
			| TestSurvey  | Closed    |
		And  User open "TestSurvey" from the "My Survey" table
		Then Completed survey answers should be:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		Then completed survey should be in read-only mode

	@TC-SURV-N080
	Scenario: The respond header badge reflects the survey mode and timing

		And  User click the "Create Survey" card
		And  User enter "Future Survey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click the "Create Survey" card
		And  User enter "Active Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		When User open top menu "Surveys"
		And  User select from dropdown "Future Survey"
		Then Respond header badge should be "Starts on"

		When User open top menu "Surveys"
		And  User select from dropdown "Active Survey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button
		When User open top menu "Surveys"
		And  User select from dropdown "Active Survey"
		Then Respond header badge should be "Completed"

	@TC-SURV-N081
	Scenario: The respond progress bar shows the answered count out of the total

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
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
		Then Respond progress should be "1 / 2 answered"

	@TC-SURV-N097
	Scenario: Whitespace-only text answers are treated as empty on submit

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		When User enters only spaces in question "What is your full name?"
		And  User enters only spaces in question "Please share your feedback about our product"
		And  User click "Submit" button
		Then PB Alert message "Please answer all required questions before submitting. 2 required question(s) unanswered." should be displayed

	@TC-SURV-N106 @TC-SURV-N107
	Scenario: A Scheduled survey cannot be answered and shows its not-yet-open message and styling

		And  User click the "Create Survey" card
		And  User enter "Future Survey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then survey "Future Survey" status badge should use style "Scheduled"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Survey page should display message "Scheduled to begin on" when hover in survey name "Future Survey"
		And  User performs browser action Back
		And  My Surveys action "Respond" should be disabled for survey "Future Survey"

	@TC-SURV-N115
	Scenario: Answers stay isolated when option labels repeat across questions

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Single Choice" question "Do you use Java?" with options:
			| Yes |
			| No  |
		And  User add a Q2 "Single Choice" question "Do you use Python?" with options:
			| Yes |
			| No  |
		And  User add a Q3 "Short Answer" question "How many years of Java?"
		And  User add a Q4 "Short Answer" question "How many years of Python?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		When User answers the survey:
			| Question                  | Answer |
			| Do you use Java?          | Yes    |
			| Do you use Python?        | No     |
			| How many years of Java?   | 5      |
			| How many years of Python? | 2      |
		And  User click "Submit" button
		And  User open "TestSurvey" from the "My Survey" table
		Then Survey answers should be retained:
			| Question                  | Answer |
			| Do you use Java?          | Yes    |
			| Do you use Python?        | No     |
			| How many years of Java?   | 5      |
			| How many years of Python? | 2      |

	@TC-SURV-N147 @TC-SURV-N178 @TC-SURV-N179 @TC-SURV-N180 @TC-SURV-N181 @TC-SURV-N182
	Scenario: The My Surveys action column reflects each participation status

		And  User click the "Create Survey" card
		And  User enter "Open Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click the "Create Survey" card
		And  User enter "Progress Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click the "Create Survey" card
		And  User enter "Done Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click the "Create Survey" card
		And  User enter "Closed Survey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click More on action column of "Closed Survey" Survey
		And  User click "End Survey" button
		And  User click "End Survey" in model window

		And  User click the "Create Survey" card
		And  User enter "Future Survey" into "Survey Name *"
		And  Select a From Date "Tomorrow"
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
		And  User select from dropdown "Progress Survey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Save Progress" button

		And  User open top menu "Surveys"
		And  User select from dropdown "Done Survey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button

		Then My Surveys action "Respond" should be enabled for survey "Open Survey"
		And  My Surveys action "Respond" should be enabled for survey "Progress Survey"
		And  My Surveys action "View" should be enabled for survey "Done Survey"
		And  My Surveys action "View" should be enabled for survey "Closed Survey"
		And  My Surveys action "Respond" should be disabled for survey "Future Survey"
		And  My Surveys action "Respond" tooltip for survey "Future Survey" should contain "Scheduled to begin on"

		When User open "Done Survey" from the "My Survey" table
		Then completed survey should be in read-only mode
