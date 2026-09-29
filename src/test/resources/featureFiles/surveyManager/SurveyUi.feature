@surveyManager
Feature: Survey UI behaviour - loaders, toasts and localisation

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N075
  Scenario: Loading spinners disappear once survey data has loaded

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    Then Loading spinner should disappear after data loads
    When User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User select "Responses" tab
    Then Loading spinner should disappear after data loads

  @TC-SURV-N076
  Scenario: Survey action toasts render with the correct severity and message

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    When User click "Publish Survey" button
    Then PB Alert message "Survey published successfully." should be displayed with severity "success"

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Save Progress" button
    Then PB Alert message "Survey saved successfully." should be displayed with severity "success"

    When User click "Submit" button
    Then PB Alert message "Survey submitted" should be displayed with severity "success"

  @TC-SURV-N087
  Scenario: Survey module labels are localised and Arabic renders right-to-left

    When User change the application language to "Arabic"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then Survey module labels should not be in English:
      | Manage Surveys |
      | My Surveys     |
      | Templates      |
    And  Page layout direction should be "rtl"

    When User change the application language to "German"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then Survey module labels should not be in English:
      | Manage Surveys |
      | My Surveys     |
    And  Page layout direction should be "ltr"

    When User change the application language to "English"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then the Survey sidebar should list the following options:
      | Manage Surveys |
      | My Surveys     |
      | Templates      |
