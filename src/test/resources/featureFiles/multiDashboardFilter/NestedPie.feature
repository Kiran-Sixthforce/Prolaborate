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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | Charts1                       |
      | Filter by Type                    |                               |
      | Filter by Stereotype              |                               |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           |                               |
      | Property Search                   |                               |
      | Condition                         |                               |
      | Filter Value(s)                   |                               |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User click "Next" button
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | Charts1                       |
      | Filter by Type                    |                               |
      | Filter by Stereotype              |                               |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           |                               |
      | Property Search                   |                               |
      | Condition                         |                               |
      | Filter Value(s)                   |                               |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | Charts1                       |
      | Filter by Type                    |                               |
      | Filter by Stereotype              |                               |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           |                               |
      | Property Search                   |                               |
      | Condition                         |                               |
      | Filter Value(s)                   |                               |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Edit" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Text" widget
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | 7 Levels                      |
      | Filter by Type                    |                               |
      | Filter by Stereotype              |                               |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           | Basic Properties              |
      | Property Search                   | Name                          |
      | Condition                         |                               |
      | Filter Value(s)                   | ApplicationComponent1         |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target               |
      | Choose connector Type             | ControlFlow                    |
      | Choose connector Stereotype       |                                |
      | Fully Qualified Name              |                                |
      | Filter by Type                    |                                |
      | Filter by Stereotype              | ArchiMate_ApplicationComponent |
      | Filter by Property Type           |                                |
      | Property Search                   |                                |
      | Condition                         |                                |
      | Filter Value(s)                   |                                |
      | Color-code pie based on           |                                |
      | Color-code pie based on Type Name |                                |
      | Display Label Section             | Basic Properties               |
      | Display Label Field               | Name                           |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    Then Stereotype "ArchiMate_ApplicationComponent" should be selected by default in the Filter Panel
    And  User click "Apply" button
    Then Applied filter chips should show label name
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"

  @TC013
  Scenario: Multi-level chart contributes stereotypes from all its levels

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationComponent,ArchiMate_ApplicationCollaboration"

  @TC015 @TC016 @TC017 @TC020 @TC-MPDF-N018
  Scenario: Changing the stereotype with existing filter rows opens confirmation modal

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | Charts1                       |
      | Filter by Type                    |                               |
      | Filter by Stereotype              | ProlTask                      |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           |                               |
      | Property Search                   |                               |
      | Condition                         |                               |
      | Filter Value(s)                   |                               |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model |
      | Source Name                       | Charts1                       |
      | Filter by Type                    |                               |
      | Filter by Stereotype              |                               |
      | Fully Qualified Name              |                               |
      | Filter by Property Type           |                               |
      | Property Search                   |                               |
      | Condition                         |                               |
      | Filter Value(s)                   |                               |
      | Group Level by                    |                               |
      | Group Level Search                |                               |
      | Color-code pie based on           |                               |
      | Color-code pie based on Type Name |                               |
      | Display Label Section             | Basic Properties              |
      | Display Label Field               | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "Module"
    And  User click "Apply" button
    And  User click "Edit" button
    And  Delete widget "Widget2"
    And  User click "Delete" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ProlTask"

  @TC039
  Scenario: Integer Range accepts Min equal to Max as single-point match

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
		select
Object_ID as objectid1,
Name as displayname1,
ea_guid as classguid,
Object_Type as basetype1,
Stereotype as stereotype1,
Name as displaylabel,
'' as connstartid1,
'' as connendid1
from t_object
where package_id in (
select package_id
from t_package
where Name='Multi Level Data'
)
and Stereotype = 'ArchiMate_ApplicationComponent'

		"""
    And  User click "Add new level" button
    And  enter the link condition for level "2"
		"""
		(level2.connstartid2 = level1.objectid1
OR level2.connendid2 = level1.objectid1)
AND level2.objectid2 <> level1.objectid1
		"""
    And  Enter the query level "2"
		"""
		select distinct
