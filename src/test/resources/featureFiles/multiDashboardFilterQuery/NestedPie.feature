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
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT Object_ID as objectid1, Name as displayname1, ea_guid as classguid, Object_Type as basetype1, Stereotype as stereotype1,Name as displaylabel, '' as connstartid1, '' as connendid1 FROM t_object WHERE package_id in (SELECT package_id FROM t_package WHERE Name='Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then "Filters" button should be visible
    Then Filter button tooltip should be "Filters"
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
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
SELECT
	Object_ID as objectid1,
	Name as displayname1,
	ea_guid as classguid,
	Object_Type as basetype1,
	Stereotype as stereotype1,
	Name as displaylabel,
	'' as connstartid1,
	'' as connendid1
FROM t_object
WHERE package_id in (
	SELECT package_id
	FROM t_package
	WHERE Name='Charts1')
		"""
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
    And  User click "Filters" button
    Then Filter panel should be visible

  @TC009 @TC-MPDF-N023
  Scenario: Filters button is enabled when at least one filterable widget exists among non-filterable ones

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
SELECT
	Object_ID as objectid1,
	Name as displayname1,
	ea_guid as classguid,
	Object_Type as basetype1,
	Stereotype as stereotype1,
	Name as displaylabel,
	'' as connstartid1,
	'' as connendid1
FROM t_object
WHERE package_id in (
	SELECT package_id
	FROM t_package
	WHERE Name='Charts1')
		"""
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

  @TC-014 @TC-MPDF-N051 @TC-MPDF-DV036
  Scenario: Single shared stereotype is auto-selected

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME = '7 Levels')
AND NAME = 'ApplicationComponent1'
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
'ArchiMate_ApplicationComponent'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    Then Stereotype "ArchiMate_ApplicationComponent" should be selected by default in the Filter Panel
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"

  @TC013
  Scenario: Multi-level chart contributes stereotypes from all its levels

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationComponent,ArchiMate_ApplicationCollaboration"

  @TC015 @TC016 @TC017 @TC020 @TC-MPDF-N018
  Scenario: Changing the stereotype with existing filter rows opens confirmation modal

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    Then Filter block should have all the appropriate fields
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationComponent8"
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    Then Confirmation modal should be displayed for changing stereotype
    And  User click "Continue" in model window
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | parentLevel | childLevel | children                                              |
      | ApplicationComponent4  | 1           | 2          | ApplicationCollaboration6,ApplicationCollaboration5   |
      | ApplicationComponent13 | 1           | 2          |                                                       |
      | ApplicationComponent8  | 1           | 2          | ApplicationCollaboration10,ApplicationCollaboration11 |
      | ApplicationComponent12 | 1           | 2          |                                                       |
      | ApplicationComponent7  | 1           | 2          | ApplicationCollaboration8,ApplicationCollaboration9   |
      | ApplicationComponent6  | 1           | 2          | ApplicationCollaboration7                             |
      | ApplicationComponent10 | 1           | 2          |                                                       |
      | ApplicationComponent1  | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3   |
      | ApplicationComponent14 | 1           | 2          |                                                       |
      | ApplicationComponent3  | 1           | 2          |                                                       |
      | ApplicationComponent2  | 1           | 2          | ApplicationCollaboration4                             |
      | ApplicationComponent11 | 1           | 2          |                                                       |
      | ApplicationComponent5  | 1           | 2          |                                                       |
      | ApplicationComponent9  | 1           | 2          | ApplicationCollaboration11                            |

  @TC018
  Scenario: A saved stereotype no longer present in any widget is omitted from the dropdown

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME = '7 Levels')
AND NAME = 'ApplicationComponent1'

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
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype IN (
'ArchiMate_ApplicationComponent', 'ArchiMate_ApplicationCollaboration' )

		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationComponent,ArchiMate_ApplicationCollaboration"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  Update the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype IN (
