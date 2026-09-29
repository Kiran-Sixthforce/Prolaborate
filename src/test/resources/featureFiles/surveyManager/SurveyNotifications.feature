@surveyManager
Feature: Survey invitation, completion and reminder notifications

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar

  @TC-SURV-N047
  Scenario: An AD group member resolved through a portal group is invited and sees the survey

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Active Directory Groups" button
    And  User click "Add Group" button
    And  Select the active directory domain
    And  Select AD group
    And  User click "Add Groups" button
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "Org Wide" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant group "AutotestGroup"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "aduser1@prolaborate.com"
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    When User open "My Surveys" from the Survey sidebar
    Then My Surveys should list the following surveys:
      | Survey Name | My Status |
      | Org Wide    | Open      |
    And  In-app notification "Org Wide" should be received

  @TC-SURV-N059
  Scenario: Publishing sends an in-app notification and an invitation email to every participant

    And  User clears the mail inbox
    And  User click the "Create Survey" card
    And  User enter "Invite All" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User enable the "Email Notifications" toggle
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    When User click "Publish Survey" button
    Then Participant "registereduser@mail.com" should receive an invitation email
    When Sign out the user
    And  Login as "registereduser@mail.com"
    Then In-app notification "Invite All" should be received

  @TC-SURV-N060
  Scenario: In-app notification is still sent when the survey email toggle is off

    And  User clears the mail inbox
    And  User click the "Create Survey" card
    And  User enter "Push Only" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User disable the "Email Notifications" toggle
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    When User click "Publish Survey" button
    Then No invitation email should be sent to "registereduser@mail.com"
    When Sign out the user
    And  Login as "registereduser@mail.com"
    Then In-app notification "Push Only" should be received

  @TC-SURV-N061
  Scenario: The invitation email carries the custom invite message

    And  User clears the mail inbox
    And  User click the "Create Survey" card
    And  User enter "Custom Msg" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User enable the "Email Notifications" toggle
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User enter invite message "Please respond by Friday"
    And  User add participant "Registered User"
    And  User click "Next" button
    When User click "Publish Survey" button
    Then Participant "registereduser@mail.com" should receive an invitation email
    And  Invitation email to "registereduser@mail.com" should contain "Custom Msg"
    And  Invitation email to "registereduser@mail.com" should contain "Please respond by Friday"

  @TC-SURV-N062
  Scenario: The author and co-author are notified when a participant completes the survey

    And  User click the "Create Survey" card
    And  User enter "Track Completion" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User open Co-Authors dropdown
    And  User select from dropdown "Admin User"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User open top menu "Surveys"
    And  User select from dropdown "Track Completion"
    When User answers the survey:
      | Question                | Answer          |
      | What is your full name? | Registered User |
    And  User click "Submit" button
    And  Sign out the user
    And  Login as "admin@prolaborate.com"
    Then In-app notification "Track Completion" should be received
    When Sign out the user
    And  Login as "adminuser@mail.com"
    Then In-app notification "Track Completion" should be received

  @TC-SURV-N065
  Scenario: Disabling the mail toggle during creation suppresses the participant invitation email

    And  User clears the mail inbox
    And  User click the "Create Survey" card
    And  User enter "No Mail Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User disable the "Email Notifications" toggle
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    When User click "Publish Survey" button
    Then No invitation email should be sent to "registereduser@mail.com"
    When Sign out the user
    And  Login as "registereduser@mail.com"
    Then In-app notification "No Mail Survey" should be received

  @TC-SURV-N066
  Scenario: Disabling a survey notification event suppresses that notification

    And  User click the "Create Survey" card
    And  User enter "Event Survey" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Registered User"
    And  User click "Next" button
    And  Sign out the user

    And  Login as "registereduser@mail.com"
    And  User open Notification Settings
    And  User open the "Surveys" notification category
    And  User disable the "Invited" toggle
    And  Sign out the user

    And  Login as "admin@prolaborate.com"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration
    And  User open "Manage Surveys" from the Survey sidebar
    And  User click Edit on action column of "Event Survey" Survey
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Next" button
    When User click "Publish Survey" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    Then In-app notification "Event Survey" should not be received
