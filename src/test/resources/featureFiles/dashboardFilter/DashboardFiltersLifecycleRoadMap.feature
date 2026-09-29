@DashboardFilter
Feature: Dashboard Filter Scenarios

  Background:
    Given Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type

  @TC001 @TC002 @TC003 @TC005 @TC007 @TC009 @TC010 @TC011 @TC012 @TC013
  Scenario: Dashboard Add Filter button in LifecycleRoadMap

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then "Filters" button should be visible
    And  User click "Filters" button
    Then Filter panel should be visible
    Then Filter panel should have all the appropriate fields
    And  User click "Add Filter (1/15)" button
    And  User open PROPERTY dropdown
    Then Basic properties should contain following values "Name,Author"
    Then Tagged values should list based on "ArchiMate_ApplicationCollaboration" stereotype
    Then Dropdown search should be properly work
    And  User select from dropdown "demo"
    Then Selected property should be displayed in dropdown field "demo"
    And  User open CONDITION dropdown
    Then Condition dropdown should contain following "Includes,Excludes"
    And  User select from dropdown "Excludes"
    Then Selected condition should be displayed in dropdown field "Excludes"

  @TC014 @TC016
  Scenario: Validating Filter Values Field based on Basic Properties in Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    Then Filter Value field should be as a text input field
    And  Enter the Filter Value in add filter model window "CRM"
    Then selected filter values "CRM" should be displayed as tags

  @TC017 @TC018 @TC019 @TC020 @TC021 @TC024 @TC025
  Scenario: Validating Filter Values Field based on Tagged Values in Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    Then Filter Value field should be as a dropdown field
    Then Value dropdown should contain following "1,2,3,4,5,6,Blank"
    And  User select from dropdown "1"
    Then selected filter values "1" should be displayed as tags
    Then Filter Value field should be removed after click remove icon
    Then Filter block should be contains cancel icon
    Then Filter block should be closed

  @TC027 @TC028 @TC029 @TC030 @TC031
  Scenario: Validating Apply Button in Model window in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
