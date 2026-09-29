@MultiDashboardFilter
Feature: Multi Dashboard Filters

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

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Rich Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Hyperlinks" widget plus icon
    And  User select "Enterprise Architecture Model" from repository browser
    And  User click "Select" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Diagrams" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts1"
    And  User select "Package1" from repository browser
    And  User click "Select" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N008
  Scenario: Filters button disabled for every non-filterable widget type in the expanded list

    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-MPDF-N005
  Scenario: Verify that the property dropdown lists every supported data type and offers only the conditions valid for each type

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Charts2 > Application Domain > Application Repository |
      | Source Name                          | ApplicationComponents                                                                 |
      | Specify Type                         |                                                                                       |
      | Specify Stereotype                   | ArchiMate3::ArchiMate_ApplicationComponent                                            |
      | Fully Qualified Name                 | true                                                                                  |
      | Filter by Property Type              |                                                                                       |
      | Property Search                      |                                                                                       |
      | Condition                            |                                                                                       |
      | Filter Value(s)                      |                                                                                       |
      | Y-Axis Property Type                 | Basic Properties                                                                      |
      | Y-Axis Property Name                 | Name                                                                                  |
      | Group values in Y-axis Property Type |                                                                                       |
      | Group values in Y-axis Property Name |                                                                                       |
      | Group values By                      |                                                                                       |
      | X-Axis By                            |                                                                                       |
      | X-Axis Property Type                 |                                                                                       |
      | X-Axis Property Name                 |                                                                                       |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    And  User select from dropdown "demo"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Includes,Excludes"
    And  User open PROPERTY dropdown
    And  User select from dropdown "boolean"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Includes,Excludes"
    And  User open PROPERTY dropdown
    And  User select from dropdown "Date"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Before,After,Between,Is Empty"
    And  User open PROPERTY dropdown
    And  User select from dropdown "Integer"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Greater Than,Less Than,Range,Is Empty"

  @TC022
  Scenario: Basic property "Name" supports only Includes/Excludes with free-text

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    And  User select from dropdown "Name"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Contains,Equals,Not Equals,Is Empty"
    And  User select from dropdown "Contains"
    Then Filter Value field should be as a text input field

  @TC023
  Scenario: "Is Empty" condition hides the value field and shows helper text

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    And  User select from dropdown "Name"
    And  User open CONDITION dropdown
    And  User select from dropdown "Is Empty"
    Then Message should be shown in Filters panel

  @TC027 @TC028 @TC-MPDF-N050
  Scenario: Maximum 15 filters with stereotype counting as 1

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    Then Add Filter button should be enabled
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    Then Add Filter button should be disabled
    And  User open Value dropdown
    And  User select from dropdown "3"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "True"
    And  User open Value dropdown
    And  User click "Add Filter (3/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "13/Jul/2025"
    And  User click "Add Filter (4/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "1"
    And  User open Value dropdown
    And  User click "Add Filter (5/15)" button
    And  Select a Property Name in add filter model window "أهلًاسهلًا"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Add Filter (6/15)" button
    And  Select a Property Name in add filter model window "Добропожаловать"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "4"
    And  User open Value dropdown
    And  User click "Add Filter (7/15)" button
    And  Select a Property Name in add filter model window "Started Date"
    And  Select a Condition "After"
    And  Select a From Date "11/Aug/2022"
    And  User click "Add Filter (8/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Is Empty"
    And  User click "Add Filter (9/15)" button
    And  Select a Property Name in add filter model window "End Date"
    And  Select a Condition "Is Empty"
    And  User click "Add Filter (10/15)" button
    And  Select a Property Name in add filter model window "Iteration"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Milestone 1"
    And  User open Value dropdown
    And  User click "Add Filter (11/15)" button
    And  Select a Property Name in add filter model window "Prol Priority"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "High"
    And  User open Value dropdown
    And  User click "Add Filter (12/15)" button
    And  Select a Property Name in add filter model window "Prol Status"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Unplanned"
    And  User open Value dropdown
    And  User click "Add Filter (13/15)" button
    And  Select a Property Name in add filter model window "Release Versions"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "V4.4.1"
    And  User open Value dropdown
    And  User click "Add Filter (14/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Module1"
    Then Add Filter button should be disabled

  @TC029
  Scenario: Accordion — only one row expanded at a time

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "3"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "True"
    And  User open Value dropdown
    And  User click "Add Filter (3/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "13/Jul/2025"
    Then Only one filter row should remain expanded

  @TC030 @TC032
  Scenario: Collapsed row summary shows Property, Condition and Value

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "1"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    Then Collapsed filter row summary displays Property, Condition, and Value
    Then Collapsed filter row 1 should display summary "demoIncludes1"
    And  User expand filter row 1
    Then Collapsed filter row 1 should display summary "...No value set"

  @TC031 @TC-MPDF-N037
  Scenario: Long collapsed-row value truncates with ellipsis and shows tooltip on hover

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | LifeCycleRoadMap              |
      | Specify Type                         |                               |
      | Specify Stereotype                   | BusinessRole                  |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessRole"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "BusinessRole with two tagged values"
    And  User click "Add Filter (2/15)" button
    Then The long collapsed-row value is truncated with ellipsis and displays tooltip on hover
    And  User Remove filter 2
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: BusinessRole"
    Then Applied filter chip 1 should display "Name Equals BusinessRole with two tagged values"

  @TC033
  Scenario: X button removes a row immediately without confirmation

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "1"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  User Remove filter 1
    Then Filter row should be removed immediately
    Then Add Filter button should be contains "Add Filter (2/15)"

  @TC034
  Scenario: Apply is enabled only when stereotype is selected AND every row is valid

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    Then Add Filter button should be enabled
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    Then Add Filter button should be disabled
    And  User open Value dropdown
    And  User select from dropdown "3"
    Then Add Filter button should be enabled
    And  User unselect from dropdown "3"
    Then Add Filter button should be disabled
    Then Apply button should disabled in Filter panel

  @TC036
  Scenario: Date Between condition renders two date pickers and serializes as two values

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart

      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    Then Multiple Date picker field should be shown
    And  Select a From Date "17/Jul/2025"
    And  Select a To Date "19/Jul/2025"
    And  User click "Apply" button
    Then Applied filter chip 1 should display "Date Between 17/07/2025 to 19/07/2025"

  @TC037
  Scenario: Integer Range condition renders Min and Max inputs and serializes as rangeMin/rangeMax

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart

      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Range"
    Then Value MinMax input field should numeric type
    And  Enter Min value 5 in filter block
    And  Enter Max value 50 in filter block
    And  User click "Apply" button
    Then Applied filter chip 1 should display "Integer Range 5 - 50"

  @TC061 @TC066
  Scenario: Clear All shows confirmation modal with Valid Message

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "1"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    Then Confirmation modal should be displayed for Clear All
    And  User click "Confirm" in model window
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Apply" button
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    Then Confirmation modal should be displayed for Clear All

  @TC083
  Scenario: Guest "+X more" expands chips inline (does NOT open a panel)

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"

    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown

    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Prol Priority"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Medium"
    And  User open Value dropdown

    And  User click "Add Filter (3/15)" button
    And  Select a Property Name in add filter model window "Prol Status"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Unplanned"
    And  User open Value dropdown

    And  User click "Add Filter (4/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "17/Jul/2025"

    And  User click "Add Filter (5/15)" button
    And  Select a Property Name in add filter model window "Author"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "HP"

    And  User click "Add Filter (6/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Contains"
    And  Enter the Filter Value in add filter model window "ProlTask"

    And  User click "Add Filter (7/15)" button
    And  Select a Property Name in add filter model window "Assigned To"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Ari"
    And  User open Value dropdown

    And  User click "Add Filter (8/15)" button
    And  Select a Property Name in add filter model window "Activity Type"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Front End Dev"
    And  User open Value dropdown

    And  User click "Add Filter (9/15)" button
    And  Select a Property Name in add filter model window "Component"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Access Control Profile"
    And  User open Value dropdown

    And  User click "Add Filter (10/15)" button
    And  Select a Property Name in add filter model window "Iteration"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Milestone 10"
    And  User open Value dropdown

    And  User click "Apply" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Check if the +X more chip expands filter chips inline
    Then Check if the filter chips are collapsed when clicking Show less

  @TC-MPDF-N039
  Scenario: Range where Min greater than Max is rejected or disables Apply

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Range"
    And  Enter Min value 50 in filter block
    And  Enter Max value 5 in filter block
    Then Apply button should disabled in Filter panel

  @TC-MPDF-N057
  Scenario: Filters button is disabled on dashboards containing only non-filterable widgets

    And  User click on "Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Rich Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC126 @TC127
  Scenario: Applying filters updates every supported chart type

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget3"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User config single level "Stacked Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget4"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Column" chart type
    And  User config single level "Stacked Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget5"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget6"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Donut" chart type
    And  User config single level "Donut" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Apply" button
    Then "Bar" Chart in "Widget1" widget should render based on following "ProlTask1,ProlTask2"
    Then "Column" Chart in "Widget2" widget should render based on following "ProlTask1,ProlTask2"
    Then "Stacked Bar" Chart in "Widget3" widget should render based on following "ProlTask1,ProlTask2"
    Then "Stacked Column" Chart in "Widget4" widget should render based on following "ProlTask1,ProlTask2"
    Then "Pie" Chart in "Widget5" widget should render based on following "ProlTask1,ProlTask2"
    Then "Donut" Chart in "Widget6" widget should render based on following "ProlTask1,ProlTask2"
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Apply" button
    Then "Bar" Chart in "Widget1" widget should render based on following "Module1"
    Then Chart "Widget2" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget3" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget4" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget5" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget6" should display no data message "No matching records. Try adjusting your filters."

  @TC-MPDF-N001 @TC-MPDF-N002 @TC-MPDF-N008
  Scenario: Verify that a dashboard owner can apply a Status filter on a multi-widget dashboard and see every widget refresh to show only the filtered data

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget3"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User config single level "Stacked Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget4"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Column" chart type
    And  User config single level "Stacked Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget5"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget6"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Donut" chart type
    And  User config single level "Donut" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Filters badge count should be 2
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then "Bar" Chart in "Widget1" widget should render based on following "ProlTask1"
    Then "Column" Chart in "Widget2" widget should render based on following "ProlTask1"
    Then "Stacked Bar" Chart in "Widget3" widget should render based on following "ProlTask1"
    Then "Stacked Column" Chart in "Widget4" widget should render based on following "ProlTask1"
    Then "Pie" Chart in "Widget5" widget should render based on following "ProlTask1"
    Then "Donut" Chart in "Widget6" widget should render based on following "ProlTask1"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then "Bar" Chart in "Widget1" widget should render based on following "Module1,ProlTask1,ProlTask2"
    Then "Column" Chart in "Widget2" widget should render based on following "ProlTask1,ProlTask2"
    Then "Stacked Bar" Chart in "Widget3" widget should render based on following "ProlTask1,ProlTask2"
    Then "Stacked Column" Chart in "Widget4" widget should render based on following "ProlTask1,ProlTask2"
    Then "Pie" Chart in "Widget5" widget should render based on following "ProlTask1,ProlTask2"
    Then "Donut" Chart in "Widget6" widget should render based on following "ProlTask1,ProlTask2"

  @TC-MPDF-N006
  Scenario: Verify that the dynamic Choose a Layer dropdown excludes Integer/numeric tagged values and lists only categorical properties

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should display following tagged values:
      | Tagged Values    |
      | Iteration        |
      | Prol Priority    |
      | Prol Status      |
      | Release Versions |
      | boolean          |
      | demo             |
      | äöüandß          |
      | Добропожаловать  |
      | أهلًاسهلًا       |

  @TC-MPDF-N009
  Scenario: Verify that each widget shows a clean No matching records empty state when a filter matches zero records

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget3"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User config single level "Stacked Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget4"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Column" chart type
    And  User config single level "Stacked Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget5"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget6"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Donut" chart type
    And  User config single level "Donut" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask3"
    And  User click "Apply" button
    Then Chart "Widget1" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget2" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget3" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget4" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget5" should display no data message "No matching records. Try adjusting your filters."
    Then Chart "Widget6" should display no data message "No matching records. Try adjusting your filters."

  @TC-MPDF-N010  @TC-MPDF-N011
  Scenario: Verify that using the Is Empty condition on a text property renders the matching records without freezing the page

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget3"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User config single level "Stacked Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget4"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Column" chart type
    And  User config single level "Stacked Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget5"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget6"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Donut" chart type
    And  User config single level "Donut" chart
      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | ProlTask                      |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "String"
    And  Select a Condition "Is Empty"
    And  User click "Apply" button
    Then "Bar" Chart in "Widget1" widget should render based on following "ProlTask2"
    Then "Column" Chart in "Widget2" widget should render based on following "ProlTask2"
    Then "Stacked Bar" Chart in "Widget3" widget should render based on following "ProlTask2"
    Then "Stacked Column" Chart in "Widget4" widget should render based on following "ProlTask2"
    Then "Pie" Chart in "Widget5" widget should render based on following "ProlTask2"
    Then "Donut" Chart in "Widget6" widget should render based on following "ProlTask2"
    And  User do keyboard action "F5"
    Then "Bar" Chart in "Widget1" widget should render based on following "ProlTask2"
    Then "Column" Chart in "Widget2" widget should render based on following "ProlTask2"
    Then "Stacked Bar" Chart in "Widget3" widget should render based on following "ProlTask2"
    Then "Stacked Column" Chart in "Widget4" widget should render based on following "ProlTask2"
    Then "Pie" Chart in "Widget5" widget should render based on following "ProlTask2"
    Then "Donut" Chart in "Widget6" widget should render based on following "ProlTask2"
    And  User click the applied filter chip edit icon

  @TC-MPDF-N049
  Scenario: Check if a property already used in one filter row is disabled in other rows and re-enables when the first row is removed

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Add Filter (2/15)" button
    And  User open PROPERTY dropdown
    Then In dropdown list "Name" option should disabled
    And  User Remove filter 1
    And  User open PROPERTY dropdown
    Then In dropdown list "Name" option should enable

  @TC-MPDF-N056
  Scenario: Verify that picking an option in Choose a Layer rebinds the View-by axis on all eligible charts at once while non-eligible types ignore it

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | LifeCycleRoadMap              |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ApplicationCollaboration      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap              |
      | Specify Type            |                               |
      | Specify Stereotype      | ApplicationCollaboration      |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "Author"
    Then "Bar" Chart in "Widget1" widget should render based on following "Test1,Test2,Test3"
    Then "Lifecycle Road Map" Chart in "Widget2" widget should render based on following "testing1,testing2,testing3"

  @TC-MPDF-N048
  Scenario: Verify that when filter rows exist and the user changes the stereotype a confirmation appears and choosing Cancel restores the previous stereotype and keeps the rows

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open VALUE dropdown
    And  User select from dropdown "2"
    And  User open VALUE dropdown
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    Then Confirmation modal should be displayed for changing stereotype
    And  User click "Cancel" in model window
    Then Selected property should be displayed in dropdown field "demo"
    Then Selected condition should be displayed in dropdown field "Includes"
    Then selected filter values "2" should be displayed as tags

  @TC-MPDF-DV044 @TC-MPDF-DV045 @TC-MPDF-DV046
  Scenario: Verify that filters applied on the parent dashboard flow into the embedded inner dashboard's filterable widgets

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open VALUE dropdown
    And  User select from dropdown "2"
    And  User open VALUE dropdown
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "DashboardOfDashboard" into "Name *"

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Dashboards" widget plus icon
    And  User selects "testDashboard" from the Dashboard selection popup
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click inner Dashboard of dashboard
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Chart should render based on following "ProlTask1,ProlTask2"

