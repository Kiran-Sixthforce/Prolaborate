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

  @TC001 @TC002 @TC003 @TC004 @TC005 @TC-MPDF-N059
  Scenario: Dashboard Filter button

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
    Then "Filters" button should be visible
    Then Filter button tooltip should be "Filters"
    Then Filter panel should be Closed
    And  User click "Filters" button
    Then Filter panel should be visible
    Then Filter panel should have all the appropriate fields
    Then Empty state should be shown when no stereotype is selected
    And  User click on filter panel close button
    Then Filter panel should be Closed

  @TC006
  Scenario: Applied filters keep the button in active state after panel is closed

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
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "CRM"
    And  User click "Apply" button
    And  User click "Filters" button
    Then Filter panel should be visible

  @TC009 @TC-MPDF-N023
  Scenario: Filters button is enabled when at least one filterable widget exists among non-filterable ones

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
    And  User click "Edit" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Text" widget plus icon
    And  User enter "Testing" in Text widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then "Filters" button should be visible
    And  User click "Filters" button
    Then Filter panel should be visible
    And  User click "Edit" button
    And  Delete widget "Widget1"
    And  User click "Delete" in model window
    And  User click "Save" button
    Then Filter button should be Disable
    Then Filter button tooltip should be "No filterable widgets on this dashboard"

  @TC-014 @TC-MPDF-N051
  Scenario: Single shared stereotype is auto-selected

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Prolaborate::ProlTask         |
      | Fully Qualified Name                 | true                          |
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
    Then Stereotype "ProlTask" should be selected by default in the Filter Panel
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"

  @TC015 @TC016 @TC017 @TC020 @TC-MPDF-N018
  Scenario: Changing the stereotype with existing filter rows opens confirmation modal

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
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    Then Filter block should have all the appropriate fields
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    Then Confirmation modal should be displayed for changing stereotype
    And  User click "Continue" in model window
    And  User click "Apply" button
    Then Chart should render based on following "Module1"

  @TC018
  Scenario: A saved stereotype no longer present in any widget is omitted from the dropdown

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
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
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
    And  User click "Apply" button
    And  User click "Edit" button
    And  Delete widget "Widget2"
    And  User click "Delete" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ProlTask"

  @TC039
  Scenario: Integer Range accepts Min equal to Max as single-point match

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
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Range"
    And  Enter Min value 11 in filter block
    And  Enter Max value 11 in filter block
    And  User click "Apply" button
    Then Chart should render based on following "Module1"

  @TC041 @TC-MPDF-N055
  Scenario: Property dropdown groups separate Tagged Values from Basic Properties

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model              |
      | Source Name                          | DateFilter                                 |
      | Specify Type                         |                                            |
      | Specify Stereotype                   | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name                 | true                                       |
      | Filter by Property Type              | Basic Properties                           |
      | Property Search                      | Name                                       |
      | Condition                            |                                            |
      | Filter Value(s)                      | PPM                                        |
      | Y-Axis Property Type                 | Basic Properties                           |
      | Y-Axis Property Name                 | Name                                       |
      | Group values in Y-axis Property Type |                                            |
      | Group values in Y-axis Property Name |                                            |
      | Group values By                      |                                            |
      | X-Axis By                            |                                            |
      | X-Axis Property Type                 |                                            |
      | X-Axis Property Name                 |                                            |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    Then Basic properties should contain following values "Name,Author"
    Then Tagged values should list based on "ArchiMate_ApplicationComponent" stereotype

  @TC042
  Scenario: Property dropdown refreshes when stereotype changes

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
    And  User open PROPERTY dropdown
    Then Tagged values should list based on "Module" stereotype
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Continue" in model window
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    Then Tagged values should list based on "ProlTask" stereotype

  @TC043 @TC044 @TC046
  Scenario: Apply closes the panel, shows spinners, refreshes widgets and shows success toast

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
    And  Select the Filter Value in add filter model window "1"
    And  User click "Apply" button
    Then PB Alert message "Filters applied successfully" should be displayed
    Then Filter panel should be Closed
    Then Chart should render based on following "Module1"
    Then Filters badge count should be 2
    And  User click the applied filter chip edit icon
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Module1"
    Then Filters badge count should be 2
    And  User click "Apply" button
    Then Filters badge count should be 3

  @TC047
  Scenario: Dashboard filters AND-merge with pre-existing widget-level propertyfilters

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              | Tagged Values                 |
      | Property Search                      | demo                          |
      | Condition                            |                               |
      | Filter Value(s)                      | 2                             |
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
    And  User click "Apply" button
    Then Chart should render based on following "ProlTask1"

  @TC048
  Scenario: Dynamic "Choose a Layer" dropdown appears when V2 stereotype applied and eligible widgets exist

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
    And  User click "Apply" button
    Then Dashboard should contain common dropdown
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

  @TC053 @TC059 @TC062 @TC-MPDF-N046
  Scenario: Chips bar contains icon, stereotype chip and filter chips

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
    And  User click "Confirm" in model window
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"
    And  User click "Filters" button
    Then Applied filter chips should be empty

  @TC063
  Scenario: Cancel on Clear All modal leaves state unchanged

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
    And  User click "Cancel" in model window
    Then Chart should render based on following "Module1"
    Then Selected property should be displayed in dropdown field "demo"
    Then Selected condition should be displayed in dropdown field "Includes"
    Then selected filter values "1" should be displayed as tags

  @TC064
  Scenario: Clear All is available in the widget detail view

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
    And  User click "View" on the "Widget1" widget toolbar
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"
    And  User click "Filters" button
    Then Applied filter chips should be empty

  @TC065 @TC-MPDF-N052
  Scenario: Cancel closes the panel and silently discards unapplied edits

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
    Then Chart should render based on following "Module1"
    And  User click the applied filter chip edit icon
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Continue" in model window
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Cancel" button
    Then Chart should render based on following "Module1"

  @TC068
  Scenario: Saved filters auto-apply on dashboard revisit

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
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    Then Filters badge count should be 2
    Then Chart should render based on following "Module1"

  @TC069
  Scenario: Filters are strictly per-user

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
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    Then Chart should render based on following "Module1"
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Chart should render based on following "ProlTask1,ProlTask2"

  @TC070
  Scenario: Non-admin user with dashboard access can save filters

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
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User performs browser action Refresh
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Chart should render based on following "ProlTask1,ProlTask2"

  @TC073
  Scenario: Clear All is implemented as Save with null Filters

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
    And  User click "Confirm" in model window
    Then Filter panel should be visible

  @TC077 @TC-MPDF-DV007
  Scenario: Navigating to widget detail view inherits the applied filters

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
    And  User click "View" on the "Widget1" widget toolbar
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    And  User click "testDashboard" in breadcrumbs
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"

  @TC078
  Scenario: Inherited info banner is dismissible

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
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click the applied filter chip edit icon
    And  User click remove icon of filter block 1
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"

  @TC080 @TC081
  Scenario: Report detail view receives filters just like widget detail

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
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User clicks "ProlTask1" in "bar" chart
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Applied filter chip 2 should display "Name Equals ProlTask1"
    Then Detailed report should display data for "ProlTask1"
    And  User click the applied filter chip edit icon
    And  User click remove icon of filter block 1
    And  User click "Apply" button
    And  User click application back button
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Applied filter chip 2 should display "Name Equals ProlTask1"

  @TC082
  Scenario: Guest opens a shared URL and sees a read-only chips bar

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
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Dashboard filter should be read only mode

  @TC091 @TC092 @TC093
  Scenario: Mixed-stereotype dashboard — only matching widgets filter; others show empty state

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
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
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
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Apply" button
    Then "Bar" Chart in "Widget1" widget should render based on following "Module1"
    Then Chart "Widget2" should display no data message "No matching records. Try adjusting your filters."
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then "Bar" Chart in "Widget1" widget should render based on following "Module1"
    Then "Bar" Chart in "Widget2" widget should render based on following "ProlTask1,ProlTask2"
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Apply" button
    Then Chart "Widget1" should display no data message "No matching records. Try adjusting your filters."
    Then "Bar" Chart in "Widget2" widget should render based on following "ProlTask1,ProlTask2"

  @TC134
  Scenario: Generating a share URL includes the current filter state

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
    And  User click "Apply" button
    And  User click "share" on the "Widget1" widget toolbar
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Chart should render based on following "ProlTask1"

  @TC137
  Scenario: Editing a widget's configuration does drop the dashboard filter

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
    And  User click "Apply" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Applied filter chips should be empty

  @TC159
  Scenario: Drill-down tables render only rows that match the dashboard filter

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
    And  User click "Apply" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "ProlTask1" in "Bar" chart
    Then Detailed report should display data for "ProlTask1"