'ArchiMate_ApplicationComponent')

		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationComponent"

  @TC039
  Scenario: Integer Range accepts Min equal to Max as single-point match

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Integer"
    And  Select a Condition "Range"
    And  Enter Min value 12 in filter block
    And  Enter Max value 12 in filter block
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | parentLevel | childLevel | children                   |
      | ApplicationComponent4  | 1           | 2          |                            |
      | ApplicationComponent13 | 1           | 2          |                            |
      | ApplicationComponent8  | 1           | 2          | ApplicationCollaboration10 |
      | ApplicationComponent12 | 1           | 2          |                            |
      | ApplicationComponent7  | 1           | 2          |                            |
      | ApplicationComponent6  | 1           | 2          |                            |
      | ApplicationComponent10 | 1           | 2          |                            |
      | ApplicationComponent1  | 1           | 2          |                            |
      | ApplicationComponent14 | 1           | 2          |                            |
      | ApplicationComponent3  | 1           | 2          |                            |
      | ApplicationComponent2  | 1           | 2          |                            |
      | ApplicationComponent11 | 1           | 2          |                            |
      | ApplicationComponent5  | 1           | 2          |                            |
      | ApplicationComponent9  | 1           | 2          |                            |

  @TC049
  Scenario: "Choose a Layer" dropdown is hidden when dashboard has only query-based or report widgets

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME =
'Multi Level Data') AND stereotype = 'ArchiMate_ApplicationComponent'

		"""
    And  User click "Add new level" button
    And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1 OR level2.connendid2 = level1.objectid1) AND level2.objectid2 <> level1.objectid1
		"""
    And  Enter the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON c.start_object_id = o.object_id OR c.end_object_id = o.object_id WHERE o.stereotype = 'ArchiMate_ApplicationInteraction'

		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC086
  Scenario: Filter on L1 stereotype targets only the L1 level of a Landscape chart

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationComponent1"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath            | parentLevel | childLevel | children                                            |
      | ApplicationComponent1 | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3 |

  @TC087
  Scenario: Filter on L2 targets Level 2 only; L1 parents and matching L3 children rendered

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationCollaboration4"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | parentLevel | childLevel | children                  |
      | ApplicationComponent1  | 1           | 2          |                           |
      | ApplicationComponent10 | 1           | 2          |                           |
      | ApplicationComponent11 | 1           | 2          |                           |
      | ApplicationComponent12 | 1           | 2          |                           |
      | ApplicationComponent13 | 1           | 2          |                           |
      | ApplicationComponent14 | 1           | 2          |                           |
      | ApplicationComponent2  | 1           | 2          | ApplicationCollaboration4 |
      | ApplicationComponent3  | 1           | 2          |                           |
      | ApplicationComponent4  | 1           | 2          |                           |
      | ApplicationComponent5  | 1           | 2          |                           |
      | ApplicationComponent6  | 1           | 2          |                           |
      | ApplicationComponent7  | 1           | 2          |                           |
      | ApplicationComponent8  | 1           | 2          |                           |
      | ApplicationComponent9  | 1           | 2          |                           |


  @TC088
  Scenario: Filter on L3 leaves L1 and L2 unfiltered and shows only matching L3

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME =
'Multi Level Data') AND stereotype = 'ArchiMate_ApplicationComponent'

		"""
    And  User click "Add new level" button
    And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1 OR level2.connendid2 = level1.objectid1) AND level2.objectid2 <> level1.objectid1
		"""
    And  Enter the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype =
'ArchiMate_ApplicationCollaboration'
		"""
    And  User click "Add new level" button
    And  enter the link condition for level "3"
		"""
		(level3.connstartid3 = level2.objectid2 OR level3.connendid3 = level2.objectid2) AND level3.objectid3 <> level2.objectid2
		"""
    And  Enter the query level "3"
		"""
		SELECT DISTINCT o.object_id AS objectid3, o.NAME AS displayname3, o.ea_guid AS classguid, o.object_type AS basetype3, o.stereotype AS
