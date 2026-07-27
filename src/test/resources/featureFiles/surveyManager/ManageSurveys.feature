@surveyManager
Feature: Manage Surveys

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N007
	Scenario: Manage Surveys page shows the survey table columns, breadcrumb and templates

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User click "Save Draft" button
		Then Manage Surveys table should contain columns:
			| Survey Name  |
			| Description  |
			| Author Name  |
			| Participants |
			| Response     |
			| Due Date     |
			| Status       |
			| Actions      |
		And  Breadcrumbs should shown "Test Repository / Repository Configuration / Manage Surveys"
		And  Survey template cards should be displayed

	@TC-SURV-N008
	Scenario: Manage Surveys list can be filtered by status
		When User filter surveys by status "Draft"
		Then Survey list should show only "Draft" surveys
		When User filter surveys by status "Active"
		Then Survey list should show only "Active" surveys
		When User filter surveys by status "Closed"
		Then Survey list should show only "Closed" surveys
		When User filter surveys by status "Scheduled"
		Then Survey list should show only "Scheduled" surveys

	@TC-SURV-N009
	Scenario: Multiple draft surveys are bulk-deleted after confirmation
		When User select checkbox of "Draft A" in table
		And User select checkbox of "Draft B" in table
		And User click "Delete" button
		And User click on "Delete" in model window
		Then Survey "Draft A" should not be listed in the Manage Surveys table
		And Survey "Draft B" should not be listed in the Manage Surveys table

	@TC-SURV-N010
	Scenario: Delete option is not shown to a survey co-author
		Given Login as "coauthor@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		Then Delete option should not be shown for survey "Owned by Other"

	@TC-SURV-N011
	Scenario: Copying a survey creates a new Draft with duplicated questions
		When User copy survey "Stakeholder Survey"
		And User click "Save Draft" button
		Then Survey "Stakeholder Survey (Copy)" status should be "Draft"
		And Survey should contain 6 questions
