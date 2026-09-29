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

    And User click on burger menu
    And User click on the "Surveys" option under Repository Configuration
    And User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    Then survey "TestSurvey" should have the following values
      | Status | Active |

  @TC-SURV-N029
  Scenario: Publishing with a future Start Date sets the survey Scheduled

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    Then survey "TestSurvey" should have the following values
      | Status | Scheduled |

  @TC-SURV-N030
  Scenario: A published survey cannot be reverted to Draft

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click Edit on action column of "TestSurvey" Survey
    Then "Save Draft" button should not be visible

  @TC-SURV-N034
  Scenario: An authorised role can manually close an Active survey

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "TestSurvey" Survey
    And  User click "End Survey" button
    And  User click "End Survey" in model window
    Then survey "TestSurvey" should have the following values
      | Status | Closed |
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then survey "TestSurvey" should have the following values
      | My Status | Closed |

  @TC-SURV-N035
  Scenario: A plain participant cannot close a survey

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then More option should not be visible

  @TC-SURV-N036
  Scenario: A Closed survey can be reopened and becomes Active

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "TestSurvey" Survey
    And  User click "End Survey" button
    And  User click "End Survey" in model window
    Then survey "TestSurvey" should have the following values
      | Status | Closed |
    And  User click More on action column of "TestSurvey" Survey
    And  User click "Reopen" button
    Then survey "TestSurvey" should have the following values
      | Status | Active |
