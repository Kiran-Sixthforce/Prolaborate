#Author: kirankumar

@ReportWidget
Feature: Add EA Report widget TestCase

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the user can able to createReport using the Report Configuration

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User selects "Single_Stereotype" from the Report selection popup

    And  User click "Use Report" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "ProlTask1,ProlTask2"

  @TC02
  Scenario: TC02 Check if the user is able to create the report using Configure now

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model > Local test package |
      | Source Name             | Actork                                             |
      | Type                    |                                                    |
      | Stereotype              |                                                    |
      | Fully Qualified Name    |                                                    |
      | Filter by Property Type |                                                    |
      | Property Search         |                                                    |
      | Condition               |                                                    |
      | Filter Value(s)         |                                                    |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "Actork"

  @TC03
  Scenario: TC03 Check if the user able to create the report for one level chart query

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Report table should contain following artifacts "Module1"

  @TC07
  Scenario: TC07 Check if the EA items icons are shown when the aliases Base Type and Stereotype to Type and Stereotype are used in query

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then User should see element icon on report based on query "Actork" "TC07 Check if the EA items icons are shown when the aliases Base Type and Stereotype to Type and Stereotype are used in query"

  @TC08
  Scenario: TC08 Check if the columns used in the query is not shown in the report when  “hide_” prefix

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Disable MDG Based Report
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate table should be contain "Name,Owner,Object_type,Series" columns "TC08 Check if the columns used in the query is not shown in the report when hide_ prefix"
    And  User click "testDashboard" in breadcrumbs
    And  User click Edit of dashboard in dashboard overview page
    And  User click on configure of Widget "Widget1"
    And  Enter the query level "1"
		"""
select name, author as hide_Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate table should be contain "Name,Object_type,Series" columns "TC08 Check if the columns used in the query is not shown in the report when hide_ prefix"

  @TC11
  Scenario: TC11 Check if the pagination works in widget itself

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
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
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate pagination should work properly in report widget "TC11 Check if the pagination works in widget itself"

  @TC12
  Scenario: TC12 Check if the search in the widget finds all the column values

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open edit columns dropdown in report widget
    And  User enter column name in search field "name"
    Then Searched column only shown in dropdown "Name" "TC12 Check if the search in the widget finds all the column values"

  @TC13
  Scenario: TC13 Check if the "View All" navigate us to  the Detailed Reports page

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User enter chart name "test"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click "View all" button
    Then Detailed Reports of report widget should be shown report name "test" "TC13 Check if the View All navigate us to  the Detailed Reports page"

  @TC14
  Scenario: TC14 Check if we can able to hide the columns and view the report

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Disable MDG Based Report
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open edit columns dropdown in report widget
    And  User click in display columns dropdown in report table "Owner"
    Then Validate table should be contain "Name,Object_type,Series" columns "TC14 Check if we can able to hide the columns and view the report"

  @TC15
  Scenario: TC15 Check if the user is not allowed to hide all the columns

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Disable MDG Based Report
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open edit columns dropdown in report widget
    Then Validate user should not able to hide all column "TC15 Check if the user is not allowed to hide all the columns"

  @TC16
  Scenario: TC16 Check if the user can view maximum of 50 entries at a time

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User config level 0 Report with:
      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | Charts2                       |
      | Type                    |                               |
      | Stereotype              |                               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate user should can view maximum entries "TC16 Check if the user can view maximum of 50 entries at a time"

  @TC22
  Scenario: TC22 Verify the Sub reports view in single page view.

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Reports" widget plus icon
    And  User close the choose report window
    And  User click "Skip to Query" button
    And  Disable MDG Based Report
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User enter subreport query in respective field "query_2"
    And  User enter chart name "test"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click on view in subreport column
    Then Detailed reports page should shown main and subreport in same page "TC22 Verify the Sub reports view in single page view."