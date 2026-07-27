@surveyManager
Feature: Survey Detail page - overview, responses and export

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N038
	Scenario: Survey Detail page shows Overview and Responses tabs with breadcrumb
		When User open survey "Cloud Readiness Q3"
		Then Survey Detail should show "Overview" and "Responses" tabs
		And Breadcrumbs should shown "Repository Configuration / Manage Surveys / Cloud Readiness Q3"

	@TC-SURV-N039
	Scenario: Overview tab shows the five info cards with a days-left sub-label
		When User open survey "Cloud Readiness Q3"
		And User select "Overview" tab
		Then Overview should show info cards:
			| Participants |
			| Responded    |
			| In Progress  |
			| Open         |
			| Due Date     |
		And Due Date card should show a days-left sub-label

	@TC-SURV-N040
	Scenario: Responses tab applies the recommendation logic per question type
		When User open survey "Cloud Readiness Q3"
		And User select "Responses" tab
		Then Response recommendation for "Single Choice Question" should be "Most common: Yes (60%)"
		And Response recommendation for "Rating Question" should be "Average: 4.2"

	@TC-SURV-N041
	Scenario: A participant cannot view the Responses tab
		Given Login as "sme1@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And User open survey "Cloud Readiness Q3"
		Then Responses tab should not be available

	@TC-SURV-N042
	Scenario: Response export downloads an XLSX with the confirmed columns
		When User open survey "Cloud Readiness Q3"
		And User click "Export" button
		Then Downloaded survey file "SurveyResponses_Cloud Readiness Q3.xlsx" should have sheet "Responses" with columns:
			| Participant  |
			| Question     |
			| Answer       |
			| Completed On |

	@TC-SURV-N043
	Scenario: Only author, co-author or admin can export responses
		Given Login as "sme1@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And User open survey "Cloud Readiness Q3"
		Then Export option should not be available
