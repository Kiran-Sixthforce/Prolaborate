#Author: Kirankumar

Feature: Manage Profiles Testcases - Delete Profile

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC02 @TC03
	Scenario: Check if the user is able to delete a Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click Copy on action column of "Default ProfileDefault" Profile
		And  User click "Save" button
		And  Close Configure window
		And  User click More on action column of "Default Profile-Copy" Profile
		And  User click "Delete" button
		Then Confirmation popup should be shown
		Then Confirmation popup should contain text "Are you sure you want to delete this profile?"
		Then Confirmation popup should contain text "Default Profile-Copy"
		And  User click "Delete Anyway" in model window
		Then PB Alert message "Profile deleted successfully!" should be displayed

	@TC04 @TC08
	Scenario: Check if the Delete option is not shown in the Actions menu of the Default Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click More on action column of "Default ProfileDefault" Profile
		Then dropdown should display following values:
			| Configure Stereotypes |
		Then "Default Profile" checkbox should be disabled in table "{string}"

	@TC05 @TC06 @TC07
	Scenario: Check if the user is able to delete multiple Profiles at a time

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click Copy on action column of "Default ProfileDefault" Profile
		And  User click "Save" button
		And  Close Configure window
		And  User click Copy on action column of "Default ProfileDefault" Profile
		And  User click "Save" button
		And  Close Configure window
		And  User select checkbox of "Default Profile-Copy" in table
		And  User select checkbox of "Default Profile-Copy1" in table
		And  User click "Delete" button
		Then Confirmation popup should be shown
		Then Confirmation popup should contain text "Are you sure you want to delete the following profiles ?"
		Then Confirmation popup should contain text "Default Profile-Copy"
		Then Confirmation popup should contain text "Default Profile-Copy1"
		And  User click "Delete Anyway" in model window
		Then PB Alert message "Profiles deleted successfully!" should be displayed

