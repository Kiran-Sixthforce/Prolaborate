#Author: Saravanan
@Repository
Feature: Add Repository Scenarios

  Background:
    Given Login as "Admin"


  @TC01
  Scenario: TC01Check if the Add Repository option is visible to the Admin users

    Then "Add Repository" button should be visible

  @TC02
  Scenario: TC02Check if the Add Repository option is not shown to the non-admin user

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    Then "Add Repository" button should not be visible

  @TC03
  Scenario: TC03Check if the Learn More link navigates to the Add Repository Document

    When User click "Add Repository" button
    And  User click "Learn More" link
    Then Validate user should navigate to appropriate page "Prolaborate Repositories"

  @TC04
  Scenario: TC04Check if the proper error message is shown when try to add repository without Name

    When User click "Add Repository" button
    And  User enter "demo-Repository" into "Alias Name *"
    And  User enter "test" into "Model Name *"
    And  User enter "localhost" into "Server *"
    And  User enter "1804" into "Port *"
    And  User click "Save" button
    Then Proper Error Message "Repository Name should not be blank" Appears for "Repository Name"