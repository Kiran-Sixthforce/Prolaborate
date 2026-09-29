#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model)
@Charts
Feature: RoadMap chart widget TestCases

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component                     |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag2
  Scenario: TC02 Check if we can create chart using multiple object Type in the configuration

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component,Requirement         |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @tag3
  Scenario: TC03 Check if we can create chart using Stereotype alone in the configuration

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              | Module                        |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag4
  Scenario: TC04 Check if we can create chart using multiple stereotype in the configuration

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              | Module,ProlTask               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @tag5
  Scenario: TC05 Check if we can create the chart using both type and stereotype in the configuration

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component,Requirement         |
      | Specify Stereotype                              | Module                        |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag6
  Scenario: TC06 Check if we can create chart by applying the Filter condition IN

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Requirement                   |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         | Basic Properties              |
      | Property Search                                 | Name                          |
      | Condition                                       |                               |
      | Filter Value(s)                                 | ProlTask2                     |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask2"

  @tag7
  Scenario: TC07 Check if we can create chart by applying the Filter Condition NOT IN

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Requirement                   |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         | Basic Properties              |
      | Property Search                                 | Name                          |
      | Condition                                       | NOT IN                        |
      | Filter Value(s)                                 | ProlTask2                     |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask1"

  @tag8
  Scenario: TC08 Check if the chart renders properly with the selected Date format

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component                     |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @tag9
  Scenario: TC09 Check if the Designer Configuration appears when click on RoadMap in Chart Type

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Road Map" chart type
    Then Designer configuration page should be shown when choose road map chart type "TC09 Check if the Designer Configuration appears when click on RoadMap in Chart Type"

  @tag10
  Scenario: TC11 Check if the user is shown proper error message on executing invalid date format which do not have results to show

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component                     |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MMM-yy                     |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed error message for invalid date format "TC11 Check if the user is shown proper error message on executing invalid date format which do not have results to show"

  @tag11
  Scenario: TC13 Check if the chart items are Group Roadmap Items By using basic property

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            | Basic Properties              |
      | Group Roadmap Items By Property Name            | Stereotype                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed based on Basic Properties chosen "TC13 Check if the chart items are Group Roadmap Items By using basic property"

  @tag12
  Scenario: TC14 Check if the chart items are Group Roadmap Items By using Tagged value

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            | Tagged Values                 |
      | Group Roadmap Items By Property Name            | demo                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed based on Tagged value chosen "TC14 Check if the chart items are Group Roadmap Items By using Tagged value"

  @tag13
  Scenario: TC16 Check if the proper message is shown when we don't use Starttime and Endtime in the field

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    And  User click "Next" button
    Then RoadMap chart date field validation message should be shown when click next without specify "TC16 Check if the proper message is shown when we do not use Starttime and Endtime in the field"

  @tag14
  Scenario: TC17 Check if the items Invalid start date value is not shown in chart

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component                     |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | demo                          |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | End Date                      |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed error message for invalid date format "TC17 Check if the items Invalid start date value is not shown in chart"

  @tag15
  Scenario: TC18 Check if the items Invalid end date value is not shown in chart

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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts1                       |
      | Specify Type                                    | Component                     |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         |                               |
      | Property Search                                 |                               |
      | Condition                                       |                               |
      | Filter Value(s)                                 |                               |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Started Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | demo                          |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed error message for invalid date format "TC17 Check if the items Invalid start date value is not shown in chart"

  @tag16
  Scenario: TC19 Check if the item with same start and end date is shown properly in chart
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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts2                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         | Basic Properties              |
      | Property Search                                 | Name                          |
      | Condition                                       |                               |
      | Filter Value(s)                                 | FMS                           |
      | Date Format                                     |                               |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Go Live Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | Sunset Date                   |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "FMS"

  @tag17
  Scenario: TC20 Check if the item with end date prior to the start date is shown in the chart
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
    And  User choose "Road Map" chart type
    And  User config single level "Road Map" chart

      | RootPackage                                     | Enterprise Architecture Model |
      | Source Name                                     | Charts2                       |
      | Specify Type                                    |                               |
      | Specify Stereotype                              |                               |
      | Fully Qualified Name                            |                               |
      | Filter by Property Type                         | Basic Properties              |
      | Property Search                                 | Name                          |
      | Condition                                       |                               |
      | Filter Value(s)                                 | CRM                           |
      | Date Format                                     | dd-MM-yyyy                    |
      | Start Date Property Type                        | Tagged Values                 |
      | Start Date Property Name                        | Go Live Date                  |
      | End Date Property Type                          | Tagged Values                 |
      | End Date Property Name                          | Sunset Date                   |
      | Color-code Roadmap items based on Property Type |                               |
      | Color-code Roadmap items based on Property Name |                               |
      | Group Roadmap Items By Property Type            |                               |
      | Group Roadmap Items By Property Name            |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then RoadMap chart should be displayed error message for end date is prior to start date "TC20 Check if the item with end date prior to the start date is shown in the chart"

  @tag18
  Scenario: TC22 Check if the dependency item with proper start and end date is shown in the chart

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts3" from source selection
#    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And User enter dependency mapping query "dependencyQuery"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then RoadMap chart should be displayed based on with dependency query "TC08 Check if the chart renders properly with the selected Date format"