o.Object_ID as objectid2,
o.Name as displayname2,
o.ea_guid as classguid,
o.Object_Type as basetype2,
o.Stereotype as stereotype2,
o.Name as displaylabel,
c.Start_Object_ID as connstartid2,
c.End_Object_ID as connendid2
from t_object o
inner join t_connector c
on c.Start_Object_ID = o.Object_ID
or c.End_Object_ID = o.Object_ID
where o.Stereotype = 'ArchiMate_ApplicationInteraction'

		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC086
  Scenario: Filter on L1 stereotype targets only the L1 level of a Landscape chart

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | Multi Level Data                           |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Both                               |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User configures Level 3 filter with:
      | Choose connector direction        | Both                             |
      | Choose connector Type             | ControlFlow                      |
      | Choose connector Stereotype       |                                  |
      | Fully Qualified Name              |                                  |
      | Filter by Type                    |                                  |
      | Filter by Stereotype              | ArchiMate_ApplicationInteraction |
      | Filter by Property Type           |                                  |
      | Property Search                   |                                  |
      | Condition                         |                                  |
      | Filter Value(s)                   |                                  |
      | Color-code pie based on           |                                  |
      | Color-code pie based on Type Name |                                  |
      | Display Label Section             | Basic Properties                 |
      | Display Label Field               | Name                             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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
			| Component2>Collaboration4 | 2           | 3          | -                                            |
			| Component3>Collaboration4 | 2           | 3          | -                                            |
			| Component4>Collaboration1 | 2           | 3          | ApplicationInteraction1                      |
			| Component4>Collaboration2 | 2           | 3          | ApplicationInteraction1                      |
			| Component4>Collaboration3 | 2           | 3          | ApplicationInteraction1                      |

  @TC139
  Scenario: Replacing a widget's stereotype forces a mismatch empty-state when filter stereotype no longer matches

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationInterface |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Both                               |
      | Choose connector Type             | Association                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationInterface,ArchiMate_ApplicationCollaboration"
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User unselect from dropdown "ArchiMate_ApplicationCollaboration"
    And  User select from dropdown "TEA_Project"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    Then Dropdown should shown "ArchiMate_ApplicationInterface,TEA_Project"

  @TC-MPDF-N030
  Scenario: Verify that when a user opens a public share URL and logs in the applied filters and filtered data are visible

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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
    And  User click "CopyIcon" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"
    Then Applied filter chip 1 should display "Name Equals ApplicationComponent1"
    Then Nested chart render based on following
      | parentPath            | parentLevel | childLevel | children                                            |
      | ApplicationComponent1 | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3 |

  @TC-MPDF-N031
  Scenario: Verify that a private share link with OCA enabled shows the recipient the filtered view

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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
    And  User click "CopyIcon" icon
    And  Sign out the user
    And  Get copy url link
    Then Applied filter chips should show stereotype "Stereotype: ArchiMate_ApplicationComponent"
    Then Applied filter chip 1 should display "Name Equals ApplicationComponent1"
    Then Nested chart render based on following
      | parentPath            | parentLevel | childLevel | children                                            |
      | ApplicationComponent1 | 1           | 2          | ApplicationCollaboration2,ApplicationCollaboration3 |

  @TC-MPDF-DV035
  Scenario: Verify that for a Nested Pie with different stereotypes per level, the filter applies on the matching-stereotype level and the rings render correctly

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | Multi Level Data                           |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Both                               |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User configures Level 3 filter with:
      | Choose connector direction        | Both                             |
      | Choose connector Type             | ControlFlow                      |
      | Choose connector Stereotype       |                                  |
      | Fully Qualified Name              |                                  |
      | Filter by Type                    |                                  |
      | Filter by Stereotype              | ArchiMate_ApplicationInteraction |
      | Filter by Property Type           |                                  |
      | Property Search                   |                                  |
      | Condition                         |                                  |
      | Filter Value(s)                   |                                  |
      | Color-code pie based on           |                                  |
      | Color-code pie based on Type Name |                                  |
      | Display Label Section             | Basic Properties                 |
      | Display Label Field               | Name                             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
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





		#The Features added by saravanan as follows

  @TC363 @TC364
  Scenario: After applying the 'Author' property in Filter 1  blocks, verify that the chart is rendered using the 'Author' property
  After Edit the Filters , check if the Charts  is Render with Edited Datas

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Author"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "Kesavan"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath            | level | children                                            |
      | ApplicationComponent1 | 2     | ApplicationCollaboration2,ApplicationCollaboration3 |
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "ApplicationCollaboration4"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children                  |
      | ApplicationComponent1  | 2     |                           |
      | ApplicationComponent10 | 2     |                           |
      | ApplicationComponent11 | 2     |                           |
      | ApplicationComponent12 | 2     |                           |
      | ApplicationComponent13 | 2     |                           |
      | ApplicationComponent14 | 2     |                           |
      | ApplicationComponent2  | 2     | ApplicationCollaboration4 |
      | ApplicationComponent3  | 2     |                           |
      | ApplicationComponent4  | 2     |                           |
      | ApplicationComponent5  | 2     |                           |
      | ApplicationComponent6  | 2     |                           |
      | ApplicationComponent7  | 2     |                           |
      | ApplicationComponent8  | 2     |                           |
      | ApplicationComponent9  | 2     |                           |


  @TC366 @TC367
  Scenario: After applying the 'Enum' property in Filter 1  blocks, verify that the chart is rendered using the 'Enum' property
  After Edit the Filters , check if the Charts  is Render with Edited Datas

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "demo"
    And  Select a Condition "Includes"
    And  Enter the Filter Value in add filter model window "5"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath            | level | children                  |
      | ApplicationComponent4 | 2     | ApplicationCollaboration5 |
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  Enter the Filter Value in add filter model window "True"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children                   |
      | ApplicationComponent1  | 2     | ApplicationCollaboration3  |
      | ApplicationComponent10 | 2     |                            |
      | ApplicationComponent11 | 2     |                            |
      | ApplicationComponent12 | 2     |                            |
      | ApplicationComponent13 | 2     |                            |
      | ApplicationComponent14 | 2     |                            |
      | ApplicationComponent2  | 2     |                            |
      | ApplicationComponent3  | 2     |                            |
      | ApplicationComponent4  | 2     | ApplicationCollaboration5  |
      | ApplicationComponent5  | 2     |                            |
      | ApplicationComponent6  | 2     |                            |
      | ApplicationComponent7  | 2     |                            |
      | ApplicationComponent8  | 2     | ApplicationCollaboration10 |
      | ApplicationComponent9  | 2     |                            |


  @TC369 @TC370
  Scenario: After applying the 'Boolean' property in Filter 1  blocks, verify that the chart is rendered using the 'Boolean' property
  After Edit the Filters , check if the Charts  is Render with Edited Datas

    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  Enter the Filter Value in add filter model window "True"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children                   |
      | ApplicationComponent1  | 2     | ApplicationCollaboration3  |
      | ApplicationComponent10 | 2     |                            |
      | ApplicationComponent11 | 2     |                            |
      | ApplicationComponent12 | 2     |                            |
      | ApplicationComponent13 | 2     |                            |
      | ApplicationComponent14 | 2     |                            |
      | ApplicationComponent2  | 2     |                            |
      | ApplicationComponent3  | 2     |                            |
      | ApplicationComponent4  | 2     | ApplicationCollaboration5  |
      | ApplicationComponent5  | 2     |                            |
      | ApplicationComponent6  | 2     |                            |
      | ApplicationComponent7  | 2     |                            |
      | ApplicationComponent8  | 2     | ApplicationCollaboration10 |
      | ApplicationComponent9  | 2     |                            |
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "17/Jun/2026"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children |
      | ApplicationComponent1  | 2     |          |
      | ApplicationComponent10 | 2     |          |
      | ApplicationComponent11 | 2     |          |
      | ApplicationComponent12 | 2     |          |
      | ApplicationComponent13 | 2     |          |
      | ApplicationComponent14 | 2     |          |
      | ApplicationComponent2  | 2     |          |
      | ApplicationComponent3  | 2     |          |
      | ApplicationComponent4  | 2     |          |
      | ApplicationComponent5  | 2     |          |
      | ApplicationComponent6  | 2     |          |
      | ApplicationComponent7  | 2     |          |
      | ApplicationComponent8  | 2     |          |
      | ApplicationComponent9  | 2     |          |


  @TC372 @TC373
  Scenario: After applying the 'Date' property in Filter 1  blocks, verify that the chart is rendered using the 'Date' property
  After Edit the Filters , check if the Charts  is Render with Edited Datas
    And  User click on "Charts" widget
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model              |
      | Source Name                       | 7 Levels                                   |
      | Filter by Type                    |                                            |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name              | true                                       |
      | Filter by Property Type           |                                            |
      | Property Search                   |                                            |
      | Condition                         |                                            |
      | Filter Value(s)                   |                                            |
      | Group Level by                    |                                            |
      | Group Level Search                |                                            |
      | Color-code pie based on           |                                            |
      | Color-code pie based on Type Name |                                            |
      | Display Label Section             | Basic Properties                           |
      | Display Label Field               | Name                                       |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Source To Target                   |
      | Choose connector Type             | ControlFlow                        |
      | Choose connector Stereotype       |                                    |
      | Fully Qualified Name              |                                    |
      | Filter by Type                    |                                    |
      | Filter by Stereotype              | ArchiMate_ApplicationCollaboration |
      | Filter by Property Type           |                                    |
      | Property Search                   |                                    |
      | Condition                         |                                    |
      | Filter Value(s)                   |                                    |
      | Color-code pie based on           |                                    |
      | Color-code pie based on Type Name |                                    |
      | Display Label Section             | Basic Properties                   |
      | Display Label Field               | Name                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
		And  User wait for widget fully loaded
		And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "ArchiMate_ApplicationCollaboration"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Date"
    And  Select a Condition "Before"
    And  Select a From Date "22/Jun/2026"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children |
      | ApplicationComponent1  | 2     |          |
      | ApplicationComponent10 | 2     |          |
      | ApplicationComponent11 | 2     |          |
      | ApplicationComponent12 | 2     |          |
      | ApplicationComponent13 | 2     |          |
      | ApplicationComponent14 | 2     |          |
      | ApplicationComponent2  | 2     |          |
      | ApplicationComponent3  | 2     |          |
      | ApplicationComponent4  | 2     |          |
      | ApplicationComponent5  | 2     |          |
      | ApplicationComponent6  | 2     |          |
      | ApplicationComponent7  | 2     |          |
      | ApplicationComponent8  | 2     |          |
      | ApplicationComponent9  | 2     |          |
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "boolean"
    And  Select a Condition "Includes"
    And  Enter the Filter Value in add filter model window "True"
    And  User click "Apply" button
    Then Nested chart render based on following
      | parentPath             | level | children                   |
      | ApplicationComponent1  | 2     | ApplicationCollaboration3  |
      | ApplicationComponent10 | 2     |                            |
      | ApplicationComponent11 | 2     |                            |
      | ApplicationComponent12 | 2     |                            |
      | ApplicationComponent13 | 2     |                            |
      | ApplicationComponent14 | 2     |                            |
      | ApplicationComponent2  | 2     |                            |
      | ApplicationComponent3  | 2     |                            |
      | ApplicationComponent4  | 2     | ApplicationCollaboration5  |
      | ApplicationComponent5  | 2     |                            |
      | ApplicationComponent6  | 2     |                            |
      | ApplicationComponent7  | 2     |                            |
      | ApplicationComponent8  | 2     | ApplicationCollaboration10 |
      | ApplicationComponent9  | 2     |                            |

