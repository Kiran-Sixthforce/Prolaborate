#Author: kirankumar
@lifeCycleRoadMap
Feature: Add Life Cycle Road Map chart TestCase

  Background:
    Given Login as "Admin"

  @TC001
  Scenario: TC001 Check if the LifeCycle RoadMap chart type is available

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
    Then User should see lifecycle roadmap in under the chart type "TC001 Check if the LifeCycle RoadMap chart type is available"

  @TC002 @TC003
  Scenario: TC002 Check if the LifeCycle RoadMap chart type is Clickable AND TC003 Check if the chart designer configuration opened when the user clicks LifeCycle RoadMap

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
    And  User choose "Lifecycle Road Map" chart type
    Then Lifecycle road map should be in selected state "TC002 Check if the  LifeCycle RoadMap chart type is  Clickable"
    Then Designer configuration page should be shown "TC003 Check if the chart designer configuration opened when the user clicks LifeCycle RoadMap"

  @TC004
  Scenario: TC004 Check if the Choose a report dropDown option is hidden when the user click LifeCycle RoadMap

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    Then Report configuration choose a report dropDown should be shown
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    Then Report configuration choose a report dropDown should be hidden "TC004 Check if the Choose a report dropDown option is hidden when the user click  LifeCycle RoadMap"

  @TC005
  Scenario: TC005 Check if the Repository Browser shown Under Source Selection when the user click  LifeCycle RoadMap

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
    And  User choose "Lifecycle Road Map" chart type
    Then Repository browser should be shown under source selection "TC005 Check if the Repository Browser shown Under Source Selection when the user click  LifeCycle RoadMap"

  @TC006
  Scenario: TC006 Check if able to select single level artifacts only when select all levels checkbox is unselected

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
    And  User choose "Lifecycle Road Map" chart type
    And  User Checked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Integration map"
    And  User expand the "TestPackage1"
    And  User expand the "d"
    And  User select "TestPackage1" from source selection
    Then Level one artifacts only should be selected for "TestPackage1"

  @TC007
  Scenario: TC007 Check if able to select all level artifacts only when select all levels checkbox is selected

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then All level artifacts should be selected for "LifeCycleRoadMap"

  @TC008
  Scenario: TC008 Check if the selected source is shown under selected source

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Selected item should be shown in selected source field "LifeCycleRoadMap" "TC008 Check if the selected source is shown under selected source"

  @TC009
  Scenario: TC009 Check if the Designer configuration field in disable state when repository browser is not choosed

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
    And  User choose "Lifecycle Road Map" chart type
    Then Designer Configuration field should be in disabled state "TC009 Check if the Designer configuration field in disable state when repository browser is not choosed"

  @TC011
  Scenario: TC011 Check if the Designer configuration status is Editable when the user select Repository browser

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Designer Configuration fields should be in enable state "TC011 Check if the Designer configuration status is Editable when the user select Repository browser"

  @TC017
  Scenario: TC017 Check if Fully Qualified Name Enable Disable option is available under Designer configuration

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Fully qualified name toggle button should be shown "TC017 Check if Fully Qualified Name Enable Disable option is available under Designer configuration"

  @TC18 @TC20 @TC21 @TC22
  Scenario: Validating Stereotype Dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Stereotype dropdown filed should be shown "TC020 Check if the Specify Stereotype field available under designer configuration"
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    Then Stereotype dropdown should be open "TC021 Check if Specify Stereotype Dropdown is Clickable"
    Then "Stereotype" dropdown should list
      | ApplicationCollaboration |
      | BusinessActor            |
      | BusinessRole             |
      | Capability               |
      | APM_Application          |
      | TEA_Application          |

  @TC019
  Scenario: TC019 Check if the stereotype  full  Technology  shown when the user Enable Fully Qualified name option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User "ON" fully qualified name
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    Then "Stereotype" dropdown should list
      | Re-metamodel::ApplicationCollaboration |
      | Re-metamodel::BusinessActor            |
      | Re-metamodel::BusinessRole             |
      | Re-metamodel::Capability               |
      | TEA::TEA_Application                   |
      | APM::APM_Application                   |

  @TC023
  Scenario: TC023 Check if the Stereotypes are showing based on Source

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "ApplicationElement" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    Then "Stereotype" dropdown should list
      | TEA_Application |

  @TC024 @TC025
  Scenario: TC024 Check if able to select specify stereotype and TC025 Check if able to select multiple stereotypes in Specify stereotype dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    Then Selected stereotype should be shown in specify stereotype field "TEA_Application" "TC024 Check if able to select specify stereotype"
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_Application"
    Then Selected stereotype should be shown in specify stereotype field "APM_Application" "TC025 Check if able to select multiple stereotypes in Specify stereotype dropdown"

  @TC026 @TC027 @TC028
  Scenario: Validating Filter By property Section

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_Application"
    Then Filter by property dropdown filed should be shown "TC026 Check if the  Filter By property field available"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    Then Dropdown should shown "Basic Properties,Tagged Values"
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Alias        |
      | Author       |
      | Complexity   |
      | CreatedDate  |
      | Keywords     |
      | ModifiedDate |
      | Name         |
      | Phase        |
      | Status       |
      | Stereotype   |
      | Version      |

  @TC029
  Scenario: TC029 Check if the Tagged values are shown based on stereotype when the user select Tagged Values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Active                  |
      | End Of Life             |
      | Go Live                 |
      | Plan                    |
      | Sunset                  |
      | Application Complexity  |
      | Application Type        |
      | Audience Type           |
      | Business Value          |
      | Criticality             |
      | Data Classification     |
      | Environment             |
      | Functional Fit          |
      | Hosting Type            |
      | Lifecycle               |
      | Management Strategy     |
      | Number of Users         |
      | Outlook                 |
      | Region                  |
      | Single Sign On          |
      | Technical Fit           |
      | Technology Risk         |
      | Total Cost of Ownership |
      | Vendor                  |
  #for closing purposes
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_Application"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Active                  |
      | Application Complexity  |
      | Application Type        |
      | Audience Type           |
      | Business Value          |
      | Criticality             |
      | Data Classification     |
      | Environment             |
      | Hosting Type            |
      | Functional Fit          |
      | Technical Fit           |
      | Outlook                 |
      | Lifecycle               |
      | Lifecycle in 2027       |
      | Number of Users         |
      | Management Strategy     |
      | Region                  |
      | Single Sign On          |
      | Technology Risk         |
      | Total Cost of Ownership |
      | Vendor                  |
      | Plan                    |
      | Go Live                 |
      | Sunset                  |
      | End of Life             |


  @TC030
  Scenario: TC030 Check if the tagged values are shows based on select that particular Artifact [without select stereotype ]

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement2" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Active                  |
      | Application Complexity  |
      | Application Type        |
      | Audience Type           |
      | Business Value          |
      | Criticality             |
      | Data Classification     |
      | Environment             |
      | Hosting Type            |
      | Functional Fit          |
      | Technical Fit           |
      | Outlook                 |
      | Lifecycle               |
      | Lifecycle in 2027       |
      | Number of Users         |
      | Management Strategy     |
      | Region                  |
      | Single Sign On          |
      | Technology Risk         |
      | Total Cost of Ownership |
      | Vendor                  |
      | Plan                    |
      | Go Live                 |
      | Sunset                  |
      | End of Life             |

  @TC031
  Scenario: TC031 Check if the tagged values are shows based on select all Artifact in source selection [without select stereotype]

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Active                  |
      | Application Complexity  |
      | Application Type        |
      | Audience Type           |
      | boolean                 |
      | Business Value          |
      | Criticality             |
      | Data Classification     |
      | Date                    |
      | demo                    |
      | End of Life             |
      | Environment             |
      | Functional Fit          |
      | Go Live                 |
      | Hosting Type            |
      | integer                 |
      | Lifecycle               |
      | Lifecycle in 2027       |
      | Management Strategy     |
      | memo                    |
      | Number of Users         |
      | Outlook                 |
      | Plan                    |
      | Region                  |
      | Single Sign On          |
      | String                  |
      | Sun set                 |
      | Sunset                  |
      | Technical Fit           |
      | Technology Risk         |
      | Total Cost of Ownership |
      | Vendor                  |

  @TC032
  Scenario: TC032 Check if the Condition & Filter values is editable when select Filters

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    Then The Condition field and values field should be disable state "TC032 Check if the Condition & Filter values is editable when select Filters"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Author"
    Then The Condition field and values field should be enabled state "TC032 Check if the Condition & Filter values is editable when select Filters"

  @TC035 @TC036
  Scenario: TC035 Check if user able to navigate to next page without select stereotype and TC036 Check if the validations are shown when the user try to create road map without stereotypes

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User click "Next" button
    Then Validation message should be shown in modal window footer "TC035 Check if user able to navigate to next page without select stereotype"
    Then Validation message should be shown in stereotype dropdown field "TC036 Check if the validations are shown when the user try to create road map without stereotypes"

  @TC037 @TC044
  Scenario: TC037 Check if able to create LifeCycle RoadMap with select stereotype and TC044 Check if able to create LifeCycle RoadMap with Multiple Tag Values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "ApplicationElement" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Selected stereotype based lifecycle road map chart should displayed "TC037 Check if able to create LifeCycle RoadMap with select stereotype"
    Then Chart should render based on following "testingElement1"

  @TC043
  Scenario: TC043 Check if able to create LifeCycle RoadMap with two Tag Values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessRole with two tagged values,BusinessRole1"

  @TC048
  Scenario: TC048 Check if the LifeCycle RoadMap color Rendering based on LifeCycle Group

    When User open repository
    And  User click on burger menu
    And  User click on the "Lifecycle Configurations" option under Repository Configuration
    And  User open "BusinessRole" from the "Lifecycle Configurations" table
    And  Note the tagged values color in edit lifeCycle configuration
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Color of lifeCycle road map should shown based on lifeCycle configuration "TC048 Check if the LifeCycle RoadMap color Rendering based on LifeCycle Group"

  @TC045
  Scenario: TC045 Check if able to create LifeCycle RoadMap when the user use  date format  tag value stereotype only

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Active"
    And  User enter filter value for filter by property level 1 "2023-07-01"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessRole1"

  @TC046
  Scenario: TC046 Check if able to create LifeCycle RoadMap when the user use EA tag value stereotype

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "integer"
    And  User enter filter value for filter by property level 1 "1"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessRole with two tagged values"

  @TC059
  Scenario: TC059 Check if the Chart Rendering based on Filters  by Basic Properties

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User enter filter value for filter by property level 1 "BusinessRole1"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessRole1"

  @TC061
  Scenario: TC061 Check if the end life bar shown in last tag value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then End life bar should shown in last tag value in Lifecycle road map "TC061 Check if the end life  bar shown in last tag value"

  @TC061
  Scenario: TC062 Check if able to create LifeCycle RoadMap using query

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then End life bar should shown in last tag value in Lifecycle road map "TC061 Check if the end life bar shown in last tag value"

  @TC064
  Scenario: TC064 Check if the Query is not editable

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    Then Query field should be disable state "TC064 Check if the Query is not editable"

  @TC066 @TC067
  Scenario: TC066 Check if the Legend Toggle is available and TC067 Check if the Legend is shown in rendering chart  when enable the Legend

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    Then Legend toggle option should be shown in chart settings page "TC066 Check if the Legend Toggle is available"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Legend should shown in rendering chart "TC067 Check if the Legend is shown in rendering chart  when enable the Legend"

  @TC068
  Scenario: TC068 Check if the Legend is hidden in Rendering chart when disable the legend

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Chart Legend" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Legend should not shown in rendering chart "TC068 Check if the Legend is hidden in Rendering chart when disable the legend"

  @TC072 @TC073
  Scenario: TC072 Check if the Information on Hover Toggle is available and TC073 Check if the Information is shown hover over the chart when Information on Hover enable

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    Then Information on Hover toggle option should be shown in chart settings page "TC072 Check if the Information on Hover Toggle is available"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Information should shown in rendering chart when hover the road bar "TC073 Check if the Information is shown hover over the chart when Information on Hover enable"

  @TC074
  Scenario: TC074 Check if the Information is not shown hover over the chart when Information on Hover disable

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Chart Info On Hover" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Information should not shown in rendering chart when hover the road bar

  @TC075 @TC076
  Scenario: TC075 TC076 Check if the Legend Ellipsis Toggle is available and its should be enable state by default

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    Then Legend ellipsis toggle option should be shown in chart settings page "TC075 Check if the Legend Ellipsis Toggle is available and its should be enable state by default"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Legend should shown legend ellipsis format in rendering chart when Legend ellipsis toggle is enable "TC076 Check if the Legend Ellipsis is shown in Rendering chart when enable Legend Ellipsis"

  @TC083
  Scenario: TC083 Check if the Legends Position option is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    Then Legends Position option should be shown in chart settings page "TC083 Check if the Legends Position option is available"

  @TC084 @TC085
  Scenario: TC084 check if able to select bottom option in Legend Position dropdown and TC085 check if able to select right option in Legend Position dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User open Legend Position dropdown
    And  User select from dropdown "Bottom"
    Then Legends Position option field should be shown Bottom in chart settings page "TC084 check if able to select bottom option in Legend Position dropdown"
    And  User open Legend Position dropdown
    And  User select from dropdown "Right"
    Then Legends Position option field should be shown Right in chart settings page "TC085 check if able to select right option in Legend Position dropdown"

  @TC086
  Scenario: TC086 Check if the Legends are shown in Bottom when the user select bottom option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User open Legend Position dropdown
    And  User select from dropdown "Bottom"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Legends Position should be in bottom of the lifecycle road map chart "TC086 Check if the Legends are shown in Bottom when the user select bottom option"

  @TC087
  Scenario: TC087 Check if the Legends are shown in Right when the user select right option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