#		And  User click "ProlTask1" in data table
#		And  User click "Open Form Designer" button
#		And  User remove "demo" from Form designer
#		And  User click "Save" button
#		And  User open top menu "Dashboards"
#		And  User open "testDashboard" from the "Dashboards" table

  @TC-MPDF-N013 @TC-MPDF-N014
  Scenario: Verify that filters inherited into a chart Detailed View survive a browser refresh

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
    And  Select a Property Name in add filter model window "String"
    And  Select a Condition "Is Empty"
    And  User click "Apply" button
    And  User redirects to detailed reports page by click element "ProlTask2" in "bar" chart
    And  User performs browser action Refresh
    Then Chart should render based on following "ProlTask2"
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "String Is Empty"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    And  User performs browser action Refresh
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"
    And  User click "testDashboard" in breadcrumbs
    Then Chart should render based on following "ProlTask2"
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "String Is Empty"

  @TC-MPDF-N015
  Scenario: Verify that when only a stereotype (no filter rows) is applied on Overview, Detailed View displays the stereotype chip only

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
    And  User click "Apply" button
    And  User redirects to detailed reports page by click element "ProlTask2" in "bar" chart
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Stereotype chip only should shown

  @TC-MPDF-N016
  Scenario: Verify that the chips bar re-renders correctly after a repository toggle while 6+ filters are applied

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
    And  User stores the current filter chip counts
    When User expands the Repository side panel
    Then The number of visible filter chips should decrease

  @TC-MPDF-N019 @TC-MPDF-N020
  Scenario: Verify that when a Class and a Component share the same element name filtering by one stereotype shows only that stereotype's element

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Testing |
      | Source Name                          | Activity,Application component          |
      | Specify Type                         |                                         |
      | Specify Stereotype                   |                                         |
      | Fully Qualified Name                 |                                         |
      | Filter by Property Type              |                                         |
      | Property Search                      |                                         |
      | Condition                            |                                         |
      | Filter Value(s)                      |                                         |
      | Y-Axis Property Type                 | Basic Properties                        |
      | Y-Axis Property Name                 | Author                                  |
      | Group values in Y-axis Property Type |                                         |
      | Group values in Y-axis Property Name |                                         |
      | Group values By                      |                                         |
      | X-Axis By                            |                                         |
      | X-Axis Property Type                 |                                         |
      | X-Axis Property Name                 |                                         |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Apply" button
    Then bar chart should display following values:
      | YAxis          | XAxis |
      | Component_Test | 3     |

  @TC-MPDF-N022
  Scenario: Verify that adding a new widget on the same stereotype does wipe the dashboard's saved filters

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
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing1"
    And  User click "Edit" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap_1            |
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
    Then Applied filter chips should be empty

  @TC-MPDF-N029
  Scenario: Verify that changing the layer keeps active filters, Clear All does not reset the layer, and resetting the layer does not clear filters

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
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "Author"
    Then Chart should render based on following "HP"
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "Reset to default"
    Then Chart should render based on following "ProlTask1"
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "Author"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then Chart should render based on following "ProlTask1,ProlTask2"

  @TC-MPDF-N054
  Scenario: Verify that the Excludes (Enum/Boolean) and Not Equals (String) conditions return records that do NOT match the value, including for query-based/MDG charts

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
    And  Select a Property Name in add filter model window "Iteration"
    And  Select a Condition "Excludes"
    And  User open VALUE dropdown
    And  User select from dropdown "Milestone 1"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Not Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Chart should render based on following "ProlTask2"

  @TC049
  Scenario: "Choose a Layer" dropdown is hidden when dashboard has only query-based or report widgets

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series, stereotype as stereotype , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC139
  Scenario: Replacing a widget's stereotype forces a mismatch empty-state when filter stereotype no longer matches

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
    Then Dropdown should shown "Module,ProlTask"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User unselect from dropdown "ProlTask"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "Module"

  @TC-MPDF-N030
  Scenario: Verify that when a user opens a public share URL and logs in the applied filters and filtered data are visible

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
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Repository Settings" option under Repository Configuration
    And  User enable the "OCA" toggle
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "Share" button
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Chart should render based on following "ProlTask1"

  @TC-MPDF-N031
  Scenario: Verify that a private share link with OCA enabled shows the recipient the filtered view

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
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Repository Settings" option under Repository Configuration
    And  User enable the "OCA" toggle
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "Share" button
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Chart should render based on following "ProlTask1"

  @TC-MPDF-DV008
  Scenario: Verify that a Query-based Bar Detailed View inherits filters, renders cleanly, and data reconciles to the underlying query

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series, stereotype as stereotype , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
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
    And  User click "View" on the "Widget1" widget toolbar
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    And  User click "testDashboard" in breadcrumbs
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"

  @TC-MPDF-DV009
  Scenario: Verify that a profile-based Bar Detailed View inherits filters, renders cleanly, honours profile constraints, and data matches

    And  User click on "Charts" widget plus icon
    And  User selects "Query1" from the Report selection popup
    And  User click "Use Report" button
    And  User choose "Bar" chart type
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
    And  User click "View" on the "Widget1" widget toolbar
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    And  User click "testDashboard" in breadcrumbs
    Then Applied filter chips should show stereotype "Stereotype: Module"
    Then Applied filter chip 1 should display "demo Includes 1"



		#The Features added by saravanan as follows

