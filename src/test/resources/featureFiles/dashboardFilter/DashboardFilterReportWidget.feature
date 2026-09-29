# Author: kirankumar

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
    And  User click on "Reports" widget plus icon

  @TC115
  Scenario: After applied the basic property, check if the report is render based on basic property

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "PPM"
    And  User click "Apply" button
    Then Report table should contain following artifacts "PPM"

  @TC116 @TC117 @TC118
  Scenario: After applied the tag value, check if the report is render based on tagged values

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "3"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    Then Report table should contain following artifacts "CRM,PPM,SAM,TMS"
    And  User click the applied filter chip edit icon
    And  Remove the Filter Value in add filter model window "3"
    And  User click "Apply" button
    Then Report table should contain following artifacts "PPM,TMS"
    And  User click the applied filter chip edit icon
    And  Select a Condition "Excludes"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    Then Report table should contain following artifacts "CRM,SAM,Cognos"

  @TC119
  Scenario: Validating Report widget in Maximize and view mode

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "3"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "CRM,PPM,SAM,TMS"
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "CRM,PPM,SAM,TMS"

  @TC120 @TC121
  Scenario: Validating Report widget after refresh

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "3"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    And  User click "Refresh" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "CRM,PPM,SAM,TMS"
    And  User performs browser action Refresh
    Then Report table should contain following artifacts "CRM,PPM,SAM,TMS"

  @TC122
  Scenario: Verify charts render with applied filters after login via Private share URL

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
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
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Report table should contain following artifacts "PPM,TMS"

  @TC123
  Scenario: Verify admin filter values remain unchanged after registered user filtering

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User click Edit on action column of "Registered User" User
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "3"
    And  User click "Apply" button
    And  User navigate to incognito browser and get "https://localhost/Account/Login?"
    And  Switch to incognito window
    And  Login as "registereduser@mail.com"
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "2"
    And  User click "Apply" button
    And  Switch to normal window
    Then Report table should contain following artifacts "SAM,CRM"

  @TC202
  Scenario: Check if the filter values are not displayed in the add filter window and report rendering page when opening the dashboard from the mdg page or any other page after applying the filter values

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model              |
      | Source Name             | DateFilter                                 |
      | Type                    |                                            |
      | Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name    | true                                       |
      | Filter by Property Type |                                            |
      | Property Search         |                                            |
      | Condition               |                                            |
      | Filter Value(s)         |                                            |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "PPM"
    And  User click "Apply" button
    And  User performs browser action Back
    Then Report table should contain following artifacts "CRM"

  @TC143
  Scenario: After applying filter values in the report widget detailed view page, check that the data's are displayed based on the filtered values that you have applied in the detailed view page

    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              | Prolaborate::ProlTask         |
      | Fully Qualified Name    | true                          |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And User click "View all" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ProlTask"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Report table should contain following artifacts "ProlTask1"

  @TC146
  Scenario: Validating by use report from report configuration

    And  User selects "Multiple_Stereotype" from the Report selection popup
    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User enable the "Edit Designer From Reference" toggle
    And  User click "Ok" in model window
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User unselect from dropdown "Prolaborate::ProlTask"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then "Filters" button should be visible

  @TC145 @TC147 @TC148 @TC149 @TC150
  Scenario: Validating by use report from report configuration

    And  User selects "Single_Stereotype" from the Report selection popup
    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then "Filters" button should be visible
    And  User click "Filters" button
    Then Filter panel should be visible
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    Then Report table should contain following artifacts "ProlTask1"
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask1"
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask1"
    And  User performs browser action Back
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Remove filter value "ProlTask1" in Filter by Conditions window
    And  Enter the Filter Value in add filter model window "ProlTask2"
    And  User click "Apply" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask2"
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask2"

  @TC153
  Scenario: Validating report widget via share url

    And  User selects "Single_Stereotype" from the Report selection popup
    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  User navigate to incognito browser and get "CopiedURL"
    And  Switch to incognito window
    Then Report table should contain following artifacts "ProlTask1"

  @TC154
  Scenario: Validating report widget via Private share url

    And  User selects "Single_Stereotype" from the Report selection popup
    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open Share Link Type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "Admin"
    Then Report table should contain following artifacts "ProlTask1"

  @TC155
  Scenario: Validating report widget via Private share url other user login

    And  User selects "Single_Stereotype" from the Report selection popup
    And  User click "Use Report" button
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
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Report table should contain following artifacts "ProlTask1"

  @TC156 @TC157
  Scenario: After applying the filter, check if that filter values based data is showing when refresh the browser & widget Refresh

    And  User selects "Single_Stereotype" from the Report selection popup
    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask1"
    And  User click "Apply" button
    And  User performs browser action Refresh
    Then Report table should contain following artifacts "ProlTask1"
    And  User click "Refresh" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask1"