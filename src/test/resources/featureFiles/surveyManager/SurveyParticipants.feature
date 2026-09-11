@surveyManager
Feature: Survey templates, participants and co-authors

	Background:
		Given Login as "admin@prolaborate.com"
		When  User open repository
		And   User click on burger menu
		And   User click on the "Surveys" option under Repository Configuration
		And   User open "Manage Surveys" from the Survey sidebar

	@TC-SURV-N023
	Scenario: Selecting a template pre-populates editable questions

		When User click the "Create Survey" card
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		Then Survey should contain 6 questions
		And  Survey questions should be editable

	@TC-SURV-N024
	Scenario: Individual users and user groups can be added as participants

		When User click the "Create Survey" card
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User add participant group "Administrators"
		Then Participant list should contain "Registered User"
		And  Participant list should contain "Administrators"

	@TC-SURV-N025
	Scenario: An AD group cannot be added directly as a participant

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group
		And  User click "Add Groups" button
		And   User click on burger menu
		And   User click on the "Surveys" option under Repository Configuration
		And   User open "Manage Surveys" from the Survey sidebar
		When User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User click "Next" button
		And  User click "Next" button
		Then User group "AutotestGroup" should not be listed in the User Groups panel

	@TC-SURV-N026
	Scenario: A user cannot be both Co-Author and participant

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Registered User"
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User click "Next" button
		And  User click "Next" button
		And User add participant group "Test1With Dash"
		And User click "Save Draft" button
		Then PB Alert message "A user cannot be both a co-author and a participant (directly or via a group)." should be displayed

	@TC-SURV-N027
	Scenario: A co-author is not shown in the participant list

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "today"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User open Template (recommended) dropdown
		And  User select from dropdown "Lifecycle Assessment"
		And  User click "Next" button
		And  User click "Next" button
		Then User "Admin User" should not be listed in the Individual Users panel

	@TC-SURV-N069
	Scenario: A direct participant who is also in a co-author group keeps the participant role

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Administrators"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		Then Participant list should contain "Registered User"
		When User click "Next" button
		And  User click "Publish Survey" button
		Then PB Alert message "A user cannot be both a co-author and a participant (directly or via a group)." should not be displayed
		And  survey "TestSurvey" should have the following values
			| Status | Active |
		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name |
			| TestSurvey  |

	@TC-SURV-N070
	Scenario: A direct co-author who is also in a participant group is treated as a co-author

		And  User click the "Create Survey" card
		And  User enter "Precedence 2" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Registered User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  User click "Publish Survey" button
		Then PB Alert message "A user cannot be both a co-author and a participant (directly or via a group)." should not be displayed
		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "Precedence 2" should not be listed in My Surveys
		When User open "Manage Surveys" from the Survey sidebar
		Then survey "Precedence 2" should have the following values
			| Status | Active |

	@TC-SURV-N290
	Scenario: A Draft survey is visible only to its author

		And  User click the "Create Survey" card
		And  User enter "Hidden Draft" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Save Draft" button
		Then survey "Hidden Draft" should have the following values
			| Status | Draft |

		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		Then Survey "Hidden Draft" should not be listed in the Manage Surveys table

		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "Hidden Draft" should not be listed in My Surveys

	@TC-SURV-N289
	Scenario: A co-author gains access to the survey only once the Draft is published

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		Then survey "TestSurvey" should have the following values
			| Status | Active |
		When User open "TestSurvey" from the "Manage Surveys" table
		Then "Export" button should be visible

	@TC-SURV-N109 @TC-SURV-N110
	Scenario: A co-author cannot add the survey author as a participant or as a co-author

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Admin User"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		When Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click Edit on action column of "TestSurvey" Survey
		And  User open Co-Authors dropdown
		Then Dropdown should not contain "Super Admin"
		When User click "Next" button
		And  User click "Next" button
		Then User "Super Admin" should not be listed in the Individual Users panel

	@TC-SURV-N127
	Scenario: An author edit does not disturb an already-submitted response

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Registered User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User open top menu "Surveys"
		And  User select from dropdown "TestSurvey"
		And  User answers the survey:
			| Question                | Answer          |
			| What is your full name? | Registered User |
		And  User click "Submit" button

		And  Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		When User click Edit on action column of "TestSurvey" Survey
		And  User click "Next" button
		And  User update a Q1 question "What is your legal name?"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name | My Status |
			| TestSurvey  | Completed |
		When User open "TestSurvey" from the "My Survey" table
		Then completed survey should be in read-only mode

	@TC-SURV-N215
	Scenario: A member of an AD group nested in an invited portal group sees the survey

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with UserGroupMembership "Administrators"
		And  User click "Add Groups" button

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Administrators"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "AD groupuser"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then survey "TestSurvey" should have the following values
			| My Status | Open |

	@TC-SURV-N216
	Scenario: Removing a user from the invited group revokes their survey visibility

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Test1With Dash"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then My Surveys should list the following surveys:
			| Survey Name |
			| TestSurvey  |

		When Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Test1With Dash" Group
		And  Remove user in group "Registered User"
		And  User click "Save" button

		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "TestSurvey" should not be listed in My Surveys

	@TC-SURV-N217
	Scenario: A co-author group member manages the survey without it appearing in My Surveys

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Test1With Dash"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "TestSurvey" should not be listed in My Surveys

		When User open "Manage Surveys" from the Survey sidebar
		Then survey "TestSurvey" should have the following values
			| Status | Active |
		When User open "TestSurvey" from the "Manage Surveys" table
		Then "Export" button should be visible
		And  Survey Detail should show "Overview" and "Responses" tabs

	@TC-SURV-N291 @TC-SURV-N292
	Scenario: A co-author group member manages the survey without it appearing in My Surveys

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group with UserGroupMembership "Administrators"
		And  User click "Add Groups" button

		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Administrators"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "AD groupuser"
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "TestSurvey" should not be listed in My Surveys

		When User open "Manage Surveys" from the Survey sidebar
		Then survey "TestSurvey" should have the following values
			| Status | Active |
		When User open "TestSurvey" from the "Manage Surveys" table
		Then "Export" button should be visible
		And  Survey Detail should show "Overview" and "Responses" tabs

	@TC-SURV-N310
	Scenario: A user in both a participant group and a co-author group resolves to co-author

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Test1With Dash"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Test2Without Dash"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "My Surveys" from the Survey sidebar
		Then Survey "TestSurvey" should not be listed in My Surveys
		When User open "Manage Surveys" from the Survey sidebar
		Then survey "TestSurvey" should have the following values
			| Status | Active |

	@TC-SURV-N306
	Scenario: Deleting a participant user group empties the survey participant list

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant group "Test1With Dash"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Test1With Dash" Group
		And  Remove Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click Delete on action column of "Test1With Dash" Group
		And  User click "Delete" in model window

		And  User click prolaborate header
		And  User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		And  User open "TestSurvey" from the "Manage Surveys" table
		Then Overview cards should show zero counts

	@TC-SURV-N308
	Scenario: Deleting a co-author group removes its members' management access

		And  User click the "Create Survey" card
		And  User enter "TestSurvey" into "Survey Name *"
		And  Select a To Date "Tomorrow"
		And  User open Co-Authors dropdown
		And  User select from dropdown "Test1With Dash"
		And  User click "Next" button
		And  User add a Q1 "Short Answer" question "What is your full name?"
		And  User click "Next" button
		And  User add participant "Admin User"
		And  User click "Next" button
		And  User click "Publish Survey" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		And  User open "Manage Surveys" from the Survey sidebar
		Then survey "TestSurvey" should have the following values
			| Status | Active |

		When Sign out the user
		And  Login as "admin@prolaborate.com"
		And  User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Test1With Dash" Group
		And  Remove Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click Delete on action column of "Test1With Dash" Group
		And  User click "Delete" in model window

		When Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click on burger menu
		And  User click on the "Surveys" option under Repository Configuration
		Then the Survey sidebar should list the following options:
			| My Surveys |
