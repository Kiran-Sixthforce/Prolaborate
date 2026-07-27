@surveyManager
Feature: Survey templates, participants and co-authors

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N023
	Scenario: Selecting a template pre-populates editable questions
		When User click the "Create Survey" card
		And User open Template dropdown
		And User select from dropdown "Lifecycle Assessment"
		And User click "Next" button
		Then Survey should contain 6 questions
		And Survey questions should be editable

	@TC-SURV-N024
	Scenario: Individual users and user groups can be added as participants
		When User open survey "Invite Coverage"
		And User click "Next" button
		And User click "Next" button
		And User add participant "sme1@prolaborate.com"
		And User add participant group "Architecture Team"
		Then Participant list should contain "sme1@prolaborate.com"
		And Participant list should contain "Architecture Team"

	@TC-SURV-N025
	Scenario: An AD group cannot be added directly as a participant
		When User open survey "AD Handling"
		And User click "Next" button
		And User click "Next" button
		Then AD group "AD-Architects" should not be directly selectable as participant

	@TC-SURV-N026
	Scenario: A user cannot be both Co-Author and participant
		When User open survey "Conflict"
		And User open Co-Authors dropdown
		And User select from dropdown "alex@prolaborate.com"
		And User click "Next" button
		And User click "Next" button
		And User add participant group "Architecture Team"
		And User click "Save Draft" button
		Then Co-author and participant conflict error should be displayed "A user cannot be both a co-author and a participant."

	@TC-SURV-N027
	Scenario: A co-author is not shown in the participant list
		When User open survey "Bidirectional"
		And User open Co-Authors dropdown
		And User select from dropdown "sme1@prolaborate.com"
		And User click "Next" button
		And User click "Next" button
		And User search invite user "sme1@prolaborate.com"
		Then User "sme1@prolaborate.com" should not be available as a participant
