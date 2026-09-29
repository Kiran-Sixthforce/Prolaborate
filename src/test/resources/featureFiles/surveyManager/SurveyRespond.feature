@surveyManager
Feature: Survey respond - My Surveys, answering, save progress and submit

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N046
  Scenario: My Surveys lists each assigned survey with its participation status

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    When User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name      | My Status |
      | Lifecycle Review | Open      |
    And  Breadcrumbs should shown "Test Repository / Repository Configuration / My Surveys"

  @TC-SURV-N048
  Scenario: Saving progress sets the participant status to In Progress and persists answers

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    When User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Save Progress" button
    Then PB Alert message "Survey saved successfully." should be displayed
    When User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name      | My Status   |
      | Lifecycle Review | In Progress |
    When User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    Then Survey answers should be retained:
      | Question                | Answer          |
      | What is your full name? | Registered User |

  @TC-SURV-N049
  Scenario: Submitting finalises the response and locks further edits

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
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
    And  User select from dropdown "Lifecycle Review"
    When User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    Then PB Alert message "Survey submitted" should be displayed
    When User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name      | My Status |
      | Lifecycle Review | Completed |
    When User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    Then Survey response should be read-only

  @TC-SURV-N050
  Scenario: A scheduled survey cannot be answered before its Start Date

    And  User click the "Create Survey" card
    And  User enter "Future Survey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    When User open top menu "Surveys"
    And  User select from dropdown "Future Survey"
    Then Survey respond page should display message "This survey is not yet open for responses."
    And  Survey response should be read-only

  @TC-SURV-N051
  Scenario: Submitting with an unanswered required question is rejected and nothing is saved

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    When User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    Then PB Alert message "Required questions unanswered" should be displayed
    When User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name      | My Status |
      | Lifecycle Review | Open      |

  @TC-SURV-N052
  Scenario: A Completed participant sees a read-only view of the survey

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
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
    And  User select from dropdown "Lifecycle Review"
    And  User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    When User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    Then Survey response should be read-only

  @TC-SURV-N053
  Scenario: Closing a survey preserves an In Progress participant's partial answers read-only

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    And  User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Save Progress" button
    And  Sign out the user
    And  Login as "admin@prolaborate.com"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    When User click More on action column of "Lifecycle Review" Survey
    And  User click "End Survey" button
    And  User click "End Survey" in model window
    Then survey "Lifecycle Review" should have the following values
      | Status | Closed |
    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name      | My Status |
      | Lifecycle Review | Closed    |
    When User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    Then Survey answers should be retained:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  Survey response should be read-only

  @TC-SURV-N080
  Scenario: The respond header badge reflects the survey mode and timing

    And  User click the "Create Survey" card
    And  User enter "Future Survey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "Active Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    When User open top menu "Surveys"
    And  User select from dropdown "Future Survey"
    Then Respond header badge should be "Starts on"

    When User open top menu "Surveys"
    And  User select from dropdown "Active Survey"
    And  User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    When User open top menu "Surveys"
    And  User select from dropdown "Active Survey"
    Then Respond header badge should be "Completed"

  @TC-SURV-N081
  Scenario: The respond progress bar shows the answered count out of the total

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User add a Q3 "Single Choice" question "Have you written test cases?" with options:
      | Yes |
      | No  |
    And  User add a Q4 "Rating" question "How satisfied are you with our application?"
    And  User add a Q5 "Date" question "What is your preferred joining date?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    When User answers the survey:
      | Question                                     | Answer                                       |
      | What is your full name?                      | Registered User                              |
      | Please share your feedback about our product | Good for daily tasks and very user-friendly. |
    Then Respond progress should be "2 of 5 answered"

  @TC-SURV-N097
  Scenario: Whitespace-only text answers are treated as empty on submit

    And  User click the "Create Survey" card
    And  User enter "Lifecycle Review" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Lifecycle Review"
    When User enters only spaces in question "What is your full name?"
    And  User enters only spaces in question "Please share your feedback about our product"
    And  User click "Submit" button
    Then PB Alert message "Required questions unanswered" should be displayed
    And  Survey answers should be empty for:
      | What is your full name?                      |
      | Please share your feedback about our product |
