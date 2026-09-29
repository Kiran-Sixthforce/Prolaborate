@surveyManager
Feature: Survey Templates - system and custom templates

  Background:
    Given Login as "admin@prolaborate.com"
    When User open repository
    And  User click on burger menu
    And  User click on the "Surveys" option under Repository Configuration

  @TC-SURV-N055
  Scenario: Templates page shows System and Custom sections with the four system templates

    When User open "Templates" from the Survey sidebar
    Then System Templates section should be displayed
    And  Templates page should list system templates:
      | Lifecycle Assessment        |
      | Application Rationalization |
      | Cloud Readiness Assessment  |
      | Stakeholder Assessment      |
    And  Custom Templates section should be displayed
    And  Breadcrumbs should shown "Test Repository / Repository Configuration / Survey Templates"

  @TC-SURV-N056
  Scenario: Clicking a template card opens a preview modal listing every question

    When User open "Templates" from the Survey sidebar
    And  User open template "Lifecycle Assessment" preview
    Then Template preview should be displayed for "Lifecycle Assessment"
    And  Template preview should contain 6 questions
    And  "Cancel" button should be visible
    And  "Use This Template" button should be visible

  @TC-SURV-N057
  Scenario: Saving a custom template with a duplicate name is rejected

    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "Cloud Q3" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "Cloud Q3" Survey
    And  User select from dropdown "Save as Template"
    And  User enter "Cloud Q3 Reusable" into "Template Name *"
    And  User click "Save" button

    And  User click the "Create Survey" card
    And  User enter "Cloud Q4" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    When User click More on action column of "Cloud Q4" Survey
    And  User select from dropdown "Save as Template"
    And  User enter "Cloud Q3 Reusable" into "Template Name *"
    And  User click "Save" button
    Then PB Alert message "SurveyTemplateDuplicate" should be displayed
    When User open "Templates" from the Survey sidebar
    Then Custom Templates section should list "Cloud Q3 Reusable" exactly 1 time

  @TC-SURV-N058
  Scenario: Custom templates can be deleted but system templates cannot

    And  User open "Manage Surveys" from the Survey sidebar
    And  User click the "Create Survey" card
    And  User enter "Cloud Q3" into "Survey Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User add a Q1 "Short Answer" question "What is your full name?"
    And  User click "Next" button
    And  User add participant "Admin User"
    And  User click "Next" button
    And  User click "Publish Survey" button
    And  User click More on action column of "Cloud Q3" Survey
    And  User select from dropdown "Save as Template"
    And  User enter "Cloud Q3 Reusable" into "Template Name *"
    And  User click "Save" button
    When User open "Templates" from the Survey sidebar
    Then Template "Cloud Q3 Reusable" should be listed
    And  Delete option should be available for template "Cloud Q3 Reusable"
    And  Delete option should not be available for template "Lifecycle Assessment"
    When User delete template "Cloud Q3 Reusable"
    And  User click "Delete Anyway" in model window
    Then Template "Cloud Q3 Reusable" should not be listed
    And  Templates page should list system templates:
      | Lifecycle Assessment |