@TC434 @TC435
  Scenario: Validating chart filter with invalid date format - Bar

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart

      | RootPackage                          | Enterprise Architecture Model              |
      | Source Name                          | DateFilter                                 |
      | Specify Type                         |                                            |
      | Specify Stereotype                   | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name                 | true                                       |
      | Filter by Property Type              |                                            |
      | Property Search                      |                                            |
      | Condition                            |                                            |
      | Filter Value(s)                      |                                            |
      | Y-Axis Property Type                 | Basic Properties                           |
      | Y-Axis Property Name                 | Name                                       |
      | Group values in Y-axis Property Type |                                            |
      | Group values in Y-axis Property Name |                                            |
      | Group values By                      |                                            |
      | X-Axis By                            |                                            |
      | X-Axis Property Type                 |                                            |
      | X-Axis Property Name                 |                                            |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    #And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User open EA Date Format dropdown
    And  User select from dropdown "d/M/yyyy"
    And  User click "Save" button
    And  User click prolaborate header
    And  User open repository
    And  User open top menu "Dashboards"
    #And User click "ViewAll" button
    And  User select from dropdown "testDashboard"
    #And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    #And  User open Stereotype* dropdown
    #And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button

  
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "20/Jul/2025"
    And  User click "Apply" button
    Then Widget should display no data message "No matching records. Try adjusting your filters."
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User open EA Date Format dropdown
    And  User select from dropdown "yyyy-MM-dd"
    And  User click "Save" button
    And  User click prolaborate header
    And  User open repository
    And  User open top menu "Dashboards"
  #And User click "ViewAll" button
    And  User select from dropdown "testDashboard"
    #And  User open "testDashboard" from the "Dashboards" table
    Then Chart should render based on following "CRM,Cognos"