#Author: kirankumar

@Charts
Feature: Nested Pie chart widget TestCases

  Background:
    Given Login as "Admin"

  @tag1
  Scenario: TC01 Check if the Source Selection panel enables when the Chart is chose

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    Then Source selection panel should be appeared in window "TC01 Check if the Source Selection panel enables when the Chart is choosed"

  @tag2
  Scenario: TC02 Check if the Select All Levels toggle is ON by default

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    Then select all level check box should be checked "TC02 Check if the Select All Levels toggle is ON by default"

  @tag3
  Scenario: TC03 Check if the Packages under the Choose packages are from the Sections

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
    And  User choose "Nested Pie" chart type
    Then Package in source section is based on sections "TC03 Check if the Packages under the Choose packages are from the Sections"

  @tag4
  Scenario: TC05 Check if the Parent packages get disabled when a Children package is choosed under Select All Levels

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
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Hyperlinks" from source selection
    Then Parent package should be disabled when child package checked "Enterprise Architecture Model" "TC05 Check if the Parent packages get disabled when a Children package is chose under Select All Levels"

  @tag5
  Scenario: TC06 Check if all level childrens below the selected package get selected when a package is selected under Select All Levels On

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
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User expand the "Application Repository"
    And  User select "ApplicationComponents" from source selection
    And  User expand the "Customer Management"
    Then Validate the child elements and packages should be selected "ApplicationComponents" "TC06 Check if all level children below the selected package get selected when a package is selected under Select All Levels On"

  @tag6
  Scenario: TC07 Check if the Children packages are not selected when a package is chose under Select All Levels Off mode

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate the child elements should be selected "LifeCycleRoadMap" "TC07 Check if the Children packages are not selected when a package is chose under Select All Levels Off mode"

  @tag7
  Scenario: TC08 Check if the Selected Packages are added to the selected source section below the Choose Package section

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate selected package should be added in selected source "LifeCycleRoadMap" "TC08 Check if the Selected Packages are added to the selected source section below the Choose Package section"

  @tag8
  Scenario: TC09 Check if the user is able to remove the chose package through selected source

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    Then Validate user should able to remove selected package in selected source "Charts1" "TC09 Check if the user is able to remove the chose package through selected source"

  @tag9
  Scenario: TC10 Check if the MDG Based Report toggle is ON by default

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    Then Validate MDG based report toggle button should be ON state "TC10 Check if the MDG Based Report toggle is ON by default"

  @tag10
  Scenario: TC11 Check if the Levels configuration panel get enabled when a package is chose

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    Then Validate designer configuration panel should enable after chose package in source selection "TC11 Check if the Levels configuration panel get enabled when a package is chose"

  @tag11
  Scenario: TC12 Check if the user is not able to process to the next step without choosing any package

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    Then Validate user should not able to do next without chose package "TC12 Check if the user is not able to process to the next step without choosing any package"

  @tag12
  Scenario: TC13 Check if the Level 1 Filter by Type Or Stereotype show the types from Selected package alone

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    Then Validate type and stereotype dropdown should shown list based on chosen package "TC13 Check if the Level 1 Filter by Type Or Stereotype show the types from Selected package alone"

  @tag13
  Scenario: TC14 Check if the MDG Technology of the stereotype is shown when the Fully Qualified Name  toggle is ON

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User "ON" fully qualified name level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    Then dropdown should display following values:
      | Prolaborate::Module   |
      | UML::Package          |
      | Prolaborate::ProlTask |

  @tag14
  Scenario: TC16 Check if the user is able to quickly find the Type or Stereotype from the search in the drop-down

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    Then Validate user should able to find type and stereotype from dropdown by search "TC16 Check if the user is able to quickly find the Type or Stereotype from the search in the drop-down"

  @tag15
  Scenario: TC17 Check if the Tagged Values list in the Filter By Property lists all the tagged values from the Type or Stereotype chose

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User select "Charts2" from source selection
    Then Validate tagged values in filter by property should shown based on type or stereotype  "TC17 Check if the Tagged Values list in the Filter By Property lists all the tagged values from the Type or Stereotype choosed"

  @tag16
  Scenario: TC18 Check if the Basic Property in the Filter by Property  lists default values from all type of stereotypes or Types

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User select "Charts2" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 1
    Then Validate basic properties should shown default all properties "TC18 Check if the Basic Property in the Filter by Property  lists default values from all type of stereotypes or Types"

  @tag17
  Scenario: TC19 Check if the User is able to type and Search the Tagged Value in the Filter By Property

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User select "Charts2" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    Then Validate user should able to search in tagged values dropdown field  "TC19 Check if the User is able to type and Search the Tagged Value in the Filter By Property"

  @tag18
  Scenario: TC20 Check if the User is allowed to choose only one Tagged Value or Basic Property

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    Then Validate user should able to select only one tagged values or basic property dropdown field in filter by property "TC20 Check if the User is allowed to choose only one Tagged Value or Basic Property"

  @tag19
  Scenario: TC22 Check if the user able to apply multiple Filter Values to the property chose in the Filter By Property

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 1
    And  User select from dropdown "demo"
    And  User enter filter value for filter by property level 1 "1"
    And  User do keyboard action "ENTER"
    And  User enter filter value for filter by property level 1 "2"
    And  User do keyboard action "ENTER"
    Then Validate user should able to entered multiple values in filter value field "TC22 Check if the user able to apply multiple Filter Values to the property chose in the Filter By Property"

  @tag20
  Scenario: TC23 Check if the Filter By Property is enabled and Filter Values filed is disabled when the Property is removed

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    Then Validate filter values field should be disabled when remove filter by property "TC23 Check if the Filter By Property is enabled and Filter Values filed is disabled when the Property is removed"

  @tag21
  Scenario: TC24 Check if the Group Level by field has Tagged Values based on the stereotypes choosed in the Filter

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Class"
    #close type drop-down
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Chart"
    #close Stereotype drop-down
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User open "Group Level by" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    And  User open "Group Level by" dropdown 2 in designer configuration level 1
    Then Validate tagged values value drop down shown based on stereotype "TC24 Check if the Group Level by field has Tagged Values based on the stereotypes choosed in the Filter"

  @tag22
  Scenario: TC25 Check if the default list of items shown in the Basic Property of  Group Level 1  by

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Class"
    #close type drop-down
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Chart"
    #close Stereotype drop-down
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User open "Group Level by" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Basic Properties"
    And  User open "Group Level by" dropdown 2 in designer configuration level 1
    Then Validate basic properties should shown default all properties "TC25 Check if the default list of items shown in the Basic Property of  Group Level 1  by"

  @tag23
  Scenario: TC26 Check if the Color Code Sections based on field shows the Tagged Values based on the Stereotype choosed in the Filter

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Class"
    #close type drop-down
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Chart"
    #close Stereotype drop-down
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User open "Color-code pie based on" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    And  User open "Color-code pie based on" dropdown 2 in designer configuration level 1
    Then Validate tagged values value drop down shown based on stereotype "TC26 Check if the Color Code Sections based on field shows the Tagged Values based on the Stereotype choosed in the Filter"

  @tag24
  Scenario: TC27 Check if the default list of items shown in the Basic Property of Color Code sections based on

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Class"
    #close type drop-down
    And  User open "Type" dropdown 1 in designer configuration level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Chart"
    #close Stereotype drop-down
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User open "Color-code pie based on" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Basic Properties"
    And  User open "Color-code pie based on" dropdown 2 in designer configuration level 1
    Then Validate basic properties should shown default all properties "TC27 Check if the default list of items shown in the Basic Property of Color Code sections based on"

  @tag25
  Scenario: TC28 Check if the Display Label is by default selected with Basic Property Name

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    Then Validate display label default basic properties and name should be selected in field "TC28 Check if the Display Label is by default selected with Basic Property Name"

  @tag26
  Scenario: TC29 Check if the user is able to choose the Tagged value in the display lable

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User open "Display Label *" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    And  User open "Display Label *" dropdown 2 in designer configuration level 1
    And  User select from dropdown "demo"
    Then Validate display label fields should shown selected values "Tagged Values" "demo" "TC29 Check if the user is able to choose the Tagged value in the display label"

  @tag27
  Scenario: TC30 Check if the user is able to choose only one Property in the Display label

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    Then Validate user should able to select only one tagged values or basic property dropdown field in display label field "TC30 Check if the user is able to choose only one Property in the Display label"

  @tag28
  Scenario: TC31 Check if the level 2 get enabled only when the property choosed in Display label of existing level

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    Then Validate user should not able add another level without display label select "TC31 Check if the level 2 get enabled only when the property choosed in Display lable of existing level"

  @tag29
  Scenario: TC32 Check if the Connector Direction in the level_2 is set to Both by default

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts2" from source selection
    And  User click "Add Level 2" button
    Then Validate connector direction in level two by default Both "TC32 Check if the Connector Direction in the level_2 is set to Both by default"

  @tag30
  Scenario: TC34 Check if the level 2 doesn't get reset if the display label is changed or removed

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Application Domains" from source selection
    And  User click "Add Level 2" button
    And  User open "Type" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Association"
    And  User open "Type" dropdown 1 in designer configuration level 2
    Then Validate level two should not get reset when remove display label in level one "TC34 Check if the level 2 doesn't get reset if the display label is changed or removed"

  @tag31
  Scenario: TC35 Check if the  levels 2 doesn't get reset if the value is removed or changed Color Code Section based on

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Application Domains" from source selection
    And  User open "Color-code pie based on" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Basic Properties"
    And  User open "Color-code pie based on" dropdown 2 in designer configuration level 1
    And  User select from dropdown "Status"
    And  User click "Add Level 2" button
    And  User open "Type" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Association"
    And  User open "Type" dropdown 1 in designer configuration level 2
    Then Validate level two should not get reset when remove color code section in level one "TC35 Check if the  levels 2 doesn't get reset if the value is removed or changed Color Code Section based on"

  @tag32
  Scenario: TC36 Check if the MDG technology of the connector stereotype is shown when the fully qualified name toggle is ON

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Application Domains" from source selection
    And  User click "Add Level 2" button
    And  User "ON" fully qualified name level 2
    And  User open "Stereotype" dropdown 1 in designer configuration level 2
    Then Validate connector stereotype dropdown should be shown MDG technology based names "TC36 Check if the MDG technology of the connector stereotype is shown when the fully qualified name toggle is ON"

  @tag33
  Scenario: TC38 Check if the user is not allowed to go to the Step 2 when the Display label is not given any Value in level 2

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Nested Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Application Domains" from source selection
    And  User click "Add Level 2" button
    And  User "ON" fully qualified name level 2
    And  User open "Type" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Association"
    And  User open "Type" dropdown 1 in designer configuration level 2
    Then Validate user should not able next step without display label select in level two "TC38 Check if the user is not allowed to go to the Step 2 when the Display label is not given any Value in level 2"

