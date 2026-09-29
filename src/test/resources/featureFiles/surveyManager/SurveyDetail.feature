@surveyManager
Feature: Survey Detail page - overview, responses and export

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository

  @TC-SURV-N038
  Scenario: Survey Detail page shows Overview and Responses tabs with breadcrumb

    And User click on burger menu
    And User click on the "Surveys" option under Repository Configuration
    And User open "Manage Surveys" from the Survey sidebar
    And User click the "Create Survey" card
    And User enter "TestSurvey" into "Survey Name *"
    And Select a To Date "today"
    And User click "Save Draft" button
    And User open "TestSurvey" from the "Manage Surveys" table
    Then Survey Detail should show "Overview" and "Responses" tabs
    And Breadcrumbs should shown "Test Repository / Repository Configuration / Manage Surveys / TestSurvey"

  @TC-SURV-N039
  Scenario: Overview tab shows the five info cards with a days-left sub-label

    And User click on burger menu
    And User click on the "Surveys" option under Repository Configuration
    And User open "Manage Surveys" from the Survey sidebar
    And User click the "Create Survey" card
    And User enter "TestSurvey" into "Survey Name *"
    And Select a To Date "Tomorrow"
    And User click "Save Draft" button
    And User open "TestSurvey" from the "Manage Surveys" table
    Then Overview should show info cards:
      | PARTICIPANTS |
      | RESPONDED    |
      | IN PROGRESS  |
      | OPEN         |
      | DUE DATE     |
    And Due Date card should show a days-left sub-label

  @TC-SURV-N040
  Scenario: Responses tab applies the recommendation logic per question type

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "today"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User add a Q3 "Multiple Choice" question "Which programming languages do you know?" with options:
      | Java       |
      | Python     |
      | C#         |
      | JavaScript |
    And  User add a Q4 "Dropdown" question "Select your department" with options:
      | QA          |
      | Development |
      | Finance     |
    And  User add a Q5 "Single Choice" question "Have you written test cases?" with options:
      | Yes |
      | No  |
    And  User add a Q6 "Rating" question "How satisfied are you with our application?"
    And  User add a Q7 "Date" question "What is your preferred joining date?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User add participant "Registered User"
    And  User add participant "test user"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Question                                     | Answer                                       |
      | What is your full name?                      | Registered User                              |
      | Please share your feedback about our product | Good for daily tasks and very user-friendly. |
      | Which programming languages do you know?     | Java,Python                                  |
      | Have you written test cases?                 | Yes                                          |
      | Select your department                       | QA                                           |
      | How satisfied are you with our application?  | 4                                            |
      | What is your preferred joining date?         | 30/Jul/2026                                  |
    And  User click "Submit" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Question                                     | Answer                                       |
      | What is your full name?                      | Admin User                                   |
      | Please share your feedback about our product | Good for daily tasks and very user-friendly. |
      | Which programming languages do you know?     | Java,Python                                  |
      | Have you written test cases?                 | Yes                                          |
      | Select your department                       | QA                                           |
      | How satisfied are you with our application?  | 4                                            |
      | What is your preferred joining date?         | 30/Jul/2026                                  |
    And  User click "Submit" button
    And  Sign out the user
    And  Login as "admin@prolaborate.com"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User select "Responses" tab
    Then Recommendation percentage should be calculated correctly for "What is your full name?"

  @TC-SURV-N041
  Scenario: A participant cannot view the Responses tab

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    Then Manager Survey page should display message "No Surveys Available!"

  @TC-SURV-N042
  Scenario: Response export downloads an XLSX with the confirmed columns

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User click "Export" button
    Then Downloaded survey file "TestSurvey.xlsx" should have sheet "Responses" with columns:
      | Participant  |
      | Question     |
      | Answer       |
      | Completed On |

  @TC-SURV-N043
  Scenario: Only author, co-author can export responses

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And User click on burger menu
    And User click on the "Surveys" option under Repository Configuration
    And User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "TestSurvey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User open Co-Authors dropdown
    And  User select from dropdown "Registered User"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User add a Q2 "Paragraph" question "Please share your feedback about our product"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User add participant "test user"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    Then  the Survey sidebar should list the following options:
      | My Surveys |
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User open "TestSurvey" from the "Manage Surveys" table
    Then "Export" button should be visible

  @TC-SURV-N044
  Scenario: Response export is downloadable within five seconds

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
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User clears the downloaded file "TestSurvey.xlsx"
    When User click "Export" button
    Then Downloaded survey file "TestSurvey.xlsx" should be available within 5 seconds

  @TC-SURV-N071
  Scenario: A participant cannot read another participant's individual responses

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
    And  Login as "adminuser@mail.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "My Surveys" from the Survey sidebar
    Then Responses tab should not be available

  @TC-SURV-N090 @EA_DB_Update
  Scenario: An element-sourced recommended value can be applied to the EA model

    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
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
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Source | Attribute | Answer |
      | Actork | demo      | 3      |
    And  User click "Submit" button
    And  Sign out the user
    And  Login as "admin@prolaborate.com"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User select "Responses" tab
    Then Recommendation percentage should be calculated correctly for source "Actork" attribute "demo"
    And User applies recommended value to model for source "Actork" attribute "demo"
    Then PB Alert message "Value applied to EA model successfully." should be displayed

  @TC-SURV-N091 @EA_DB_Update
  Scenario: Apply to Model is denied when the user lacks EA element write access

    And  User click on burger menu
    And  User click on the "Access Permissions" option under Repository Configuration
    And  Select artifact in repository browser "Enterprise Architecture Model"
    And  User removes "Super Admin" from artifact access permissions
    And  User click "Add" button
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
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
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "adminuser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "TestSurvey"
    And  User answers the survey:
      | Source | Attribute | Answer |
      | Actork | demo      | 3      |
    And  User click "Submit" button
    And  Sign out the user
    And  Login as "admin@prolaborate.com"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User open "TestSurvey" from the "Manage Surveys" table
    And  User select "Responses" tab
    And User applies recommended value to model for source "Actork" attribute "demo"
    Then PB Alert message "Your account lacks write permissions. Please contact Prolaborate administrator." should be displayed

