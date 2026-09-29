@surveyManager
Feature: Survey list search, filtering, sorting and pagination

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N136 @TC-SURV-N158
  Scenario: Manage Surveys global search filters the list by survey name

    And  User click the "Create Survey" card
    And  User enter "Quarterly Review" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "Annual Audit" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    When User search surveys for "Quarterly"
    Then Manage Surveys table should list only:
      | Quarterly Review |

  @TC-SURV-N159
  Scenario: Manage Surveys global search also matches the Description field

    And  User click the "Create Survey" card
    And  User enter "Quarterly Review" into "Survey Name *"
    And  User enter survey description "Cloud readiness for the platform team"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "Annual Audit" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    When User search surveys for "platform team"
    Then Manage Surveys table should list only:
      | Quarterly Review |

  @TC-SURV-N160
  Scenario: Manage Surveys search is case-insensitive

    And  User click the "Create Survey" card
    And  User enter "Quarterly Review" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "Annual Audit" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    When User search surveys for "quarterly"
    Then Manage Surveys table should list only:
      | Quarterly Review |
    When User search surveys for "QUARTERLY"
    Then Manage Surveys table should list only:
      | Quarterly Review |

  @TC-SURV-N163
  Scenario: A Manage Surveys search with no matches shows the empty-state message

    And  User click the "Create Survey" card
    And  User enter "Quarterly Review" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    When User search surveys for "NoSuchSurveyName"
    Then Manager Survey page should display message "No Surveys Available!"

  @TC-SURV-N161
  Scenario: The Status column filter supports selecting several statuses at once

    And  User click the "Create Survey" card
    And  User enter "DraftSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  User click the "Create Survey" card
    And  User enter "ActiveSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "ClosedSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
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
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    When User filter surveys by statuses:
      | Draft  |
      | Active |
    Then Manage Surveys table should list only:
      | DraftSurvey  |
      | ActiveSurvey |

  @TC-SURV-N131
  Scenario: Manage Surveys sorts on Survey Name, Author, Due Date and Status only

    And  User click the "Create Survey" card
    And  User enter "Alpha Survey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Save Draft" button

    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "Zulu Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User open Co-Authors dropdown
    And  User select from dropdown "Super Admin"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

    Then Manage Surveys column "Survey Name" should be sortable both directions
    And  Manage Surveys column "Author Name" should be sortable both directions
    And  Manage Surveys column "Due Date" should be sortable both directions
    And  Manage Surveys column "Status" should be sortable both directions
    And  Manage Surveys column "Description" should not offer sort or filter control
    And  Manage Surveys column "Participants" should not offer sort or filter control
    And  Manage Surveys column "Response" should not offer sort or filter control
    And  Manage Surveys column "Actions" should not offer sort or filter control

  @TC-SURV-N184 @TC-SURV-N185
  Scenario: Manage Surveys defaults to ten rows and pages through the rest server-side

    When Adding multiple number of surveys (i = 25)
    Then Manage Surveys should show 20 rows
    And  Survey pagination should offer more than one page
    And  Survey page 1 and page 2 should list different surveys

  @TC-SURV-N186
  Scenario: The paginator reports total and filtered record counts

    And  User click the "Create Survey" card
    And  User enter "Zulu Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "Your name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Adding multiple number of surveys (i = 12)
    Then Survey pagination summary should contain "of 13"
    And  User filter surveys by status "Draft"
    Then Survey pagination summary should contain "filtered from"

  @TC-SURV-N190
  Scenario: Changing the page size updates the number of rows rendered

    When Adding multiple number of surveys (i = 25)
    Then Manage Surveys should show 20 rows
    When User set survey page size to 10
    Then Manage Surveys should show 10 rows

  @TC-SURV-N191
  Scenario: A list that fits one page renders no extra pages

    When Adding multiple number of surveys (i = 5)
    Then Manage Surveys should show 5 rows
    And  Survey pagination should offer a single page

  @TC-SURV-N132
  Scenario: My Surveys sorts on Survey Name, Author, My Status and Due Date only

    And  User click the "Create Survey" card
    And  User enter "Alpha Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "Zulu Survey" into "Survey Name *"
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
    Then My Surveys column "Survey Name" should be sortable both directions
    And  My Surveys column "Author" should be sortable both directions
    And  My Surveys column "My Status" should be sortable both directions
    And  My Surveys column "Due Date" should be sortable both directions
    And  My Surveys column "Description" should not offer sort control
    And  My Surveys column "Actions" should not offer sort control

  @TC-SURV-N164
  Scenario: My Surveys global search matches survey name and description

    And  User click the "Create Survey" card
    And  User enter "Quarterly Review" into "Survey Name *"
    And  User enter survey description "Cloud readiness for the platform team"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "Annual Audit" into "Survey Name *"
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
    When User search My Surveys for "Quarterly"
    Then My Surveys should list only:
      | Quarterly Review |
    When User search My Surveys for "platform team"
    Then My Surveys should list only:
      | Quarterly Review |

  @TC-SURV-N165
  Scenario: The My Surveys status filter returns only rows in the selected participation status

    And  User click the "Create Survey" card
    And  User enter "Open Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button

    And  User click the "Create Survey" card
    And  User enter "Done Survey" into "Survey Name *"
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
    And  User select from dropdown "Done Survey"
    And  User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar

    When User filter My Surveys by status "Completed"
    Then My Surveys should list only:
      | Done Survey |
    And  User performs browser action Refresh
    When User filter My Surveys by status "Open"
    Then My Surveys should list only:
      | Open Survey |

  @TC-SURV-N187
  Scenario: My Surveys pages through the assigned survey list

    When Adding multiple number of published surveys (i = 12)
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    When User set survey page size to 10
    Then My Surveys should show 10 rows
    When User go to My Surveys page 2
    Then My Surveys should show 2 rows

  @TC-SURV-N133
  Scenario: Survey Detail participant table sorts on Participant, Email and Status only

    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User open "TestSurvey" from the "Manage Surveys" table

    Then Overview participant column "Participant Name" should be sortable both directions
    And  Overview participant column "Email" should be sortable both directions
    And  Overview participant column "Status" should be sortable both directions
    And  Overview participant column "Completed On" should not offer sort control
    And  Overview participant column "Actions" should not offer sort control
