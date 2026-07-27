@surveyManager
Feature: Survey Manager access and permissions

	@TC-SURV-N003
	Scenario: Repository user without Survey Management access sees only My Surveys
		Given Login as "admin@prolaborate.com"
		When User open repository
		And User click on burger menu
		And User click on the "Users" option under Repository Configuration
		And User click "Add User" button
		And User enter the user credentials
		And User click "Save" button
		Then Added User should be available in Table
		And Sign out the user
		And Login as "testuser@mail.com"
		And User open repository
		And User open top menu "Surveys"
		Then the Survey sidebar should list only "My Surveys"

	@TC-SURV-N004
	Scenario: Direct URL navigation to management pages without access shows Permission Denied
		Given Login as "viewer@prolaborate.com"
		When User open repository
		And User navigate get "Surveys/List"
		Then Permission Denied page should be displayed
		When User navigate get "Surveys/Create"
		Then Permission Denied page should be displayed
		When User navigate get "Surveys/Templates"
		Then Permission Denied page should be displayed

	@TC-SURV-N006
	Scenario: User with revoked Survey Management access sees Permission Denied
		Given Login as "author2@prolaborate.com"
		When User open repository
		And User open top menu "Surveys"
		And User open survey "Revoked Access Survey"
		Then Permission Denied page should be displayed
