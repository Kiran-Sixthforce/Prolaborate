@surveyManager
Feature: Survey Manager menu visibility

  @TC-SURV-N001
  Scenario: Surveys menu button is visible in the header to an authenticated user

    Given Login as "admin@prolaborate.com"
    When  User open repository
    Then  the "Surveys" menu should be displayed in the header

  @TC-SURV-N002
  Scenario: Survey Management user sees all Survey sidebar options

    Given Login as "Admin"
    When  User open repository
    And   User click on burger menu
    And   User click on the "Surveys" option under Repository Configuration
    Then  the Survey sidebar should list the following options:
      | Manage Surveys |
      | My Surveys     |
      | Templates      |
