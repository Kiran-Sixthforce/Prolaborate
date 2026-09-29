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
    And  User enter "Precedence" into "Survey Name *"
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
    And  survey "Precedence" should have the following values
      | Status | Active |
    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name | My Status |
      | Precedence  | Open      |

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