stereotype3, o.NAME AS displaylabel, c.start_object_id AS connstartid3, c.end_object_id AS connendid3 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype ='ArchiMate_ApplicationInteraction'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationInteraction"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationInteraction1"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath                | parentLevel | childLevel | children                                     |
      | Component1                | 1           | 2          | Collaboration1,Collaboration2,Collaboration3 |
      | Component2                | 1           | 2          | Collaboration4                               |
      | Component3                | 1           | 2          | Collaboration4                               |
      | Component4                | 1           | 2          | Collaboration1,Collaboration2,Collaboration3 |
      | Component1>Collaboration1 | 2           | 3          | ApplicationInteraction1                      |
      | Component1>Collaboration2 | 2           | 3          | ApplicationInteraction1                      |
      | Component1>Collaboration3 | 2           | 3          | ApplicationInteraction1                      |
      | Component4>Collaboration1 | 2           | 3          | ApplicationInteraction1                      |
      | Component4>Collaboration2 | 2           | 3          | ApplicationInteraction1                      |
      | Component4>Collaboration3 | 2           | 3          | ApplicationInteraction1                      |

  @TC139
  Scenario: Replacing a widget's stereotype forces a mismatch empty-state when filter stereotype no longer matches

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME = '7 Levels')
AND stereotype = 'ArchiMate_ApplicationInterface'
		"""
    And  User click "Add new level" button
    And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1 OR level2.connendid2 = level1.objectid1) AND level2.objectid2 <> level1.objectid1
		"""
    And  Enter the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'Association' WHERE o.stereotype =
'ArchiMate_ApplicationCollaboration'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationInterface,ArchiMate_ApplicationCollaboration"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  Update the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'Association' WHERE o.stereotype =
'TEA_Project'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationInterface,TEA_Project"

  @TC-MPDF-N030
  Scenario: Verify that when a user opens a public share URL and logs in the applied filters and filtered data are visible

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationComponent1"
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
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"
    Then Applied filter chip 1 should display "Name Equals ApplicationComponent1"
    Then Nested chart render based on following
      | parentPath            | parentLevel | childLevel | children                                            |
      | ApplicationComponent1 | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3 |

  @TC-MPDF-N031
  Scenario: Verify that a private share link with OCA enabled shows the recipient the filtered view

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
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
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationComponent"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationComponent1"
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
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"
    Then Applied filter chip 1 should display "Name Equals ApplicationComponent1"
    Then Nested chart render based on following
      | parentPath            | parentLevel | childLevel | children                                            |
      | ApplicationComponent1 | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3 |

  @TC-MPDF-DV035
  Scenario: Verify that for a Nested Pie with different stereotypes per level, the filter applies on the matching-stereotype level and the rings render correctly

    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		SELECT object_id AS objectid1, NAME AS displayname1, ea_guid AS classguid, object_type AS basetype1, stereotype AS stereotype1, NAME AS
displaylabel, '' AS connstartid1, '' AS connendid1 FROM t_object WHERE package_id IN (SELECT package_id FROM t_package WHERE NAME =
'Multi Level Data') AND stereotype = 'ArchiMate_ApplicationComponent'

		"""
    And  User click "Add new level" button
    And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1 OR level2.connendid2 = level1.objectid1) AND level2.objectid2 <> level1.objectid1
		"""
    And  Enter the query level "2"
		"""
		SELECT DISTINCT o.object_id AS objectid2, o.NAME AS displayname2, o.ea_guid AS classguid, o.object_type AS basetype2, o.stereotype AS
stereotype2, o.NAME AS displaylabel, c.start_object_id AS connstartid2, c.end_object_id AS connendid2 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype =
'ArchiMate_ApplicationCollaboration'
		"""
    And  User click "Add new level" button
    And  enter the link condition for level "3"
		"""
		(level3.connstartid3 = level2.objectid2 OR level3.connendid3 = level2.objectid2) AND level3.objectid3 <> level2.objectid2
		"""
    And  Enter the query level "3"
		"""
		SELECT DISTINCT o.object_id AS objectid3, o.NAME AS displayname3, o.ea_guid AS classguid, o.object_type AS basetype3, o.stereotype AS
stereotype3, o.NAME AS displaylabel, c.start_object_id AS connstartid3, c.end_object_id AS connendid3 FROM t_object o INNER JOIN t_connector c
ON ( c.start_object_id = o.object_id OR c.end_object_id = o.object_id ) AND c.connector_type = 'controlflow' WHERE o.stereotype =
'ArchiMate_ApplicationInteraction'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Collaboration1"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath                | parentLevel | childLevel | children                                        |
      | Component1                | 1           | 2          | Collaboration1                                  |
      | Component2                | 1           | 2          |                                                 |
      | Component3                | 1           | 2          |                                                 |
      | Component4                | 1           | 2          | Collaboration1                                  |
      | Component1>Collaboration1 | 2           | 3          | ApplicationInteraction1,ApplicationInteraction2 |
      | Component4>Collaboration1 | 2           | 3          | ApplicationInteraction1,ApplicationInteraction2 |