#The Features added by saravanan as follows

  @TC129 @TC130
  Scenario:When you Click the Filters Button , ensure that the Model window is closed and After adding filter values and close the modal window, verify that the added values are removed

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
		#Then Filter panel should be visible
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "3"
    And  User open Value dropdown
    And  User click "Filters" button
    Then Filter panel should be Closed
    And  User click "Filters" button
    Then Empty state should be shown when no stereotype is selected

  @TC184
  Scenario:In the opened 'Filter Model' window, verify that the values for 15 Filter blocks are displayed correctly

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    Then Add Filter button should be enabled
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    Then Add Filter button should be disabled
    And  User open Value dropdown
    And  User select from dropdown "3"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "True"
    And  User open Value dropdown
    And  User click "Add Filter (3/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "13/Jul/2025"
    And  User click "Add Filter (4/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "1"
    And  User open Value dropdown
    And  User click "Add Filter (5/15)" button
    And  Select a Property Name in add filter model window "أهلًاسهلًا"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Add Filter (6/15)" button
    And  Select a Property Name in add filter model window "Добропожаловать"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "4"
    And  User open Value dropdown
    And  User click "Add Filter (7/15)" button
    And  Select a Property Name in add filter model window "Started Date"
    And  Select a Condition "After"
    And  Select a From Date "11/Aug/2022"
    And  User click "Add Filter (8/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Is Empty"
    And  User click "Add Filter (9/15)" button
    And  Select a Property Name in add filter model window "End Date"
    And  Select a Condition "Is Empty"
    And  User click "Add Filter (10/15)" button
    And  Select a Property Name in add filter model window "Iteration"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Milestone 1"
    And  User open Value dropdown
    And  User click "Add Filter (11/15)" button
    And  Select a Property Name in add filter model window "Prol Priority"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "High"
    And  User open Value dropdown
    And  User click "Add Filter (12/15)" button
    And  Select a Property Name in add filter model window "Prol Status"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "Unplanned"
    And  User open Value dropdown
    And  User click "Add Filter (13/15)" button
    And  Select a Property Name in add filter model window "Release Versions"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "V4.4.1"
    And  User open Value dropdown
    And  User click "Add Filter (14/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Module1"
    #And  Store all configured filters for validation
    And  User click "Apply" button
    And  User click "Filters" button
    #Then All configured filters should be displayed correctly
    And  User expand filter row 1
    Then Selected filter should show property "äöüandß", condition "Includes" and value "3"
    And User expand filter row 2
    Then Selected filter should show property "boolean", condition "Includes" and value "True"
    And User expand filter row 3
    Then Selected filter should show property "Date", condition "After" and value "13/07/2025"
    And User expand filter row 4
    Then Selected filter should show property "demo", condition "Includes" and value "1"
    And User expand filter row 5
    Then Selected filter should show property "أهلًاسهلًا", condition "Includes" and value "2"
    And User expand filter row 6
    Then Selected filter should show property "Добропожаловать", condition "Includes" and value "4"
    And User expand filter row 7
    Then Selected filter should show property "Started Date", condition "After" and value "11/08/2022"
    And User expand filter row 8
    Then Selected filter should show property "Integer", condition "Is Empty" and value ""
    And User expand filter row 9
    Then Selected filter should show property "End Date", condition "Is Empty" and value ""
    And User expand filter row 10
    Then Selected filter should show property "Iteration", condition "Includes" and value "Milestone 1"
    And User expand filter row 11
    Then Selected filter should show property "Prol Priority", condition "Includes" and value "High"
    And User expand filter row 12
    Then Selected filter should show property "Prol Status", condition "Includes" and value "Unplanned"
    And User expand filter row 13
    Then Selected filter should show property "Release Versions", condition "Includes" and value "V4.4.1"
    And User expand filter row 14
    Then Selected filter should show property "Name", condition "Equals" and value "Module1"

  @TC433
  Scenario: Check that the chart is rendered properly  when change the  Property

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart

      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Name                          |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    Then Multiple Date picker field should be shown
    And  Select a From Date "17/Jul/2025"
    And  Select a To Date "19/Jul/2025"
    And  User click "Apply" button
    Then Chart should render based on following "ProlTask2"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    Then Chart should render based on following "ProlTask1"

