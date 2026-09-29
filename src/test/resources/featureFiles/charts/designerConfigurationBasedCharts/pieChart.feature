#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model)
@Charts
Feature: Pie chart widget TestCases

  Background:
    Given Login as "Admin"

  @tag1
  Scenario: TC01 Check if we can create the chart using the Type alone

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Component                     |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        | true                          |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag2
  Scenario: TC02 Check if we can create the chart using the stereotype alone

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | Module                        |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag3
  Scenario: TC03 Check if we can create the chart using the Type and stereotype of the element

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Component,Requirement         |
      | Specify Stereotype          | Module                        |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag4
  Scenario: TC04 Check if we can create the chart using the IN filter condition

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Requirement                   |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     | Basic Properties              |
      | Property Search             | Name                          |
      | Condition                   |                               |
      | Filter Value(s)             | ProlTask2                     |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask2"

  @tag5
  Scenario: TC05 Check if we can create the chart using NOT IN filter condition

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Requirement                   |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     | Basic Properties              |
      | Property Search             | Name                          |
      | Condition                   | NOT IN                        |
      | Filter Value(s)             | ProlTask2                     |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask1"

  @tag6
  Scenario: TC06 Check if we can create the chart using incorrect value in the Filter IN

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Requirement                   |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     | Basic Properties              |
      | Property Search             | Name                          |
      | Condition                   |                               |
      | Filter Value(s)             | test                          |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart "Widget1" should display no data message "No matching records. Try adjusting your filters."

  @tag7
  Scenario: TC07 Check if we can create the chart based on the Basic properties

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | Module                        |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Author                        |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "HP"

  @tag8
  Scenario: TC08 Check if we can create the chart using Tagged values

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     | Tagged Values                 |
      | Property Search             | demo                          |
      | Condition                   |                               |
      | Filter Value(s)             | 2                             |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask1,ProlTask2"

  @tag9
  Scenario: TC09 Check if we can create the chart using the edited query of designer configuration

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
    And  User choose "Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "demo"
    And  User enter filter value for filter by property level 0 "2"
    And  User do keyboard action "ENTER"
    #Propertie type Build Chart based on
    And  User open "Build Chart based on *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Build Chart based on *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User ON edit auto-generated query
    And  User click "Ok" in model window
    And  User click "Set Placeholder Values" button
    And  User enter placeholder value of "FilterValues" is "1"
    And  User click "Save" in model window
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Pie chart should be displayed based on edited query of designer configuration (row 200) "TC09 Check if we can create the chart using the edited query of designer configuration"

  @tag10
  Scenario: TC10 Check if the legends are render based on the tagged value we chose in Build Chart Based On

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Tagged Values                 |
      | Build Chart based on Search | demo                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart legends should be displayed based on chosen in Build Chart based on "1,2" "TC10 Check if the legends are render based on the tagged value we chose in Build Chart Based On"

  @tag11
  Scenario: TC11 Check if the legends are rendering based on the basic property we choose in Build Chart Based ON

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart legends should be displayed based on chosen in Build Chart based on "Module1,ProlTask1,ProlTask2" "TC11 Check if the legends are rendering based on the basic property we choose in Build Chart Based ON"

  @tag12
  Scenario: TC12 Check if we can create the chart using multiple stereotypes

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                |                               |
      | Specify Stereotype          | Module,ProlTask               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @tag13
  Scenario: TC13 Check if we can create the chart using multiple types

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
    And  User choose "Pie" chart type
    And  User config single level "Pie" chart

      | RootPackage                 | Enterprise Architecture Model |
      | Source Name                 | Charts1                       |
      | Specify Type                | Component,Requirement         |
      | Specify Stereotype          |                               |
      | Fully Qualified Name        |                               |
      | Filter by Property Type     |                               |
      | Property Search             |                               |
      | Condition                   |                               |
      | Filter Value(s)             |                               |
      | Build Chart based on        | Basic Properties              |
      | Build Chart based on Search | Name                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @tag14
  Scenario: TC14 Check if the chart can't be created without specifying the value in Build Chart Based On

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
    And  User choose "Pie" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User click "Next" button
    Then Chart Build Chart Based On field validation message should be shown when click next without specify "TC14 Check if the chart can't be created without specifying the value in Build Chart Based On"



