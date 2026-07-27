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
		When User open survey "Type Coverage"
		And User add a "Yes/No" question "Do you agree?"
		And User add a "Single Choice" question "Pick one"
		And User add a "Multiple Choice" question "Pick many"
		And User add a "Short Answer" question "Your name?"
		And User add a "Paragraph" question "Describe your role"
		And User add a "Rating" question "Rate us"
		And User add a "Date" question "Preferred date"
		Then Survey should contain 7 questions

	@TC-SURV-N018
	Scenario: Publishing a survey with zero questions is blocked
		When User open survey "No Questions"
		And User click "Publish" button
		Then No-questions message should be displayed "At least one question is required."

	@TC-SURV-N019
	Scenario: A Single Choice question with exactly two options can be published
		When User open survey "Two Option"
		And User add a "Single Choice" question "Approve or reject?" with options:
			| Approve |
			| Reject  |
		And User click "Publish" button
		Then Survey should be published successfully

	@TC-SURV-N020
	Scenario: A Single Choice question with only one option is rejected
		When User open survey "One Option"
		And User add a "Single Choice" question "Pick one?" with options:
			| Yes |
		And User click "Publish" button
		Then Choice question validation message should be "Please add at least two options for choice-based questions."

	@TC-SURV-N021
	Scenario: Questions can be reordered by drag-and-drop in a Draft
		When User open survey "Reorder Draft"
		And User drag survey question "Q3" above "Q1"
		Then Survey question order should be "Q3, Q1, Q2"

	@TC-SURV-N022
	Scenario: Structural edits are blocked once a survey is Active
		When User open survey "Locked Structure"
		Then Add question control should be disabled