@surveyManager
Feature: Create Survey validation

	Background:
		Given Login as "admin@prolaborate.com"

	@TC-SURV-N015
	Scenario: Survey Name exceeding 250 characters is rejected

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Save Draft" button
		Then PB Alert message "The length of 'Name' must be 250 characters or fewer. You entered 251 characters." should be displayed

	@TC-SURV-N013
	Scenario: Survey Name is required and must be unique within the repository

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Save Draft" button
		And  User click the "Create Survey" card
		And  Select a To Date "today"
		And  User click "Save Draft" button
		Then Survey name error should be "Survey name is required"
		When User enter "TestSurvey" into "Survey Name *"
		And  User click "Save Draft" button
		Then Survey name error should be "A survey with this name already exists in this repository."

	@TC-SURV-N093
	Scenario: Survey Name of only spaces is rejected and the survey is not created

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "   " into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		Then Survey name error should be "Survey name is required"
		And  Create Survey wizard should still be displayed

	@TC-SURV-N095
	Scenario Outline: Survey Name length boundary is enforced at 250 characters

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter a survey name of <length> characters
		And  Select a To Date "today"
		And  User click "Save Draft" button
		Then PB Alert message "<message>" should be displayed

		Examples:
			| length | message                                                                           |
			| 249    | Survey saved as draft.                                                            |
			| 250    | Survey saved as draft.                                                            |
			| 251    | The length of 'Name' must be 250 characters or fewer. You entered 251 characters. |
			| 500    | The length of 'Name' must be 250 characters or fewer. You entered 500 characters. |
			| 501    | The length of 'Name' must be 250 characters or fewer. You entered 501 characters. |

	@TC-SURV-N096
	Scenario: Survey description entered in the wizard is shown against the survey

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  User enter survey description "Quarterly cloud readiness review"
		And  Select a To Date "today"
		And  User click "Save Draft" button
		Then survey "TestSurvey" should have the following values
			| Description | Quarterly cloud readiness review |

	@TC-SURV-N077
	Scenario: Step 1 shows the matching validation message for each invalid condition

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User click "Next" button
		Then Survey name error should be "Survey name is required"

		When User enter "TestSurvey" into "Survey Name *"
		And  User click "Next" button
		Then Survey "End Date" date error should be "End date is required"

		And  Select a To Date "yesterday"
		And  User click "Next" button
		Then Survey "End Date" date error should be "End date must not be before start date"

	@TC-SURV-N082
	Scenario: Cancelling the wizard with unsaved changes prompts before discarding

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  User click "Cancel" button
		Then Discard window should be appeared
		When User click "Go Back" in model window
		Then Create Survey wizard should still be displayed

	@TC-SURV-N103
	Scenario: Cancelling the wizard with nothing entered does not prompt to discard

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User click "Cancel" button
		Then Discard window should not be appeared

	@TC-SURV-N204
	Scenario: Every Step 1 field is restored when the Draft is reopened

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  User enter survey description "Quarterly cloud readiness review"
		And  Select a To Date "Tomorrow"
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User enable the "Email Notifications" toggle
		And  User click "Save Draft" button
		When User click Edit on action column of "TestSurvey" Survey
		Then Step 1 fields should be restored:
			| Survey Name         | TestSurvey                       |
			| Description         | Quarterly cloud readiness review |
			| Email Notifications | true                             |

	@TC-SURV-N128
	Scenario: The wizard cannot advance past Invite when no participant is selected

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		Then "Next" button should be disable

	@TC-SURV-N207
	Scenario: A drag-and-drop reorder survives save and reopen

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Date" question "What is your preferred joining date?"
		When User drag survey question "Q3" above "Q1"
		And  User click "Save Draft" button
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		Then survey questions should be displayed in the following order
			| What is your preferred joining date?         |
			| What is your full name?                      |
			| Please share your feedback about our product |

	@TC-SURV-N141 @TC-SURV-N210
	Scenario: Step 4 renders every question type as a read-only preview

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Multiple Choice" question "Which programming languages do you know?" with options:
			| Java   |
			| Python |
		And  User add a Q4 "Dropdown" question "Select your department" with options:
			| QA          |
			| Development |
		And  User add a Q5 "Single Choice" question "Have you written test cases?" with options:
			| Yes |
			| No  |
		And  User add a Q6 "Rating" question "How satisfied are you with our application?"
		And  User add a Q7 "Date" question "What is your preferred joining date?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		Then Step 4 preview should be read-only
		And  Step 4 preview badge should be "Preview mode (read-only)"

	@TC-SURV-N330
	Scenario: A 250-character survey name renders in the Step 4 preview without breaking layout

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "This is a sample test description created to validate the maximum character limit of a text field. It contains enough meaningful content to verify that the application accepts exactly the allowed number of characters without truncation." into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		Then Step 4 preview header should not overflow

	@TC-SURV-N339
	Scenario: The co-author selector uses the same placeholder wording as the participant field

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		Then Survey wizard control "Co-Authors" placeholder should be "Select user and user group"

	@TC-SURV-N197
	Scenario: Custom templates are grouped under Custom in the Step 1 template selector

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Cloud Q3" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "Cloud Q3" Survey
		And  User select from dropdown "Save as Template"
		When User click the "Create Survey" card
		And  User open Template (recommended) dropdown
		Then Template selector should group "Cloud Q3" under "Custom Templates"
		And  Template selector should group "Lifecycle Assessment" under "Predefined Templates"

	@TC-SURV-N137
	Scenario: The Step 3 participant picker filters users and groups by search text

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button

		When User search participants for "registered"
		Then Participant picker should list only:
			| Registered User |
		When User search participants for "NoSuchPersonHere"
		Then Participant picker should show the no-match empty state

	@TC-SURV-N192 @TC-SURV-N193
	Scenario: The invite picker separates Users from User Groups and records the invitee type

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		Then Participant picker should show sections:
			| Individual Users |
			| User Groups      |

		When User add participant "Registered User"
		And  User add participant group "Administrators"
		Then Participant list should contain "Registered User"
		Then Participant list should contain "Administrators"
		Then Participant "Registered User" should have type "User"
		Then Participant "Administrators" should have type "Group"
