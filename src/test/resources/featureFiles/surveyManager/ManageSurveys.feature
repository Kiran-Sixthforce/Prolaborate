@surveyManager
Feature: Manage Surveys

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N007
  Scenario: Manage Surveys page shows the survey table columns, breadcrumb and templates

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    Then Manage Surveys table should contain columns:
      | Survey Name  |
      | Description  |
      | Author Name  |
      | Participants |
      | Response     |
      | Due Date     |
      | Status       |
      | Actions      |
    And  Breadcrumbs should shown "Test Repository / Repository Configuration / Manage Surveys"
    And  Survey template cards should be displayed

  @TC-SURV-N008
  Scenario: Manage Surveys list can be filtered by status

    And  User click the "Create Survey" card
    And  User enter "DraftSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "ActiveSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "ClosedSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "ClosedSurvey" Survey
    And  User click "End Survey" button
    And  User click "End Survey" in model window

    And  User click the "Create Survey" card
    And  User enter "ScheduledSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    When User filter surveys by status "Draft"
    Then Survey list should show only "Draft" surveys
    And  User performs browser action Refresh
    When User filter surveys by status "Active"
    Then Survey list should show only "Active" surveys
    And  User performs browser action Refresh
    When User filter surveys by status "Closed"
    Then Survey list should show only "Closed" surveys
    And  User performs browser action Refresh
    When User filter surveys by status "Scheduled"
    Then Survey list should show only "Scheduled" surveys

  @TC-SURV-N009
  Scenario: Multiple draft surveys are bulk-deleted after confirmation

    And  User click the "Create Survey" card
    And  User enter "Draft A" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  User click the "Create Survey" card
    And  User enter "Draft B" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  User select checkbox of "Draft A" in table
    And  User select checkbox of "Draft B" in table
    And  User click "Delete" button
    And  User click "Delete Anyway" in model window
    Then "Draft A" should not exist in table "Manage Surveys" column 2
    Then "Draft B" should not exist in table "Manage Surveys" column 2

  @TC-SURV-N010
  Scenario: Delete option is not shown to a survey co-author

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User open Co-Authors dropdown
    And  User select from dropdown "Admin User"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    Then "TestSurvey" checkbox should be disabled in table "Manage Surveys"
    And  User click More on action column of "TestSurvey" Survey
    Then Dropdown should not contain "Delete"

  @TC-SURV-N011
  Scenario: Copying a survey creates a new Draft with duplicated questions

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "TestSurvey" Survey
    And  User select from dropdown "Copy"
    Then In Name field should have copied survey name along with Copy in suffix "TestSurvey"

  @TC-SURV-N100
  Scenario: Participant Count and Response columns offer no sort or filter control

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  Manage Surveys column "Participants" should not offer sort or filter control
    And  Manage Surveys column "Response" should not offer sort or filter control

  @TC-SURV-N079
  Scenario: Each survey status badge uses its status style token

    And  User click the "Create Survey" card
    And  User enter "DraftSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "ActiveSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "ScheduledSurvey" into "Survey Name *"
    And  Select a From Date "Tomorrow"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "ClosedSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "ClosedSurvey" Survey
    And  User click "End Survey" button
    And  User click "End Survey" in model window

    Then survey "DraftSurvey" status badge should use style "Draft"
    And  survey "ActiveSurvey" status badge should use style "Active"
    And  survey "ScheduledSurvey" status badge should use style "Scheduled"
    And  survey "ClosedSurvey" status badge should use style "Closed"

  @TC-SURV-N085
  Scenario: Survey names and lists are scoped per repository

    And  User click the "Create Survey" card
    And  User enter "Shared Name" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  User click prolaborate header
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open "Test Repository2" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    Then Survey "Shared Name" should not be listed in the Manage Surveys table
    When User click the "Create Survey" card
    And  User enter "Shared Name" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button
    And  survey "Shared Name" should have the following values
      | Status | Draft |