#		Then apply button should be visible and disabled in filters panel
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    Then apply button should be enable in filters panel
    And  User click "Apply" button
    Then Filter panel should be Closed
    And  User click the applied filter chip edit icon
    Then Selected filter should shown in filter block property "demo" and value "2"

  @TC035 @TC036
  Scenario: Validating browser refresh in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    And  User performs browser action Refresh
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    Then Filter block should not contain any selected values
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    And  User performs browser action Refresh
    And  User click the applied filter chip edit icon
    Then Selected filter should shown in filter block property "demo" and value "2"

  @TC047 @TC048 @TC049
  Scenario: Validating Filter Values is shown according Match Type in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    Then Multiple Date picker field should be shown
    And  Select a Condition "Before"
    Then Single Date picker field should be shown
    And  Select a Condition "After"
    Then Single Date picker field should be shown
    And  Select a Condition "Is Empty"
    Then Message should be shown in Filters panel

  @TC050
  Scenario: Validating Filter Values is shown according Match Type in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    Then Dates before selected date should be disabled in To date picker

  @TC051 @TC052 @TC053 @TC055
  Scenario: Validating Applied Filters : Part in panel in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ApplicationCollaboration"
    And  User open Add Filter dropdown
    And  Select a Property Name in add filter model window "demo"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    Then Applied filter chips should show filters "demo Includes 2"
    And  User click the applied filter chip edit icon
    Then Selected filter should shown in filter block property "demo" and value "2"

  @TC057 @TC058
  Scenario: Validating Applied Filters by chart with filter by property in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Applied filter chips should be empty
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    Then Filter block should not contain any selected values

  @TC063 @TC064 @TC065 @TC066 @TC067
  Scenario: Dashboard Add Filter button in LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then "Filters" button should be visible
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User click the applied filter chip edit icon
    And  Enter the Filter Value in add filter model window "testing2"
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2"
    And  User click the applied filter chip edit icon
    And  Remove filter value "testing1" in Filter by Conditions window
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC068 @TC069 @TC070
  Scenario: Validating Based on basic properties "Author" - LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Author"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Test1"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User click the applied filter chip edit icon
    And  Enter the Filter Value in add filter model window "Test2"
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2"
    And  User click the applied filter chip edit icon
    And  Remove filter value "Test1" in Filter by Conditions window
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC071 @TC072 @TC073
  Scenario: Validating Based on Tagged Value Enum type - LifeCycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User click the applied filter chip edit icon
    And  Enter the Filter Value in add filter model window "3"
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2"
    And  User click the applied filter chip edit icon
    # Remove Propose here use this line
    And  Remove the Filter Value in add filter model window "2"
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC074 @TC075 @TC076
  Scenario: Validating Based on Tagged Value Boolean type - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "False"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User click the applied filter chip edit icon
    And  Select the Filter Value in add filter model window "True"
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2"
    And  User click the applied filter chip edit icon
    And  Remove the Filter Value in add filter model window "False"
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC081
  Scenario: Check if the charts is rendered with filtered values when you refresh the browser or widget - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "Refresh" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing1"
    And  User performs browser action Refresh
    Then Chart should render based on following "testing1"

  @TC082
  Scenario: Verify charts render based on filtered data in detail and maximize views - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing1"
    And  User click chart
    Then Chart should render based on following "testing1"

  @TC084 @TC085
  Scenario: Check if the charts are rendering based on filters when use share - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Chart should render based on following "testing1"
    Then Dashboard filter should be read only mode

  @TC086
  Scenario: Verify charts render with applied filters after login via Private share URL - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "Admin"
    Then Chart should render based on following "testing1"

  @TC087
  Scenario: Verify charts do not reflect admin filters for other users - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"
    And  User navigate to incognito browser and get "https://localhost/Account/Login?"
    And  Switch to incognito window
    And  Login as "registereduser@mail.com"
    Then Chart should render based on following "testing1,testing2,testing3"

  @TC203 @TC204
  Scenario: Validating Date based filter - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    And  Select a From Date "17/Jul/2025"
    And  Select a To Date "19/Jul/2025"
    And  User click "Apply" button
    Then Chart should render based on following "testing2"
    And  User click the applied filter chip edit icon
    And  Select a To Date "23/Jul/2025"
    And  Select a From Date "21/Jul/2025"
    And  User click "Apply" button
    Then Chart should render based on following "testing1"

  @TC207
  Scenario: Check that the chart is rendered properly when change the condition from between to after or before - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Between"
    And  Select a From Date "17/Jul/2025"
    And  Select a To Date "19/Jul/2025"
    And  User click "Apply" button
    And  User click the applied filter chip edit icon
    And  Select a Condition "After"
    And  Select a From Date "17/Jul/2025"
    And  User click "Apply" button
    Then Chart should render based on following "testing1,testing2"
    And  User click the applied filter chip edit icon
    And  Select a Condition "Between"
    And  Select a From Date "21/Jul/2025"
    And  Select a To Date "23/Jul/2025"
    And  User click "Apply" button
    And  User click the applied filter chip edit icon
    And  Select a Condition "Before"
    And  Select a From Date "21/Jul/2025"
    And  User click "Apply" button
    Then Chart should render based on following "testing2"

  @TC215 @TC216
  Scenario: Validating chart filter with invalid date format - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User open EA Date Format dropdown
    And  User select from dropdown "d/M/yyyy"
    And  User click "Save" button
    And  User click prolaborate header
    And  User open repository
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "21/Jul/2025"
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
    And  User open "testDashboard" from the "Dashboards" table
    Then Chart should render based on following "testing2"

  @TC217
  Scenario: Verify chart renders with date filter via public share URL - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "21/Jul/2025"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  User navigate to incognito browser and get "CopiedURL"
    And  Switch to incognito window
    Then Chart should render based on following "testing1"

  @TC218
  Scenario: Verify chart renders with date filter after login via Private share URL - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "21/Jul/2025"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  User navigate to incognito browser and get "CopiedURL"
    And  Switch to incognito window
    And  Login as "registereduser@mail.com"
    Then Chart should render based on following "testing1"

  @TC220
  Scenario: Verify chart retains date-filtered data after browser or app back navigation - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "After"
    And  Select a From Date "21/Jul/2025"
    And  User click "Apply" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User performs browser action Back
    Then Chart should render based on following "testing1"
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click application back button
    Then Chart should render based on following "testing1"

  @TC237
  Scenario: Verify saved filters render correctly after applying in modify view - Lifecycle Road Map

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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "testing1"
    And  User click "Apply" button
    And  User click "Chart Settings" on the "Widget1" widget toolbar
    And  User select from dropdown "Modify View"
    And  User disable the "Chart Legend" toggle
    And  User click "Apply" button
    Then Chart should render based on following "testing1"