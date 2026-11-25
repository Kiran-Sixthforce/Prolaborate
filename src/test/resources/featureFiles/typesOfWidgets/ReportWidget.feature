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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Report table should contain following artifacts "Module1"

	@TC05
	Scenario: TC05 Check if the respective properties tab appears when we click on EA items in report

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click the artifact "Module1" in the report widget
		Then Validate "Module1" properties tab appears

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then User should see element icon on report based on query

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate table should be contain "Name,Owner,Object_type,Series" columns
		And  User click "testDashboard" in breadcrumbs
		And  User click "Edit" link
		And  User click on configure of Widget "Widget1"
		And  Update the Report widget Query
		"""
select name, author as hide_Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate table should be contain "Name,Object_type,Series" columns

	@TC10
	Scenario: TC10 Check if the user can render the report using multilevel query from the filter profiles

		When User open repository
		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click "Reports Configuration" link
		And  User click "Create Report" button
		And  User enter "Multilevel_Query" into "Report Name *"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME = '7 Levels')
AND stereotype = 'ArchiMate_ApplicationComponent'

		"""
		And  User click "Add new level" button
		And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1 OR level2.connendid2 = level1.objectid1) AND level2.objectid2 != level1.objectid1
		"""
		And  Enter the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype =
'ArchiMate_ApplicationCollaboration'

		"""
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Reports" widget plus icon
		Then Validate the choose report window list should shown
		 | Multiple_Stereotype|
		 | Query1             |
		 | RoadMap_Query      |
		 | RoadMap_Query_MY   |
		 | Single_Stereotype  |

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
		Then Pagination option should be shown
		Then Validate the user can able to change pagination value to 10
		Then Validate the page limit is reached 20 then balance is shown in next page ""
		Then Validate Next and previous should be shown
		Then Validate next and previous button redirect to respective page in the report widget
		Then Validate FirstPage FinalPage Option is shown ""
		Then Validate FirstPage FinalPage directs respective page when clicked in the report widget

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open datatable layout dropdown in report widget
		And  User enter column name in search field "name"
		Then Searched column only shown in dropdown "Name"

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User enter chart name "test"
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View all" button
		Then Detailed Reports of report widget should be shown report name "test"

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open datatable layout dropdown in report widget
		And  User unselect from dropdown "Owner"
		And  User close datatable layout dropdown in report widget
		Then Validate table should be contain "Name,Object_type,Series" columns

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
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open datatable layout dropdown in report widget
		Then Validate user should not able to hide all column in the report widget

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
		Then Validate user should can view maximum entries

	@TC17
	Scenario: TC17 Check if user can navigate to all the slides in the table and view the report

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
		Then Validate user can navigate to all the slides and view the report
			| Page | Expected Entry         |
			|1     |Activation System       |
			|1     |ADFS                    |
			|1     |Alert DB			 					|
			|1     |Applications - By Vendor|
			|1     |Applications By Spend   |
			|1     |AttorneyNet							|
			|1     |AuditMax								|
			|1     |Billing System          |
			|1     |BYOD										|
			|1     |Cognos									|
			|1     |CRM											|
			|1     |Customer Management			|
			|1     |Data Relationship				|
			|1     |Decision Log System			|
			|1     |FMS											|
			|1     |Genesys									|
			|1     |Hyperion								|
			|1     |Identity Management     |
			|1     |Insight                 |
			|1     |Invoicing System        |
			|2     |Jira                    |
			|2     |Law Actual              |
			|2     |LDAP                    |
			|2     |Management Information  |
			|2     |MIDAS - App             |
			|2     |PPM                     |
			|2     |Product Catalog         |
			|2     |Remedy                  |
			|2     |RentalAX                |
			|2     |SAM                     |
			|2     |SAML                    |
			|2     |SAP FI                  |
			|2     |SAP FSCM                |
			|2     |Self Service Portal     |
			|2     |Service Desk            |
			|2     |TalNexus                |
			|2     |TMS                     |
			|2     |Ultimo                  |

	@TC18
	Scenario: TC18 Check if the user can sort the values in the column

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
		And  User select rows per page "50"
		And  User click column header "Name"
		Then Validate the values in the column "1" "Name" sort in "Ascending" order
		And  User click column header "Name"
		Then Validate the values in the column "1" "Name" sort in "Descending" order

	@TC19
	Scenario: TC19 Check if the columns used in the query is shown in the report when space in Column aliases name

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
		And  Enter the Report widget Query
		"""
select name, author as Owner Name, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate warning message "No results found. Please update your configuration." show in widget

  @TC20
	Scenario: TC20 Check if the column names based on the alias in mixed case is shown properly in EA report page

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
		And  Enter the Report widget Query
		"""
select name, author as Owner123@, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate warning message "No results found. Please update your configuration." show in widget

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
		And  Enter the Report widget Query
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
		Then Detailed reports page should shown main and subreport in same page