#    And User open Legend Position dropdown
#    And User select "Bottom" from opened dropdown
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Legends Position should be in right of the lifecycle road map chart "TC087 Check if the Legends are shown in Right when the user select right option"

  @TC088
  Scenario: TC088 Check if Font Family dropdown is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Font Family option field should be shown in Lifecycle Rod Map Settings "TC088 Check if Font Family dropdown is available"

  @TC089
  Scenario: TC089 Check if the fonts are changed in Rendering chart when the user change the font using font family dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    And  User open Font Family dropdown
    And  User select from dropdown "Sans serif"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Font style should be "Sans serif" in chart

  @TC090
  Scenario: TC090 Check if Font Size dropdown is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Font Size option field should be shown in Lifecycle Rod Map Settings "TC090 Check if Font Size field is available"

  @TC091
  Scenario: TC091 Check if the Font Size are changed in Rendering chart when the user change the Font Size using Font Size field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    And  User enter "14" into "Font Size"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Font size should be shown based on entered in font size field "14px" "TC091 Check if the Font Size are changed in Rendering chart when the user change the Font Size using Font Size field"

  @TC092
  Scenario: TC092 Check if Text color dropdown is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Text color option field should be shown in Lifecycle Rod Map Settings "TC092 Check if Text color dropdown is available"

  @TC093
  Scenario: TC093 Check if the Text color are changed in Rendering chart  when the user change the Font color using Text color dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    And  User select the text color "#fff500"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Text color should be "#fff500" in chart

  @TC094 @TC095
  Scenario: TC094 Check if the height field is available and TC095 Check if the Tooltip message is shown when the user mouse hovering on height help icon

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Height field should be shown in Lifecycle Rod Map Settings "TC094 Check if the height field is available"
    Then Proper text should shown on the mouse hovering height help icon "TC095 Check if the Tooltip message is shown when the user mouse hovering on height help icon"

  @TC096
  Scenario: TC096 Check if the Height is changed in Rendering chart when the user change the height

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    And  User enter "30" into "Height"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Lifecycle road map bar height should "30.0"

  @TC097 @TC098
  Scenario: TC097 Check if the Space between items field should be available and TC098 Check if the Tool tip is available in Space between items field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Space between items field should be shown in Lifecycle Rod Map Settings "TC097 Check if the Space between items field should be available"
    Then Proper text should shown on the mouse hovering Space between items help icon "TC098 Check if the Tool tip is available in Space between items field"

  @TC100 @TC101
  Scenario: TC100 Check if the Click through-capability toggle button is available and TC101 Check if the Tool tip is available in Click through-capability field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Click through-capability toggle button should be shown in Lifecycle Rod Map Settings "TC100 Check if the Click through-capability toggle button is available"
    Then Proper text should shown on the mouse hovering Click through-capability help icon "TC101 Check if the Tool tip is available in Click through-capability field"

  @TC102
  Scenario: TC102 Check if the Property window is opened when enable the click through capability option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Lifecycle road map bar should be clickable and shown property window after click "TC102 Check if the Property window is opened when enable the click through capability option"

  @TC103
  Scenario: TC103 Check if the Property window is not opened when disable the click through capability option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    And  User disable the "Chart Click Through Capability" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Lifecycle road map bar should not be clickable and not shown property window after click

  @TC105 @TC106
  Scenario: TC105 Check if the TimeLine Option is available and TC106 Check if able to Enable disable the timeLine option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then TimeLine toggle button should be shown "TC105 Check if the TimeLine Option is available"
    Then TimeLine toggle button should be able to enable and disable "TC106 Check if able to Enable disable the timeLine option"

  @TC107
  Scenario: TC107 Check if the TimeLine is shown in Rendering chart  when enable the timeline option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And   User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline should be shown in lifecycle road map chart "TC107 Check if the TimeLine is shown in Rendering chart  when enable the timeline option"

  @TC108
  Scenario: TC108 Check if the timeLine is not shown  in Rendering chart  when disable the timeLine option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User disable the "Chart Timeline" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline should not be shown in lifecycle road map chart "TC108 Check if the timeLine is not shown  in Rendering chart  when disable the timeLine option"

  @TC109 @TC110 @TC111
  Scenario: TC109 Check if the Start Date & End Date option is available in timeline and TC110 Check if able to select start date in timeline and TC111 Check if able to select End date in timeline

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Start date and End date option should be shown in lifecycle road map time line chart chart settings "TC109 Check if the Start Date & End Date option is available in timeline"
    Then Start date field should be selectable in timeline chart settings "TC110 Check if able to select start date in timeline"
    Then End date field should be selectable in timeline chart settings "C111 Check if able to select End date in timeline"

  @TC112
  Scenario: TC112 Check if the chart Rendering based on timeline start date & End date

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User select start date "5/Jul/2023"
    And  User select end date "6/Jul/2023"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Lifecycle road map should be shown based on start date and end date range "TC112 Check if the chart Rendering based on timeline start date & End date"

  @TC113 @TC114
  Scenario: TC113 Check if the display Date Format option is available and TC114 Check if able to select date format using date format dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Date format option should be shown in lifecycle road map time line chart settings "TC113 Check if the display Date Format option is available"
    Then Date format field should be selectable in timeline chart settings "TC114 Check if able to select date format using date format dropdown"

  @TC115
  Scenario: TC115 Check if the selected date format is shown  in Rendering chart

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Display Date Format dropdown
    And  User select from dropdown "dd/MM/yy"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline of lifecycle road map chart should shown based on display date format "dd/MM/yy" "TC115 Check if the selected date format is shown  in Rendering chart"

  @TC116 @TC117 @TC118
  Scenario: Validating Position Dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then position option should be shown in lifecycle road map time line chart settings "TC116 Check if the position dropdown is available"
    Then position dropdown should shown bottom and top in list "TC117 Check if Bottom and top lists are showing in position dropdown"
    Then Validate the position should be selectable from dropdown "TC118 Check if able to select the position in dropdown"

  @TC120 @TC121
  Scenario: TC120 Check if the Separators option is available && TC121 Check if able to enable and disable the separators option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Separators option should be shown in lifecycle road map time line chart settings "TC120 Check if the Separators option is available"
    Then Separators toggle button should be able to enable and disable "TC121 Check if able to enable and disable the separators option"

  @TC122
  Scenario: TC122 Check if the separate timeline is shown in Rendering chart when enable the separator option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separators should be shown in lifecycle road map chart "TC122 Check if the separate timeline is shown in Rendering chart when enable the separator option"

  @TC123
  Scenario: TC123 Check if the separate timeline is not shown in Rendering chart when disable the separator option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User disable the "Chart Separators" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separators should not be shown in lifecycle road map chart "TC123 Check if the separate timeline is not shown in Rendering chart when disable the separator option"

  @TC124 @TC125
  Scenario: TC124 Check if the Width field is available and TC125 Check if the Width Tooltip is shown when the user hover over the width field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Width field should be shown in Lifecycle Rod Map timeline Settings "TC124 Check if the Width field is available"
    Then Proper text should shown on the mouse hovering Width help icon "TC125 Check if the Width Tooltip is shown when the user hover over the width field"

  @TC126 @TC127
  Scenario: TC126 Check if able to change the width && TC127 Check if the Width is changed in Rendering chart when the user change the Width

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Validate the value of the width editable "TC126 Check if able to change the width"

  @TC127
  Scenario: TC127 Check if the Width is changed in Rendering chart when the user change the Width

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User enter "2" into "Width"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Width of the separators size should be as per the settings "2" "TC127 Check if the Width is changed in Rendering chart when the user change the Width"

  @TC128
  Scenario: TC128 Check if the color Option is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Separators color option should be shown in timeline settings "TC128 Check if the color Option is available"

  @TC129
  Scenario: TC129 Check if able to change the Color using color dropdown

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Validate color field should be chosen-able color "TC129 Check if able to change the Color using color dropdown"

  @TC130
  Scenario: TC130 Check if the Width color is changed in Rendering chart when the user change the width color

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User choose separator color
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separator color should be shown as per the chosen "TC130 Check if the Width color is changed in Rendering chart when the user change the width color"

  @TC131 @TC132 @TC133 @TC134 @TC135 @TC137 @TC138 @TC139 @TC140
  Scenario: Validating Milestone Function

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    Then Milestones option should be shown in chart settings "TC131 Check if the Milestone Option is available"
    And  User click on "Milestones" in chart settings
    Then Proper text should shown on the mouse hovering Milestones help icon "TC132 Check if the MileStones tooltip is shown when hover"
    Then Add option should be shown in milestones  "TC133 Check if the Add milestone is available"
    Then Add button should be in enabled state "TC134 Check if able to click add milestone option"
    And  User click "ADD" button
    Then Enter data and date field should be displayed "TC135 Check if the Enter data and date field is shown when click add milestone option"
    Then Validate enter data and date field should be writeable and chosen-able "TC137 Check if able add data and date in MileStone"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in opened chart "TC138 Check if the added MileStone is shown in Rendering chart"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And  User click on chart configure icon
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Milestones" in chart settings
    Then Validate user should be able to remove milestone "TC139 Check if able to remove the MileStone"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be removed from the chart

  @TC141 @TC142 @TC145
  Scenario: Validating Color option and milestone color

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Milestones" in chart settings
    And User add milestone "1" with name "test" and date "5/Jul/2023"
    Then Milestones color option should be shown in milestone settings "TC141 Check if the color Option is available"
    And User change the color of milestone "1" as "#fff500"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in road map chart with color "#fff500" "TC142 Check if able to add separate color for Milestone"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And  User click on chart configure icon
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Milestones" in chart settings
    And  User click "Clear all" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be removed from the chart

  @TC147
  Scenario: TC147 Check if the Refresh chart preview option shown in chart settings page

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    Then Refresh chart preview button should be shown in chart settings "TC147 Check if the Refresh chart preview option shown in chart settings page"

  @TC149 @TC150
  Scenario: TC149 Check if the previous option is available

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    Then Previous button should be appeared
    And  User click "Prev" button
    Then Previous page should be navigated when click previous button "TC150 Check if the page is changed when click previous option"

  @TC151
  Scenario: TC151 check if the query placeHolderValue should not be editable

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Set Placeholder Values" button
    Then Set Placeholder Values window all fields should not editable "TC151 check if the query placeHolderValue should not be editable"

  @TC157
  Scenario: TC157 Check if the Tag values are showing properly in rendering chart when the user maximize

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then LifeCycle road map should shown properly in maximize "TC157 Check if the Tag values are showing properly in rendering chart when the user maximize"

  @TC159
  Scenario: TC159 Check if the Show Legend, Modify View & Show More Options available when the user click chart settings option in Rendering page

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
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart

      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap              |
      | Specify Type            |                               |
      | Specify Stereotype      | TEA_Application               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    And  User click "Chart Settings" on the "Widget1" widget toolbar
    Then Chart settings options should shown properly in maximize view "TC159 Check if the Show Legend, Modify View & Show More Options available when the user click chart settings option in Rendering page"

  @TC160 @TC161
  Scenario: TC160 Check if the Legend are shown when click Show legend option && TC161 Check if the Legend are hidden when click hide legend option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    And  User click "Refresh" on the "Widget1" widget toolbar
    And  User click "Chart Settings" on the "Widget1" widget toolbar
    And  User select from dropdown "Hide Legend"
    Then Legend should be hidden from the chart in maximize widget window "TC161 Check if the Legend are hidden when click hide legend option"
    And  User click "Chart Settings" on the "Widget1" widget toolbar
    And  User select from dropdown "Show Legend"
    Then Legend should be shown in the chart in maximize widget window "TC160 Check if the Legend are shown when click Show legend option"

  @TC162
  Scenario: TC162 Check if the Modify window opened when click modify View option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    And  User click "Chart Settings" on the "Widget1" widget toolbar
    And  User select from dropdown "Modify View"
    Then Chart Settings page should be shown "TC162 Check if the Modify window opened when click modify View option"

  @TC163 @TC164 @TC166
  Scenario: Validating Refresh Chart Preview and Modify View of chart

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click "Chart Settings" button
    And  User select from dropdown "Modify View"
    And  User disable the "Chart Legend" toggle
    And  User click "Refresh Chart Preview" button
    Then Legend should not shown in chart preview "TC164 Check if the Chart Preview working properly when the user edit and Click Refresh Chart Preview option"
    And  User click "Apply" button
    Then Legend should not shown in rendering chart "TC163 Check if the Chart is Render based on modify View"
    And  User click "Refresh" button
    Then Changes are revoked in rendering chart "TC166 Check if changes are hidden in rendering chart when click Refresh option"

  @TC167 @TC168
  Scenario: Validating Show more Option in chart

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
    And  User choose "Lifecycle Road Map" chart type
    And  User config single level "Lifecycle Road Map" chart

      | RootPackage             | Enterprise Architecture Model |
      | Source Name             | LifeCycleRoadMap              |
      | Specify Type            |                               |
      | Specify Stereotype      | TEA_Application               |
      | Fully Qualified Name    |                               |
      | Filter by Property Type |                               |
      | Property Search         |                               |
      | Condition               |                               |
      | Filter Value(s)         |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click "Chart Settings" button
    And  User click "Show More Options" button
    Then Burger icon should be displayed in the chart window "TC167 Check if the Show more options showing when click show more option"
    And  User click burger icon in chart
    Then Burger menu options should be shown in the chart window "TC168 Check if View in full scree, print chart, Download Png,Jpeg,Pdf,Svg vector options are shown when click show more option"

  @TC172
  Scenario: TC172 Check if able to download the charts as Png,Jpeg,Pdf,Svg vector format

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click "Chart Settings" button
    And  User click "Show More Options" button
    And  User click burger icon in chart
    And  User click "Download as PNG" from burger menu in chart window
    And  User click burger icon in chart
    And  User click "Download as JPEG" from burger menu in chart window
    And  User click burger icon in chart
    And  User click "Download as PDF" from burger menu in chart window
    And  User click burger icon in chart
    And  User click "Download as SVG" from burger menu in chart window
    Then Validate downloaded files should be shown in local "TC172 Check if able to download the charts as Png,Jpeg,Pdf,Svg vector format"

  @TC173
  Scenario: TC173 Check if the show more options hidden when the user hide the show more option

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And User select from dropdown "TEA_Application"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User click "Chart Settings" button
    And  User click "Show More Options" button
    Then Burger icon should be displayed in the chart window "TC167 Check if the Show more options showing when click show more option"
    And  User click "Chart Settings" button
    And  User select from dropdown "Hide More Options"
    Then Burger icon should not be displayed in the chart window "TC173 Check if the show more options hidden when the user hide the show more option"

  @TC058
  Scenario: TC058 Check if the chart is Rendering when the user use different date format tag values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then General settings date format assigned elements only should be displayed in the chart "TC058 Check if the chart is Rendering when the user use different date format tag values"

  @TC174
  Scenario: TC174 Check if the value assigned elements only showing in Rendering chart && TC175 Check if the date not assigned elements are shown in the rendering chart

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessActor1"

  @TC176
  Scenario: TC176 Check if the selected Stereotype only showing in Placeholder fields when the user execute and view the placeholder values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User click "Next" button
    And  User click "Set Placeholder Values" button
    Then Stereotype field shown selected stereotype in Lifecycle Road Map designer configuration "BusinessActor" "TC176 Check if the selected Stereotype only showing in Placeholder fields when the user execute and view the placeholder values"

  @TC177
  Scenario: TC177 Check if the RoadMap Rendering based on Ea Artifacts Orders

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "BusinessRole with two tagged values,BusinessRole1"

  @TC184
  Scenario: TC184 Check if the Chart is Rendering properly when the user use Long Tag value name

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Long tagged value should be shown properly in chart "TC184 Check if the Chart is Rendering properly when the user use Long Tag value name"

  @TC146
  Scenario: TC146 Check if the Edit settings are shown in chart settings page when the user edit the data and view the chart settings page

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessRole"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Chart Legend" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And  User click on chart configure icon
    And  User click "Next" button
    And  User click "Next" button
    Then Legend toggle button should be in off state "TC146 Check if the Edit settings are shown in chart settings page when the user edit the data and view the chart settings page"

  @TC185
  Scenario: TC185 Check the designer configuration tab contains specify stereotype and filter by property fields only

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Designer configuration tab should contains specify stereotype and filter by property fields only "TC185 Check the designer configuration tab contains specify stereotype and filter by property fields only"

  @tag186 @tag187 @tag188 @tag189
  Scenario: Validating Reset Popup window in designer configuration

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "ApplicationElement" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "TEA_Application"
    And  User select "BusinessRole1" from source selection
    Then Retained reset popup window should be displayed in the window "TC186 Check if the retained, reset popup window shown when user change the source selection after designer configuration done"
    Then Description for retain and reset shown in the popup window "TC187 Check retained, reset description should shown in popup"
    Then Retain and reset button should be in enabled state "TC188 Check Retain and reset button should be enable state"
    Then Close button should be shown in retain and reset popup window "TC189 Check window close button should be shown in popup window"

  @TC190
  Scenario: TC190 Check the source selection should be undo when user click close in popup window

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User select "BusinessRole1" from source selection
    And  User close the retain and reset popup window
    Then Source selection should be undo the changes "TC190 Check the source selection should be undo when user click close in popup window"

  @TC191
  Scenario: TC191 Check if the designer configuration values are retained when click retain button in popup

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User enter filter value for filter by property level 1 "test"
    And  User select "BusinessRole1" from source selection
    And  User click "Retain" in model window
    Then Source selection should be add new selected item and designer configuration should be retain the first selected values "TC191 Check if the designer configuration values are retained when click retain button in popup"

  @TC192
  Scenario: TC192 Check all entered data get cleared in designer configuration when user click reset button in popup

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User enter filter value for filter by property level 1 "test"
    And  User select "BusinessRole1" from source selection
    And  User click "Reset" in model window
    Then Source selection should be add new selected item and designer configuration should be cleared "TC192 Check all entered data get cleared in designer configuration when user click reset button in popup"

  @TC193
  Scenario: TC193 Check that the default condition is displayed in filter by property condition drop-down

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    Then Filter by property condition drop down should be displayed default value "TC193 Check that the default condition is displayed in filter by property condition drop-down"

  @TC194
  Scenario: TC194 Check if the condition drop-down is open by clicking on both the drop-down & the drop-down Arrow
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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    Then Filter by property condition drop down should be open "TC194 Check if the condition drop-down is open by clicking on both the drop-down & the drop-down Arrow"

  @TC195
  Scenario: TC195 Check that when the user open the drop-down then shown all conditions should be displayed in list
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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    Then Filter by property condition drop down should be shown all conditions "TC195 Check that when the user open the drop-down then shown all conditions should be displayed in list"

  @TC196
  Scenario: TC196 Check if selected condition shown in drop-down field from the drop-down list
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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    And  User select from dropdown "NOT IN"
    Then Selected condition should be shown in condition field "TC196 Check if selected condition shown in drop-down field from the drop-down list"

  @TC197
  Scenario: TC197 Check if filter value field accepts the input value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    Then Filter value field should be accepts input values "TC197 Check if filter value field accepts the input value"

  @TC198
  Scenario: TC198 Check  filter value field accepts the multiple input values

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "BusinessActor2" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    Then Filter value field should be accepts multiple input values "TC198 Check filter value field accepts the multiple input values"

  @TC199
  Scenario: TC199 Check if the chart rendering based on 'IN' condition with single filter value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User enter filter value for filter by property level 1 "testing1"
    And  User do keyboard action "ENTER"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing1"

  @TC200
  Scenario: TC200 Check if the chart rendering based on 'IN' condition with multiple filter value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User enter filter value for filter by property level 1 "testing1"
    And  User do keyboard action "ENTER"
    And  User enter filter value for filter by property level 1 "testing2"
    And  User do keyboard action "ENTER"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing1,testing2"

  @TC201
  Scenario: TC201 Check if the chart rendering based on 'NOT IN' condition with single filter value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    And  User select from dropdown "NOT IN"
    And  User enter filter value for filter by property level 1 "testing1"
    And  User do keyboard action "ENTER"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing2,testing3"

  @TC202
  Scenario: TC202 Check if the chart rendering based on 'NOT IN' condition with multiple filter value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    And  User select from dropdown "NOT IN"
    And  User enter filter value for filter by property level 1 "testing1"
    And  User do keyboard action "ENTER"
    And  User enter filter value for filter by property level 1 "testing2"
    And  User do keyboard action "ENTER"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "testing3"

  @TC203 @TC204
  Scenario: TC203 Check if the legend toggle button default show state && TC204 Check if the Information on Hover toggle button default show state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    Then Legend toggle default enabled state "TC203 Check if the legend toggle button default show state"
    Then Information on Hover toggle default enabled state "TC204 Check if the Information on Hover toggle button default show state"

  @TC204
  Scenario: TC204 Check if the Information on Hover toggle button default show state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    Then Information on Hover toggle default enabled state "TC204 Check if the Information on Hover toggle button default show state"

  @TC205
  Scenario: TC205 Check if the Legend Ellipsis toggle button default show state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    Then Legend Ellipsis toggle default enabled state "TC205 Check if the Legend Ellipsis toggle button default show state"

  @TC206
  Scenario: TC206 Check that the default legend position is displayed in drop-down field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    Then Legend position dropdown field shown default position "TC206 Check that the default legend position is displayed in drop-down field"

  @TC207
  Scenario: TC207 Check if the legend position drop-down is open by clicking on both the drop-down & the drop-down Arrow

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User open Legend Position dropdown
    Then Legend position dropdown should be open "TC207 Check if the legend position drop-down is open by clicking on both the drop-down & the drop-down Arrow"

  @TC208
  Scenario: TC208 Check that when the user open the drop-down then shown all legend position should be displayed in list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User open Legend Position dropdown
    Then Legend position dropdown should shown all positions option "TC208 Check that when the user open the drop-down then shown all legend position should be displayed in list"

  @TC209
  Scenario: TC209 Check if selected legend position shown in drop-down field from the drop-down list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User open Legend Position dropdown
    And  User select from dropdown "Bottom"
    Then Selected legend position should be shown in legend position dropdown field "TC209 Check if selected legend position shown in drop-down field from the drop-down list"

  @TC210
  Scenario: TC210 Check if the font family input field shown default value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Font Family field should shown default font family "TC210 Check if the font family input field shown default value"

  @TC211
  Scenario: TC211 Check if the font size input field shown default value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Font Size field should shown default font size "TC211 Check if the font size input field shown default value"

  @TC212
  Scenario: TC212 Check if the text color shown default color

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Default color of "Font text" in color picker field

  @TC213
  Scenario: TC213 Check if the height input field shown default value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Height input field shown default value of height of roadmap items "TC213 Check if the height input field shown default value"

  @TC214
  Scenario: TC214 Check if the Space between items input field shown default value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Space between items input field shown default value of Space between the roadmap items "TC214 Check if the Space between items input field shown default value"

  @TC215
  Scenario: TC215 Check if the Click through-capability toggle button default yes state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Lifecycle Road Map Settings" in chart settings
    Then Click through-capability toggle button should be in yes state "TC215 Check if the Click through-capability toggle button default yes state"

  @TC216
  Scenario: TC216 Check if the timeline toggle button default yes state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Timeline toggle button should be in yes state "TC216 Check if the timeline toggle button default yes state"

  @TC217
  Scenario: TC217 Check if the separators toggle button default yes state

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Separators toggle button should be in yes state "TC217 Check if the separators toggle button default yes state"

  @TC218
  Scenario: TC218 Check if the width input field shown default value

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Width input field shown default value of width of separators "TC218 Check if the width input field shown default value"

  @TC219
  Scenario: TC219 Check if the width color shown default color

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Default color of "Separators" in color picker field

  @TC220
  Scenario: TC220 Check the start and end date field should be empty in default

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Start date and end date field should be in empty "TC220 Check the start and end date field should be empty in default"

  @TC221
  Scenario: TC221 Check that the default Display Date Format is displayed in drop-down field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Display date format drop down field should be shown default value "TC221 Check that the default Display Date Format is displayed in drop-down field"

  @TC222
  Scenario: TC222 Check if the Display Date Format drop-down is open by clicking on both the drop-down & the drop-down Arrow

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Display Date Format dropdown
    Then Display date format drop down should be open "TC222 Check if the Display Date Format drop-down is open by clicking on both the drop-down & the drop-down Arrow"

  @TC223
  Scenario: TC223 Check that when the user open Display Date Format drop-down then shown all date format should be displayed in list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Display Date Format dropdown
    Then Display date format drop down should be shown all date formats "TC223 Check that when the user open Display Date Format drop-down then shown all date formate should be displayed in list"

  @TC224
  Scenario: TC224 Check if selected Display Date Format shown in drop-down field from the drop-down list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Display Date Format dropdown
    And  User select from dropdown "M/d/yyyy"
    Then Display date format drop down field should shown selected (date format choosed "M/d/yyyy") "TC224 Check if selected Display Date Format shown in drop-down field from the drop-down list"

  @TC225
  Scenario: TC225 Check that the default Position is displayed in drop-down field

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    Then Display date Position field should be shown default value "TC225 Check that the default Position is displayed in drop-down field"

  @TC226
  Scenario: TC226 Check if the Position drop-down is open by clicking on both the drop-down & the drop-down Arrow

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Position dropdown
    Then Display date position drop down should be open "TC226 Check if the Position drop-down is open by clicking on both the drop-down & the drop-down Arrow"

  @TC227
  Scenario: TC227 Check that when the user open Position the drop-down then shown all Position should be displayed in list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Position dropdown
    Then Display date position drop down should be shown all date positions "TC227 Check that when the user open Position the drop-down then shown all Position should be displayed in list"

  @TC228
  Scenario: TC228 Check if selected Position shown in drop-down field from the drop-down list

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
    And  User choose "Lifecycle Road Map" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype*" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ApplicationCollaboration"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User open Position dropdown
    And  User select from dropdown "Bottom"
    Then Position drop down field should shown chose one (date position chose "Bottom") "TC228 Check if selected Position shown in drop-down field from the drop-down list"


