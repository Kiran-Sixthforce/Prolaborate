@surveyManager
Feature: Survey publish, status and close lifecycle

	Background:
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N028
	Scenario: Publishing an immediate survey sets it Active
		When User open survey "survey test"
		And User click "Next" button
		And User click "Next" button
		And User click "Next" button
		And User click "Publish" button
		Then Survey "survey test" status should be "Active"

	@TC-SURV-N029
	Scenario: Publishing with a future Start Date sets the survey Scheduled
		When User open survey "Future Survey"
		And User set survey start date "31/12/2026"
		And User click "Next" button
		And User click "Next" button
		And User click "Next" button
		And User click "Publish" button
		Then Survey "Future Survey" status should be "Scheduled"

	@TC-SURV-N030
	Scenario: A published survey cannot be reverted to Draft
		When User open survey "No Revert"
		Then Revert to Draft option should not be available

	@TC-SURV-N034
	Scenario: An authorised role can manually close an Active survey
		When User open survey "Manual Close"
		And User click "Close" button
		And User click on "Close" in model window
		Then Survey "Manual Close" status should be "Closed"
		And Non-completed participants should be set to Closed

	@TC-SURV-N035
	Scenario: A plain participant cannot close a survey
		Given Login as "sme1@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Surveys" option under Repository Configuration
		And User open "Manage Surveys" from the Survey sidebar
		And User open survey "No Close For You"
		Then Close option should not be available

	@TC-SURV-N036
	Scenario: A Closed survey can be reopened and becomes Active
		When User open survey "Reopen Me"
		And User click "Reopen" button
		Then Survey "Reopen Me" status should be "Active"
