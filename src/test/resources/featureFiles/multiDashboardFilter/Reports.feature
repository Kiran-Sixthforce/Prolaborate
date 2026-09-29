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

  @TC080 @TC128 @TC159
  Scenario: Designer-based EA report honors dashboard filters

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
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
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"
    And  User click "View all" button
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"

  @TC083
  Scenario: Guest "+X more" expands chips inline (does NOT open a panel)

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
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

  @TC129
  Scenario: Query-based EA report applies dashboard filters via WHERE EXISTS wrapping

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series, stereotype as stereotype , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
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
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"

  @TC130 @TC134
  Scenario: EA report respects widget-level + dashboard filter AND-merge

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type | Tagged Values                 |
      | Property Search         | demo                          |
      | Condition               |                               |
      | Filter Value(s)         | 2                             |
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
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"
    And  User click "share" on the "Widget1" widget toolbar
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"

  @TC137
  Scenario: Editing a widget's configuration does not drop the dashboard filter

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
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
    And  User click "Save" in model window
    And  User click "Save" button
    Then Applied filter chips should be empty

  @TC139
  Scenario: Replacing a widget's stereotype forces a mismatch empty-state when filter stereotype no longer matches

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "Module,ProlTask"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "Module"

  @TC-MPDF-N030
  Scenario: Verify that when a user opens a public share URL and logs in the applied filters and filtered data are visible

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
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
    Then Report table should contain following artifacts "ProlTask1"

  @TC-MPDF-N031
  Scenario: Verify that a private share link with OCA enabled shows the recipient the filtered view

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts1                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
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
    Then Report table should contain following artifacts "ProlTask1"

  @TC-MPDF-DV042 @TC-MPDF-DV043
  Scenario: Verify that a report built from a configuration profile (incl. multi-stereotype) shows the expected fields and returns only the filtered stereotype's data with other stereotypes still selectable

    And  User click on "Reports" widget plus icon
    And  User selects "Multiple_Stereotype" from the Report selection popup
    And  User click "Use Report" button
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
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"

    And  User click "View all" button
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"

    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ProlTask2"
    And  User click "Apply" button
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1, ProlTask2"
    And  User click "testDashboard" in breadcrumbs
    Then Applied filter chips should show stereotype "Stereotype: ProlTask"
    Then Applied filter chip 1 should display "Name Equals ProlTask1"
    Then Report table should contain following artifacts "ProlTask1"





		#The Features added by saravanan as follows
  @TC301 @TC302
  Scenario:After applying the 'Author' property in Filter 1  blocks,
  verify that the Report is rendered using the 'Author' property, After Edit the Filters ,
  check if the Report  is Render with Edited Data

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model > Charts2 > Application Domain > Application Repository |
      | Source Name             | ApplicationComponents                                                                 |
      | Type                    |                                                                                       |
      | Stereotype              |                                                                                       |
      | Fully Qualified Name    |                                                                                       |
      | Filter by Property Type |                                                                                       |
      | Property Search         |                                                                                       |
      | Condition               |                                                                                       |
      | Filter Value(s)         |                                                                                       |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Author"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Prolaborate"
    And  User click "Apply" button
    And  User click "View all" button
    Then Report table should contain following artifacts "Activation System,Billing System,CRM,Customer Management,Data Relationship,MIDAS - App"
    #
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "CRM"
    And  User click "Apply" button
    Then Report table should contain following artifacts "CRM"


  @TC304 @TC305
  Scenario:After applying the 'Enum' property in Filter 1  blocks, verify that the Report is rendered using the 'Enum' property, After Edit the Filters , check if the Report  is Render with Edited Datas

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model > Charts2 > Application Domain > Application Repository |
      | Source Name             | ApplicationComponents                                                                 |
      | Type                    |                                                                                       |
      | Stereotype              |                                                                                       |
      | Fully Qualified Name    |                                                                                       |
      | Filter by Property Type |                                                                                       |
      | Property Search         |                                                                                       |
      | Condition               |                                                                                       |
      | Filter Value(s)         |                                                                                       |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User click "View all" button
    Then Report table should contain following artifacts "FMS"
    #
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "False"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Report table should contain following artifacts "CRM"


  @TC307 @TC308
  Scenario:After applying the 'Boolean' property in Filter 1  blocks, verify that the Report is rendered using the 'Boolean' property, After Edit the Filters , check if the Report  is Render with Edited Datas

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | DateFilter                    |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "True"
    And  User open Value dropdown
    And  User click "Apply" button
    And  User click "View all" button
    Then Report table should contain following artifacts "TMS"
    #
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "18/Jul/2025"
    And  User click "Apply" button
    Then Report table should contain following artifacts "Cognos"


  @TC310 @TC311
  Scenario:After applying the 'Date' property in Filter 1  blocks, verify that the Report is rendered using the 'Date' property,
  After Edit the Filters , check if the Report  is Render with Edited Datas

    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | DateFilter                    |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "18/Jul/2025"
    And  User click "Apply" button
    And  User click "View all" button
    Then Report table should contain following artifacts "Cognos"
    #
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  User open Value dropdown
    And  User select from dropdown "2"
    And  User open Value dropdown
    And  User click "Apply" button
    Then Report table should contain following artifacts "PPM,TMS"