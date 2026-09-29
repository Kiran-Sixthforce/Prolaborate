@surveyManager
Feature: Survey question structural edit rules and option editing

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N116
  Scenario: The author cannot enter answer values in the Design step preview

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Rating" question "How satisfied are you with our application?"
    And  User add a Q3 "Date" question "What is your preferred joining date?"
    Then Design step preview input for question "What is your full name?" should be non-interactive
    And  Design step preview input for question "How satisfied are you with our application?" should be non-interactive
    And  Design step preview input for question "What is your preferred joining date?" should be non-interactive

  @TC-SURV-N282
  Scenario: A custom question in a Draft allows Type, Options and Required to be edited

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Single Choice" question "Have you written test cases?" with options:
      | Yes |
      | No  |
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Question type selector should be available for Q1
    And  Question options should be editable for Q1
    And  Required toggle should be editable for Q1

  @TC-SURV-N283
  Scenario: A template-sourced question locks Type, Options and Required even in a Draft

    And  User click the "Create Survey" card
    And  User open Template (recommended) dropdown
    And  User select from dropdown "Lifecycle Assessment"
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Question type selector should not be available for Q1
    And  Question options should not be editable for Q1
    And  Survey questions should be editable

  @TC-SURV-N284 @EA_DB_Update
  Scenario: An EA-sourced question locks Type, Options and Required in a Draft

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User open the element attribute modal
    And  User select element "Actork" with type "Activity" and stereotype "BPMN2.0::Activity"
    And  User click "Next" in model window
    And  User select attributes for element "Actork":
      | demo |
    And  User click "Next" in model window
    And  User click "Add" button
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Question type selector should not be available for Q1
    And  Question options should not be editable for Q1

  @TC-SURV-N285
  Scenario: The Type dropdown shows in Add and Draft-edit but is hidden on a published survey

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    Then Question type selector should be available for Q1

    When User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Question type selector should be available for Q1

    When User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Question type selector should not be available for Q1

  @TC-SURV-N286
  Scenario: Question text and position stay editable after the survey is Active

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User add a Q3 "Date" question "What is your preferred joining date?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    When User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    And  User update a Q1 question "What is your legal name?"
    And  User drag survey question "Q3" above "Q1"
    Then survey questions should be displayed in the following order
      | What is your preferred joining date?         |
      | What is your legal name?                     |
      | Please share your feedback about our product |
    And  Question type selector should not be available for Q1
    And  Add question control should be disabled

  @TC-SURV-N322
  Scenario: Options can be added and removed on a custom Single Choice question in a Draft

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Single Choice" question "Pick one" with options:
      | A |
      | B |
      | C |
    And  User click "Save Draft" button

    When User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    And  User add option "D" to Q1
    And  User remove option "B" from Q1
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Q1 options should be:
      | A |
      | C |
      | D |

  @TC-SURV-N323
  Scenario: Options can be added and removed on a custom Multiple Choice question in a Draft

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Multiple Choice" question "Pick any" with options:
      | X |
      | Y |
      | Z |
    And  User click "Save Draft" button

    When User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    And  User add option "W" to Q1
    And  User remove option "Y" from Q1
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Q1 options should be:
      | X |
      | Z |
      | W |

  @TC-SURV-N324
  Scenario: Dropdown question option changes reach the live respond page

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Dropdown" question "Select your priority" with options:
      | Low    |
      | Medium |
      | High   |
    And  User click "Save Draft" button

    When User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    And  User add option "Critical" to Q1
    And  User remove option "Medium" from Q1
    And  User click "Save Draft" button
    And  User click Edit on action column of "TestSurvey" Survey
    And  User click "Next" button
    Then Q1 options should be:
      | Low      |
      | High     |
      | Critical |

    When User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Question             | Answer   |
      | Select your priority | Critical |
    And  User click "Submit" button
    Then PB Alert message "Survey submitted successfully." should be displayed

  @TC-SURV-N331
  Scenario: A participant can submit while leaving a non-required question blank

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User marks Q2 as not required
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    When User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    Then PB Alert message "Survey submitted successfully." should be displayed
    And  My Surveys should list the following surveys:
      | Survey Name | My Status |
      | TestSurvey  | Completed |
