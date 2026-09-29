#Author: kirankumar
@Charts
Feature: Designer Configuration Of Chart Widget TestCases

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: Check if the designer configuration page appears when we choose the chart type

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
    Then Designer configuration page should be displayed

  @TC02
  Scenario: Check if the Source selection loads the package based on the sections

    When User open repository
    And  User click on burger menu
    And  User click on the "Sections" option under Repository Configuration
    And  Note the packages under the sections
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User select "Enterprise Architecture Model" from source selection
    Then All packages should be shown based on section in source selection "TC02 Check if the Source selection loads the package based on the sections"

  @TC03
  Scenario: Check if the Select All Levels option is enabled by default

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
    Then Select all levels check-box should be checked all type of charts "TC03 Check if the Select All Levels option is enabled by default"

  @TC04
  Scenario: Check if we can see elements in the source selection browser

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts1"
    Then Elements should be shown in under expanded package "TC04 Check if we can see elements in the source selection browser"

  @TC05
  Scenario: Check if the diagrams are not shown the project browser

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User expand the "New wlemen"
    Then Diagram should not be shown in under expanded package "TC04 Check if we can see elements in the source selection browser"

  @TC06
  Scenario: Check if the Designer configuration is disabled when no packages/elements chose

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
    Then Designer configuration section should be disable state for all chart types "TC06 Check if the Designer configuration is disabled when no packages/elements chose"

  @TC07
  Scenario: Check if the Package is selected recursively, Package and its children element types are shown in Specify Type list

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Activity  |
      | Class     |
      | Component |
      | Package   |

  @TC08
  Scenario: Check if the Package is selected non recursively, Package and its child elements type is shown in Specify Type list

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Class   |
      | Package |

  @TC09
  Scenario: Check if the selected package is removed, the respective element types are not shown in Specify Type list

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Local test package" from source selection
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    Then Type drop-down should be shown based on selected two package with recursively
    #Unselected the package
    And  User select "Local test package" from source selection

    And  User open "Type" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Component   |
      | Package     |
      | Requirement |

  @TC10
  Scenario: Check if the Package is selected recursively, Package and its children element types are shown in Specify Stereotype list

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Activity              |
      | Class                 |
      | ArchiMate_WorkPackage |
      | ArchiMate_WorkPackage |
      | component             |
      | Package               |

  @TC11
  Scenario: Check if the Package is selected non recursively, Package and its children element types are shown in Specify Stereotype list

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Class                 |
      | ArchiMate_WorkPackage |
      | ArchiMate_WorkPackage |
      | Package               |

  @TC12
  Scenario: Check if the selected package is removed, the respective element/package  types are not shown in Specify Stereotype list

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Local test package" from source selection
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Activity                |
      | Activity                |
      | Activity                |
      | BPELProcess             |
      | BPELProcess             |
      | Actor                   |
      | ArchiMate_BusinessActor |
      | ArchiMate_BusinessActor |
      | Module                  |
      | Package                 |
      | ProlRequirement         |
      | ProlTask                |
    And  User select "Local test package" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Module   |
      | Package  |
      | ProlTask |

  @TC13
  Scenario: Check if we can select multiple object Types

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select from dropdown "Requirement"
    Then "Type" field should display following values:
      | Component   |
      | Requirement |

  @TC14
  Scenario: Check if we can remove the object types which got selected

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select from dropdown "Requirement"
    And  User remove from "Type" dropdown field "Requirement"
    Then Removed type should not be shown in type field  "TC14 Check if we can remove the object types which got selected"

  @TC15
  Scenario: Check if the stereotypes can be selected without even selecting the Object Types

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    Then "Stereotype" field should display following values:
      | Module |


  @TC16
  Scenario: Check if we can select multiple stereotypes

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    And  User select from dropdown "ProlTask"
    Then "Stereotype" field should display following values:
      | Module   |
      | ProlTask |

  @TC17
  Scenario: Check if the stereotypes are loaded based on the types we choose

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
    And  User choose "Column" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    #closing purpose
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Module |

  @TC18
  Scenario: Check if the Basic Properties loads all the attributes of the artifact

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts1"
    And  User select "Module1" from source selection
    Then Validate all basic properties in designer configuration loads all the attributes of the selected artifact "TC18 Check if the Basic Properties loads all the attributes of the artifact"

  @TC19
  Scenario: Check if the tagged values are loaded based on the Type we choose in the Specify Type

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Class"
    And  User open "Type" dropdown 1 in designer configuration level 0
    Then Validate all Tagged Values in designer configuration loads based on selected type "TC19 Check if the tagged values are loaded based on the Type we choose in the Specify Type"

  @TC20
  Scenario: Check if the Tagged values are loaded based on the stereotype we choose in Specify stereotype field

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Chart"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then Validate all Tagged Values in designer configuration loads based on selected Stereotype "TC20 Check if the Tagged values are loaded based on the stereotype we choose in Specify stereotype field"

  @TC21
  Scenario: Check if the tagged values are loaded based on the stereotype we specify even when there is multiple Type we specify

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Activity"
    And  User select from dropdown "Class"
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Chart"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then Validate all Tagged Values in designer configuration loads based on selected Stereotype "TC21 Check if the tagged values are loaded based on the stereotype we specify even when there is multiple Type we specify"

  @TC22
  Scenario: Check if we click on Skip to Query moves us to the query configuration tab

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
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    Then Query Configuration page should be appeared "TC22 Check if we click on Skip to Query moves us to the query configuration tab"

  @TC23
  Scenario: Check if the query configuration tab doesn't show any queries even the designer is configured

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Skip to Query" button
    Then Query entry field should be empty

  @TC24
  Scenario: Check if the MDG Based Report is by default ON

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
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    Then "true" toggle should be "ON"

  @TC25
  Scenario: Check if the warning message appears in a modal dialog when we uncheck the selected package after dsigner configured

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Activity"
    And  User select "Charts2" from source selection
    Then Designer configuration modal dialog should be appeared "TC25 Check if the warning message appears in a modal dialog when we uncheck the selected package after designer configured"

  @TC26
  Scenario: Check if the warning message appears in a modal dialog when we select another package/element after designer is  configured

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Activity"
    And  User select "Charts1" from source selection
    Then Designer configuration modal dialog should be appeared "TC26 Check if the warning message appears in a modal dialog when we select another package/element after designer is  configured"

  @TC27
  Scenario: Check if we can retain the selected data in designer configuration when click on Retain in warning message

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select "Charts2" from source selection
    And  User click "Retain" in model window
    Then Designer configuration selected data should be retain "TC27 Check if we can retain the selected data in designer configuration when click on Retain in warning message"

  @TC28
  Scenario: Check if the selected data in the designer get reset when we click on Reset in waring message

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select "Charts2" from source selection
    And  User click "Reset" in model window
    Then Designer configuration selected data should be rested "TC28 Check if the selected data in the designer get reset when we click on Reset in waring message"

  @TC29
  Scenario: Check if the selected data get cleared when we uncheck selected package and click on Retain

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select "Charts1" from source selection
    And  User click "Retain" in model window
    Then Source selection selected data should be unchecked "TC29 Check if the selected data get cleared when we uncheck selected package and click on Retain"

  @TC30
  Scenario: Check if the warning message appears when we individually remove the packages from selected source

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Activity"
    And  User remove artifact from selected source "Charts2"
    Then Designer configuration modal dialog should be appeared "TC30 Check if the warning message appears when we individually remove the packages from selected source"

  @TC31
  Scenario: Check if the query get generated when we configure the designer and go to the query tab by clicking Next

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    Then Query entry field should not be empty

  @TC32
  Scenario: Check if the query fields are grayed out when it is generated by designer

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    Then Query entry field should be disabled state "TC32 Check if the query fields are grayed out when it is generated by designer"

  @TC33
  Scenario: Check if the Edit auto-generated query toggle is OFF by default when we come from designer to query tab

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    Then "chartEditAutoGeneratedQuery" toggle should be "OFF"

  @TC34 @TC35 @TC39
  Scenario: Check if the query fields get editable when the Edit auto-generated query option is ON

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User ON edit auto-generated query
    Then Configuration note should be shown in bottom of the query configuration window "TC35 Check if the note appears in the bottom the query tab when Edit auto-generated query toggle is ON"
    Then Edit auto generated query confirmation dialog window should be displayed "TC39 Check if the confirmation popup appears when click on Edit auto-generated query toggle enable"
    Then Query entry field should be editable "TC34 Check if the query fields get editable when the Edit auto-generated query option is ON"

  @TC36
  Scenario: Check if the designer query is edited and saved, user shouldn't go to the designer configuration once the chart is saved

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User ON edit auto-generated query
    And  User click "Ok" in model window
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And  User click on chart configure icon
    Then Query Configuration page should be appeared "TC36 Check if the designer query is edited and saved, user shouldn't go to the designer configuration once the chart is saved"

  @TC37
  Scenario: Check if the Fully Qualified name toggle is enabled, the technology of the stereotype is shown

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Prolaborate::Module   |
      | UML::Package          |
      | Prolaborate::ProlTask |

  @TC38
  Scenario: Check if the Fully Qualified name toggle is saved as ON, then it should be the same after saving the chart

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User "ON" fully qualified name
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And  User click on chart configure icon
    Then "stereotypeFqName" toggle should be "ON"






