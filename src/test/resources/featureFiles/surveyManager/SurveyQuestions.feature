@surveyManager
Feature: Survey question authoring and publishing rules

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N016
	Scenario: Each supported question type can be added to a survey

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
		Then Survey should contain 7 questions

	@TC-SURV-N018
	Scenario: Publishing a survey with zero questions is blocked

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		Then "Next" button should be disable

	@TC-SURV-N019
	Scenario: A Single Choice question with exactly two options can be published

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		And  User add a Q1 "Single Choice" question "Have you written test cases?" with options:
			| Yes |
			| No  |
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then PB Alert message "Survey published successfully." should be displayed

	@TC-SURV-N020
	Scenario: A Single Choice question with only one option is rejected

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		And  User add a Q1 "Single Choice" question "Have you written test cases?" with options:
			| Yes |
		And  User click "Next" button
		Then PB Alert message "Please add at least two options for choice-based questions." should be displayed

	@TC-SURV-N021
	Scenario: Questions can be reordered by drag-and-drop in a Draft

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Date" question "What is your preferred joining date?"
		When User drag survey question "Q3" above "Q1"
		Then survey questions should be displayed in the following order
			| What is your preferred joining date?         |
			| What is your full name?                      |
			| Please share your feedback about our product |

	@TC-SURV-N022
	Scenario: Structural edits are blocked once a survey is Active

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
		And  User add a Q3 "Date" question "What is your preferred joining date?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		Then Add question control should be disabled

	@TC-SURV-N078
	Scenario: Editing a non-draft survey locks the structural controls with a tooltip

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click Edit on action column of "TestSurvey" Survey
		Then Survey wizard control "Template selector" should be disabled
		And  Survey wizard control "Email notifications" should be disabled
		When User click "Next" button
		Then Survey wizard control "Add Question" should be disabled
		And  Survey wizard control "Gather Input" should be disabled
		And  Survey wizard control "Question type selector" should be disabled
		And  Survey wizard control "Delete question" should be disabled
		And  Survey wizard control "Add Question" tooltip should be "Questions cannot be added or removed after survey is created"
		And  Survey wizard control "Gather Input" tooltip should be "Questions cannot be added or removed after survey is created"
		And  Survey wizard control "Delete question" tooltip should be "Questions cannot be added or removed after survey is created"

	@TC-SURV-N088
	Scenario: Question type selector offers only the in-scope question types

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		Then Question type selector should offer only:
			| Short Answer    |
			| Paragraph       |
			| Multiple Choice |
			| Dropdown        |
			| Single Choice   |
			| Rating          |
			| Date            |

	@TC-SURV-N083
	Scenario: Only supported tagged value types are selectable in the attribute modal

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Next" button
		When User open the element attribute modal
		And  User select element "Cognos_1"
		And  User click "Next" in model window
		Then Attribute modal should offer the following tagged value types:
			| Type    | Offer |
			| String  | true  |
			| Date    | true  |
			| Boolean | true  |
			| Enum    | true  |
			| Integer | true  |
			| Decimal | false |
			| Float   | false |
			| URL     | false |
			| File    | false |
			| RefGUID | false |
			| Const   | false |

	@TC-SURV-N084
	Scenario: EA attribute types generate the mapped question type with a source badge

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
			| demo   |
			| adHoc  |
			| script |
			| Date   |
		And  User click "Next" in model window
		And  User click "Add" button
		Then Generated questions should be:
			| Attribute | Question Type | Source Badge |
			| demo      | Dropdown      | Actork       |
			| adHoc     | Single Choice | Actork       |
			| script    | Short answer  | Actork       |
			| Date      | Date          | Actork       |
