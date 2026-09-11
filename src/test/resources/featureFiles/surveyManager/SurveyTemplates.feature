@surveyManager
Feature: Survey Templates - system and custom templates

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration

	@TC-SURV-N055
	Scenario: Templates page shows System and Custom sections with the four system templates

		When User open "Templates" from the Survey sidebar
		Then System Templates section should be displayed
		And  Templates page should list system templates:
			| Lifecycle Assessment       |
			| Application Rationalization |
			| Cloud Readiness Assessment |
			| Stakeholder Assessment     |
		And  Custom Templates section should be displayed
		And  Breadcrumbs should shown "Test Repository / Repository Configuration / Survey Templates"

	@TC-SURV-N056
	Scenario: Clicking a template card opens a preview modal listing every question

		When User open "Templates" from the Survey sidebar
		And  User open template "Lifecycle Assessment" preview
		Then Template preview should be displayed for "Lifecycle Assessment"
		And Template preview should show 6 questions and primary type "System Template"
		And Template preview should contain 6 questions
		And "Cancel" button should be visible
		And "Use Template" button should be visible

	@TC-SURV-N057 @TC-SURV-N117
	Scenario: Saving a custom template with a duplicate name is rejected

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

		And  User click More on action column of "Cloud Q3" Survey
		And  User select from dropdown "Save as Template"

		Then PB Alert message "A custom template with this survey name already exists." should be displayed
		When User open "Templates" from the Survey sidebar
		Then Custom Templates section should list "Cloud Q3" exactly 1 time

	@TC-SURV-N058
	Scenario: Custom templates can be deleted but system templates cannot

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
		When User open "Templates" from the Survey sidebar
		Then Template "Cloud Q3" should be listed
		And  Delete option should be available for template "Cloud Q3"
		And  Delete option should not be available for template "Lifecycle Assessment"
		When User delete template "Cloud Q3"
		And  User click "Delete" in model window
		Then Template "Cloud Q3" should not be listed
		And  Templates page should list system templates:
			| Lifecycle Assessment |

	@TC-SURV-N118
	Scenario: A custom template deleted by one admin disappears for other survey managers

		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Shared Template" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "Shared Template" Survey
		And  User select from dropdown "Save as Template"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Templates" from the Survey sidebar
		Then Template "Shared Template" should be listed

		When Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Templates" from the Survey sidebar
		And  User delete template "Shared Template"
		And  User click "Delete" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Templates" from the Survey sidebar
		Then Template "Shared Template" should not be listed

	@TC-SURV-N335
	Scenario: A survey can be saved as a template when the same name exists in another repository

		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Annual Review" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "Annual Review" Survey
		And  User select from dropdown "Save as Template"

		And  User click prolaborate header
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "Annual Review" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  User click "Publish Survey" button
		And  User click More on action column of "Annual Review" Survey
		And  User select from dropdown "Save as Template"

		Then PB Alert message "Survey saved as a custom template successfully." should be displayed
		When User open "Templates" from the Survey sidebar
		Then Template "Annual Review" should be listed
