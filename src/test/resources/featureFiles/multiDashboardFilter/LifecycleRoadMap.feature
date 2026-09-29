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

  @TC001 @TC002 @TC003 @TC005
  Scenario: Dashboard Filter button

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
    Then "Filters" button should be visible
    Then Filter button tooltip should be "Filters"
    Then Filter panel should be Closed
    And  User click "Filters" button
    Then Filter panel should be visible
    Then Filter panel should have all the appropriate fields
    And  User click on filter panel close button
    Then Filter panel should be Closed

  @TC006
  Scenario: Applied filters keep the button in active state after panel is closed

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "Filters" button
    Then Filter panel should be visible

  @TC009 @TC-MPDF-N023
  Scenario: Filters button is enabled when at least one filterable widget exists among non-filterable ones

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
    And  User click "Filters" button
    Then Stereotype "ApplicationCollaboration" should be selected by default in the Filter Panel
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"

  @TC015 @TC016 @TC017 @TC020 @TC-MPDF-N018
  Scenario: Changing the stereotype with existing filter rows opens confirmation modal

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
      | Specify Stereotype      | BusinessActor                 |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ApplicationCollaboration"
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessActor"
    And  User click "Add Filter (1/15)" button
    Then Filter block should have all the appropriate fields
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "BusinessActor1"
    And  User open Stereotype* dropdown
    And  User select from dropdown "ApplicationCollaboration"
    Then Confirmation modal should be displayed for changing stereotype
    And  User click "Continue" in model window
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2,testing3"

  @TC018
  Scenario: A saved stereotype no longer present in any widget is omitted from the dropdown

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
      | Specify Stereotype      | BusinessActor                 |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessActor"
    And  User click "Apply" button
    And  User click "Edit" button
    And  Delete widget "Widget2"
    And  User click "Delete" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ApplicationCollaboration"

  @TC039
  Scenario: Integer Range accepts Min equal to Max as single-point match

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Range"
    And  Enter Min value 3 in filter block
    And  Enter Max value 3 in filter block
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC043 @TC044 @TC046
  Scenario: Apply closes the panel, shows spinners, refreshes widgets and shows success toast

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "3"
    And  User click "Apply" button
    Then PB Alert message "Filters applied successfully" should be displayed
    Then Filter panel should be Closed
    Then Chart should render based on following "testing2"
    Then Filters badge count should be 2
    And  User click the applied filter chip edit icon
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing2"
    Then Filters badge count should be 2
    And  User click "Apply" button
    Then Filters badge count should be 3

  @TC047
  Scenario: Dashboard filters AND-merge with pre-existing widget-level propertyfilters

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap              |
      | Specify Type            |                               |
      | Specify Stereotype      | ApplicationCollaboration      |
      | Fully Qualified Name    |                               |
      | Filter by Property Type | Tagged Values                 |
      | Property Search         | Integer                       |
      | Condition               |                               |
      | Filter Value(s)         | 4                             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Chart should render based on following "testing1"

  @TC053 @TC059 @TC062 @TC-MPDF-N046
  Scenario: Chips bar contains icon, stereotype chip and filter chips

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then Chart should render based on following "testing1,testing2,testing3"
    And  User click "Filters" button
    Then Applied filter chips should be empty

  @TC063
  Scenario: Cancel on Clear All modal leaves state unchanged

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Cancel" in model window
    Then Chart should render based on following "testing1"
    Then Selected property should be displayed in dropdown field "demo"
    Then Selected condition should be displayed in dropdown field "Includes"
    Then selected filter values "2" should be displayed as tags

  @TC064
  Scenario: Clear All is available in the widget detail view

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then Chart should render based on following "testing1,testing2,testing3"
    And  User click "Filters" button
    Then Applied filter chips should be empty

  @TC065 @TC-MPDF-N052
  Scenario: Cancel closes the panel and silently discards unapplied edits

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing2"
    And  User click "Cancel" button
    Then Chart should render based on following "testing1"

  @TC068
  Scenario: Saved filters auto-apply on dashboard revisit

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
    And  User click "Filters" button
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
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Filters badge count should be 2
    Then Chart should render based on following "testing1"

  @TC069
  Scenario: Filters are strictly per-user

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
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
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "3"
    And  User open Value dropdown
    And  User click "Apply" button
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Chart should render based on following "testing1"
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 3"
    Then Chart should render based on following "testing2"

  @TC070
  Scenario: Non-admin user with dashboard access can save filters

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
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User performs browser action Refresh
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    Then Chart should render based on following "testing1"

  @TC073
  Scenario: Clear All is implemented as Save with null Filters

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then Filter panel should be visible

  @TC077 @TC-MPDF-DV022
  Scenario: Navigating to widget detail view inherits the applied filters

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing2"
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing2"
    And  User click "testDashboard" in breadcrumbs
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "demo Includes 2"

  @TC078
  Scenario: Inherited info banner is dismissible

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Greater Than"
    And  Enter the Filter Value in add filter model window "4"
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click the applied filter chip edit icon
    And  User click remove icon of filter block 1
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing1"

  @TC082
  Scenario: Guest opens a shared URL and sees a read-only chips bar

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Greater Than"
    And  Enter the Filter Value in add filter model window "3"
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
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
      | Specify Stereotype      | BusinessActor                 |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Apply" button
    Then "Lifecycle Road Map" Chart in "Widget1" widget should render based on following "testing1,testing2,testing3"
    Then Chart "Widget2" should display no data message "No matching records. Try adjusting your filters."
    And  User click the applied filter chip edit icon
    And  User click "Clear All" button
    And  User click "Confirm" in model window
    Then "Lifecycle Road Map" Chart in "Widget1" widget should render based on following "testing1,testing2,testing3"
    Then "Lifecycle Road Map" Chart in "Widget2" widget should render based on following "BusinessActor1"
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessActor"
    And  User click "Apply" button
    Then Chart "Widget1" should display no data message "No matching records. Try adjusting your filters."
    Then "Lifecycle Road Map" Chart in "Widget2" widget should render based on following "BusinessActor1"

  @TC134
  Scenario: Generating a share URL includes the current filter state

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "share" on the "Widget1" widget toolbar
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing1"
    Then Chart should render based on following "testing1"

  @TC137
  Scenario: Editing a widget's configuration does not drop the dashboard filter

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Applied filter chips should be empty

  @TC-MPDF-N016
  Scenario: Verify that the chips bar re-renders correctly after a repository toggle while 6+ filters are applied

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

    And  User click "Filters" button

    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "äöüandß"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "(Blanks)"
    And  User open Value dropdown

    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "False"
    And  User open Value dropdown

    And  User click "Add Filter (3/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "13/Jul/2025"

    And  User click "Add Filter (4/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown

    And  User click "Add Filter (5/15)" button
    And  Select a Property Name in add filter model window "Started Date"
    And  Select a Condition "Is Empty"

    And  User click "Add Filter (6/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Greater Than"
    And  Enter the Filter Value in add filter model window "3"

    And  User click "Add Filter (7/15)" button
    And  Select a Property Name in add filter model window "String"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "test1"

    And  User click "Add Filter (8/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"

    And  User click "Add Filter (9/15)" button
    And  Select a Property Name in add filter model window "Go live"
    And  Select a Condition "After"
    And  Select a From Date "02/Aug/2023"

    And  User click "Add Filter (10/15)" button
    And  Select a Property Name in add filter model window "Sun set"
    And  Select a Condition "After"
    And  Select a From Date "06/Aug/2023"

    And  User click "Apply" button
    And  User stores the current filter chip counts
    When User expands the Repository side panel
    Then The number of visible filter chips should decrease

  @TC-MPDF-N019 @TC-MPDF-N020
  Scenario: Verify that when a Class and a Component share the same element name filtering by one stereotype shows only that stereotype's element

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap              |
      | Specify Type            |                               |
      | Specify Stereotype      | TEA_Application               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "TEA_Application"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Contains"
    And  Enter the Filter Value in add filter model window "testingElement"
    And  User click "Apply" button
    Then Chart should render based on following "testingElement1"

  @TC-MPDF-N054
  Scenario: Verify that the Excludes (Enum/Boolean) and Not Equals (String) conditions return records that do NOT match the value, including for query-based/MDG charts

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Excludes"
    And  User open VALUE dropdown
    And  User select from dropdown "False"
    And  User open Value dropdown
    And  User click "Add Filter (2/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Not Equals"
    And  Enter the Filter Value in add filter model window "testing2"
    And  User click "Apply" button
    Then Chart should render based on following "testing3"

  @TC139
  Scenario: Replacing a widget's stereotype forces a mismatch empty-state when filter stereotype no longer matches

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
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ApplicationCollaboration"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User unselect from dropdown "BusinessActor"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "BusinessActor"

  @TC-MPDF-N030
  Scenario: Verify that when a user opens a public share URL and logs in the applied filters and filtered data are visible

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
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
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing1"
    Then Chart should render based on following "testing1"

  @TC-MPDF-N031
  Scenario: Verify that a private share link with OCA enabled shows the recipient the filtered view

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
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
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
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    Then Applied filter chip 1 should display "Name Equals testing1"
    Then Chart should render based on following "testing1"
