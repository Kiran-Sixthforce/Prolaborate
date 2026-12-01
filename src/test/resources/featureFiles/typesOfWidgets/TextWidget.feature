#Author: Saravanan
@TextWidget
Feature: Text Widget Scenarios

  Background:
    Given Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"


  @TC01 @TC02
  Scenario: Check if the user can type and copy paste the content and save the widget

    And  User click on "Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User can copy paste the content
    And  User click "Save" in model window
    And  User click "Save" button
    Then PB Alert message "Dashboard Created Successfully!" should be displayed
    Then Validate the entered content "TestingTesting" in the "Text" Format


  @TC04
  Scenario: TC04 Check if the user can enter the text in bold characters

    And  User click on "Text" widget plus icon
    And  User click "Bold" button
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "Testing" in the "Bold" Format


  @TC05
  Scenario: TC05 Check if the user can enter the text in Italic characters

    And  User click on "Text" widget plus icon
    And  User click "Italic" button
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "Testing" in the "Italic" Format

  @TC06
  Scenario: TC06 Check if the user can enter the underlined content

    And  User click on "Text" widget plus icon
    And  User click "Underline" button
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "Testing" in the "Underline" Format

  @TC07
  Scenario: TC07 Check if the user can enter the list of contents

    And  User click on "Text" widget plus icon
    And  User click "Numbered List" button
    And  User enter "Testing1" in Text widget
    And  User do keyboard action "ENTER"
    And  User enter "Testing2" in Text widget
    And  User do keyboard action "ENTER"
    And  User enter "Testing3" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "Testing1,Testing2,Testing3" in the "List" Format


  @TC08 @TC09
  Scenario: Check if the user can insert the link into the widget and inserted link can be opened in new tab

    And  User click on "Text" widget plus icon
    And  User click "Link" button
    And  User enter the "https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" link in the Link tab
    And  User click "Insert" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Widget1" widget in the dashboard view page
    Then Validate user should navigate to appropriate page "Prolaborate Repositories"


  @TC10
  Scenario: TC10 Check if the user can enter the text as superscript

    And  User click on "Text" widget plus icon
    And  User click "Superscript" button
    And  User enter "2" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "2" in the "Superscript" Format

  @TC11
  Scenario: TC11 Check if the user can enter the content as subscript

    And  User click on "Text" widget plus icon
    And  User click "Subscript" button
    And  User enter "2" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "2" in the "Subscript" Format

  @TC12
  Scenario: TC12 Check if the special characters entered into the widget is visible properly

    And  User click on "Text" widget plus icon
    And  User click "Special characters" button
    And  User click "$" button
    And  User click "Special characters" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "$" in the "Special Characters" Format

  @TC13
  Scenario: TC13 Check if the accented characters entered into this widget are visible properly.

    And  User click on "Text" widget plus icon
    And  User click "Special characters" button
    And  User click "Ĉ" button
    And  User click "Special characters" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "Ĉ" in the "Accented Characters" Format

  @TC14
  Scenario: TC14 Check if the HTML content entered into the text widget are just visible as text

    And  User click on "Text" widget plus icon
    And  User enter "<!DOCTYPE html><html><body><h1>Welcome to My Website</h1></body></html>" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the entered content "<!DOCTYPE html><html><body><h1>Welcome to My Website</h1></body></html>" in the "HTMLText" Format

  @TC16
  Scenario: TC16 Check if the editor appears in the fullscreen when click on the option

    And  User click on "Text" widget plus icon
    And  User click "Enter fullscreen mode" button
    Then Validate text editor in full screen
    Then "Leave fullscreen mode" button should be visible

