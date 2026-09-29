@surveyManager
Feature: Create Survey validation

  Background:
    Given Login as "admin@prolaborate.com"

  @TC-SURV-N015
  Scenario: Survey Name exceeding 250 characters is rejected

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    Then PB Alert message "The length of 'Name' must be 250 characters or fewer. You entered 251 characters." should be displayed

  @TC-SURV-N013
  Scenario: Survey Name is required and must be unique within the repository

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  User click the "Create Survey" card
    And  Select a To Date "today"
    And  User click "Save Draft" button
    Then Survey name error should be "Survey name is required"
    When User enter "TestSurvey" into "Survey Name *"
    And  User click "Save Draft" button
    Then Survey name error should be "A survey with this name already exists in this repository."

  @TC-SURV-N093
  Scenario: Survey Name of only spaces is rejected and the survey is not created

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "   " into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    Then Survey name error should be "Survey name is required"
    And  Create Survey wizard should still be displayed

  @TC-SURV-N095
  Scenario Outline: Survey Name length boundary is enforced at 250 characters

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter a survey name of <length> characters
    And  Select a To Date "today"
    And  User click "Save Draft" button
    Then PB Alert message "<message>" should be displayed

    Examples:
      | length | message                                                                           |
      | 249    | Survey saved as draft.                                                            |
      | 250    | Survey saved as draft.                                                            |
      | 251    | The length of 'Name' must be 250 characters or fewer. You entered 251 characters. |
      | 500    | The length of 'Name' must be 250 characters or fewer. You entered 500 characters. |
      | 501    | The length of 'Name' must be 250 characters or fewer. You entered 501 characters. |

  @TC-SURV-N096
  Scenario: Survey description entered in the wizard is shown against the survey

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  User enter survey description "Quarterly cloud readiness review"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    Then survey "TestSurvey" should have the following values
      | Description | Quarterly cloud readiness review |

  @TC-SURV-N077
  Scenario: Step 1 shows the matching validation message for each invalid condition

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User click "Next" button
    Then Survey name error should be "Survey name is required"

    When User enter "TestSurvey" into "Survey Name *"
    And  User click "Next" button
    Then Survey "End Date" date error should be "End date is required"

    And  Select a To Date "yesterday"
    And  User click "Next" button
    Then Survey "End Date" date error should be "End date must not be before start date"

  @TC-SURV-N082
  Scenario: Cancelling the wizard with unsaved changes prompts before discarding

    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  User click "Cancel" button
    Then Discard window should be appeared
    When User click "Go Back" in model window
    Then Create Survey wizard should still be displayed
