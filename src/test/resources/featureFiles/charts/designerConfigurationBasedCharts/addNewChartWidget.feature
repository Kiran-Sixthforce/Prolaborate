#Author: kirankumar

@Charts
Feature: Add New Chart Widget feature TestCases

  Background:
    Given Login as "Admin"
    When  User open repository
    And   User click on burger menu
    And   User click on the "Dashboards" option under Repository Configuration
    And   User click "Create Dashboard" button
    And   User click "Create New" button
    And   User click "Add Widget" icon
    And   User click "Add New" button

  @TC01
  Scenario: Check if the user is navigated to the "Create Chart Widget" modal window when click on + button on chart widget

    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    Then Create chart widget window should be appeared "TC01 Check if the user is navigated to the Create Chart Widget modal window when click on + button on chart widget"

  @TC02
  Scenario: Check if the user can add the chart widget by selecting the chart widget and click on Add Widget button

    And  User click on "Charts" widget
    And  User click "Add Widget" button
    And  User close the choose report window
    Then Create chart widget window should be appeared "TC02 Check if the user can add the chart widget by selecting the chart widget and click on Add Widget button"

  @TC03
  Scenario: Check if the Add Widget button is disabled until we choose the widget

    Then Validate add widget button should be disable state until select the widget "TC03 Check if the Add Widget button is disabled until we choose the widget"

  @TC04
  Scenario: Check if the user not allowed to add more than one chart in a single widget

    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    Then Validate user should not able to select multiple charts in widget "TC04 Check if the user not allowed to add more than one chart in a single widget"

  @TC05
  Scenario: Check if the Designer configuration is selected by default in Create Chart Widget

    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    Then Designer configuration window should be shown "TC05 Check if the Designer configuration is selected by default in Create Chart Widget"

  @TC06
  Scenario: Check if the Skip to Query button is disabled until we click on any of the chart types

    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    Then Validate skip to query button should be appeared after select chart type "TC06 Check if the Skip to Query button is disabled until we click on any of the chart types"