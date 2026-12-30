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
		And  User click on "Charts" widget
		And  User close the choose report window
		Then User should see lifecycle roadmap in under the chart type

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		Then Lifecycle road map should be in selected state "TC002 Check if the  LifeCycle RoadMap chart type is  Clickable"
		Then Designer configuration section should be shown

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
		And  User click on "Charts" widget
		And  User close the choose report window
		Then Report configuration choose a report dropDown should be shown
		And  User choose "Lifecycle Road Map" chart type
		Then Report configuration choose a report dropDown should be hidden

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User Unchecked select all levels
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		Then Only the following artifacts should be shown in the selected item section
			| LifeCycleRoadMap |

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		Then Designer Configuration field should be in disabled state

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		Then Designer Configuration fields should be in enable state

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		Then "Fully Qualified Name" toggle should be OFF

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "TEA_Application"
		Then Designer Configuration Stereotype dropdown field should have selected items
			| TEA_Application |
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "APM_Application"
		Then Designer Configuration Stereotype dropdown field should have selected items
			| APM_Application |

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "APM_Application"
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User click "Next" button
		Then Mandatory field validation message should be displayed in model window footer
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Color of lifeCycle road map should shown based on lifeCycle configuration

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "TEA_Application"
		And  User click "Next" button
		Then Query entry field should be disabled state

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "TEA_Application"
		And  User click "Next" button
		And  User click "Next" button
		Then "Chart Legend" toggle should be ON
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart legend should be shown with values "Plan, Go Live, Active, Sunset, End of Life"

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
		And  User click on "Charts" widget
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
		Then Chart legend should be hidden with values ""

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "TEA_Application"
		And  User click "Next" button
		And  User click "Next" button
		Then "Chart Info On Hover" toggle should be ON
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		Then "Chart Legend Ellipsis" toggle should be ON
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart legend should be shown with values "Active Legend Elli…, Go Live"

	@TC083 @TC084 @TC085
	Scenario: TC083 Check if the Legends Position option is available

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		Then "Legend Position" dropdown field should show chosen "Right"
		And  User open Legend Position dropdown
		And  User select from dropdown "Bottom"
		Then "Legend Position" dropdown field should show chosen "Bottom"
		And  User open Legend Position dropdown
		And  User select from dropdown "Right"
		Then "Legend Position" dropdown field should show chosen "Right"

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
		And  User click on "Charts" widget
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
		Then Legends position should be "bottom" in the lifecycle road map chart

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
		And  User click on "Charts" widget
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
		Then Legends position should be "right" in the lifecycle road map chart

	@TC088 @TC089
	Scenario: TC089 Check if the fonts are changed in Rendering chart when the user change the font using font family dropdown

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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

	@TC090 @TC091
	Scenario: TC091 Check if the Font Size are changed in Rendering chart when the user change the Font Size using Font Size field

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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
		Then Font size should be shown based on entered in font size field "14px"

	@TC092 @TC093
	Scenario: TC093 Check if the Text color are changed in Rendering chart  when the user change the Font color using Text color dropdown

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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

	@TC094 @TC095 @TC096
	Scenario: TC096 Check if the Height is changed in Rendering chart when the user change the height

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Lifecycle Road Map Settings" in chart settings
		Then "Height" help icon should show tooltip "Height of Roadmap items. Range: 0-100 px"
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Lifecycle Road Map Settings" in chart settings
		Then Space between items field should be shown in Lifecycle Rod Map Settings
		Then "Space between items" help icon should show tooltip "Space between each Roadmap item. Range: 0-100 px"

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
		And  User click on "Charts" widget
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
		And  User clicks "BusinessRole1" in "lifecycle road map" chart
		Then Properties panel should be open "BusinessRole1"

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
		And  User click on "Charts" widget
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
		And  User clicks "BusinessRole1" in "lifecycle road map" chart
		Then Properties panel should be closed "BusinessRole1"

	@TC105 @TC106 @TC216
	Scenario: TC105 Check if the TimeLine Option is available and TC106 Check if able to Enable disable the timeLine option

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Timeline" in chart settings
		Then "Chart Timeline" toggle should be ON
		And  User disable the "Chart Timeline" toggle
		Then "Chart Timeline" toggle should be OFF
		And  User enable the "Chart Timeline" toggle
		Then "Chart Timeline" toggle should be ON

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User select from dropdown "dd-MM-yy"
		Then "Display Date Format" dropdown field should show chosen "dd-MM-yy"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Timeline" in chart settings
		And  User open Position dropdown
		And  Dropdown should shown "Top,Bottom"
		And  User select from dropdown "Bottom"
		Then "Position" dropdown field should show chosen "Bottom"

	@TC120 @TC121 @TC217
	Scenario: TC120 Check if the Separators option is available && TC121 Check if able to enable and disable the separators option

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Timeline" in chart settings
		Then "Chart Separators" toggle should be ON
		And  User disable the "Chart Separators" toggle
		Then "Chart Separators" toggle should be OFF
		And  User enable the "Chart Separators" toggle
		Then "Chart Separators" toggle should be ON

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then "Width" help icon should show tooltip "Range: 0-1 px"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then "Milestones" help icon should show tooltip "Add important milestones to your Roadmap"
		Then "ADD" button should be visible
		Then "ADD" button should be enable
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		And  User click "Next" button
		Then "Refresh Chart Preview" button should be visible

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessRole"
		And  User click "Next" button
		Then "Prev" button should be visible
		And  User click "Prev" button
		Then Designer configuration section should be shown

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Chart should render based on following "testingElement1"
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Chart legend should be hidden with values ""
		And  User click "Chart Settings" on the "Widget1" widget toolbar
		And  User select from dropdown "Show Legend"
		Then Chart legend should be shown with values "Plan, Go Live, Active, Sunset, End of Life"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Chart legend should be hidden with values ""
		And  User click "Apply" button
		Then Chart legend should be hidden with values ""
		And  User click "Refresh" button
		Then Chart legend should be shown with values "Plan, Go Live, Active, Sunset, End of Life"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Downloaded file "chart.png" should be available within 5 seconds
		Then Downloaded file "chart.jpeg" should be available within 5 seconds
		Then Downloaded file "chart.pdf" should be available within 5 seconds
		Then Downloaded file "chart.svg" should be available within 5 seconds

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "BusinessActor"
		And  User click "Next" button
		And  User click "Set Placeholder Values" button
		Then Stereotype field shown selected stereotype in Lifecycle Road Map designer configuration "BusinessActor"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then "Chart Legend" toggle should be OFF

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		Then Designer configuration tab should contains specify stereotype and filter by property fields only "TC185 Check the designer configuration tab contains specify stereotype and filter by property fields only"

	@TC186 @TC187 @TC188 @TC189
	Scenario: Validating Reset Popup window in designer configuration

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "LifeCycleRoadMap"
		And  User select "ApplicationElement" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "TEA_Application"
		And  User select "BusinessRole1" from source selection
		Then Confirmation popup should be shown
		Then Confirmation popup should contain text "Use Reset if the new selection has a different kind of data. The current configuration will be lost and data in dropdowns will be refreshed."
		Then Confirmation popup should contain text "Use Retain if the data is the same. The configuration will stay the same but the data in dropdowns will not be refreshed."
		Then Confirmation popup should contain close icon
		Then "Retain" button should be visible
		Then "Reset" button should be visible
		Then "Retain" button should be enable
		Then "Reset" button should be enable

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		Then Following artifact should be checked "BusinessRole1"
		Then Following artifact should be checked "BusinessActor2"
		Then Designer Configuration Stereotype dropdown field should have selected items
			| BusinessActor |
		Then Designer Configuration values should be retained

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
		And  User click on "Charts" widget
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
		Then Following artifact should be checked "BusinessRole1"
		Then Following artifact should be checked "BusinessActor2"
		Then Designer Configuration values should be cleared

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
		And  User click on "Charts" widget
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

	@TC194 @TC195
	Scenario: TC195 Check that when the user open the drop-down then shown all conditions should be displayed in list
		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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
		Then Dropdown should shown "IN,NOT IN"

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
		And  User click on "Charts" widget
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

	@TC197 @TC199
	Scenario: TC199 Check if the chart rendering based on 'IN' condition with single filter value

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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

	@TC198 @TC200
	Scenario: TC200 Check if the chart rendering based on 'IN' condition with multiple filter value

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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

	@TC203 @TC204 @TC205
	Scenario: Validating toggle button default state on chart settings

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		Then "Chart Legend" toggle should be ON
		Then "Chart Info On Hover" toggle should be ON
		Then "Chart Legend Ellipsis" toggle should be ON

	@TC206 @TC207 @TC208 @TC209
	Scenario: Validating Legend Position Dropdown

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		Then "Legend Position" dropdown field should show chosen "Right"
		And  User open Legend Position dropdown
		Then Dropdown should shown "Bottom,Right"
		And  User select from dropdown "Bottom"
		Then "Legend Position" dropdown field should show chosen "Bottom"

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
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Lifecycle Road Map Settings" in chart settings
		Then "Font Family" dropdown field should show chosen "Helvetica"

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
		And  User click on "Charts" widget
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

	@TC211 @TC213 @TC214 @TC218
	Scenario: TC213 Check if the height input field shown default value

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Lifecycle Road Map Settings" in chart settings
		Then Height input field shown default value
		Then Space between items input field shown default value
		Then Font Size input field shown default value
		And  User click on "Timeline" in chart settings
		Then Width input field shown default value

	@TC100 @TC215
	Scenario: TC215 Check if the Click through-capability toggle button default yes state

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Lifecycle Road Map Settings" in chart settings
		Then "Chart Click Through Capability" toggle should be ON
		Then "Click through-capability" help icon should show tooltip "If enabled, properties window is opened when clicked on a Roadmap item"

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
		And  User click on "Charts" widget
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
		And  User click on "Charts" widget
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

	@TC221 @TC222 @TC223 @TC224
	Scenario: TC221 Check that the default Display Date Format is displayed in drop-down field

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Timeline" in chart settings
		Then "Display Date Format" dropdown field should show chosen "dd-MMM-yy"
		And  User open Display Date Format dropdown
		Then Dropdown should shown "dd-MM-yy,dd-MM-yyyy,dd-MMM-yy,yyyy-MM-dd,dd/MM/yy,dd/MM/yyyy,M/d/yyyy,M/d/yy,MM/dd/yy,MM/dd/yyyy,yy/MM/dd"
		And  User select from dropdown "dd-MM-yy"
		Then "Display Date Format" dropdown field should show chosen "dd-MM-yy"

	@TC225 @TC226 @TC227 @TC228
	Scenario: TC225 Check that the default Position is displayed in drop-down field

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Lifecycle Road Map" chart type
		And  User expand the "Enterprise Architecture Model"
		And  User select "LifeCycleRoadMap" from source selection
		And  User open "Stereotype*" dropdown 1 in designer configuration level 0
		And  User select from dropdown "ApplicationCollaboration"
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Timeline" in chart settings
		Then "Position" dropdown field should show chosen "Top"
		And  User open Position dropdown
		Then Dropdown should shown "Top,Bottom"
		And  User select from dropdown "Bottom"
		Then "Position" dropdown field should show chosen "Bottom"