@surveyManager
Feature: Create Survey validation

	Background:
		Given Login as "admin@prolaborate.com"

	@TC-SURV-N015
	Scenario: Survey Name exceeding 250 characters is rejected

		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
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
