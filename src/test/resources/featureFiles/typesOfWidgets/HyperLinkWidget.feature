#Author: Saravanan
@HyperLinkWidget
Feature: HyperLink Widget Scenarios

	Background:
		Given Login as "Admin"

	@TC01 @TC02 @TC03 @TC04 @TC11 @TC12 @TC13
	Scenario: Validating Repository browser and table in Hyper link artifact selection window

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User expand the "Hyperlinks"
		And  User expand the "DiagramPackage"
		And  User expand the "ElementPackage"
		And  User expand the "element2"
		Then Repository Browser should contain the following packages "Hyperlinks,DiagramPackage,Diagram2,Diagram3,Diagram1,ElementPackage,element2,element2,element3,element1,element4"
		Then User validates the "DataTable" table
			| Name           |
			| Diagram1       |
			| Diagram2       |
			| Diagram3       |
			| DiagramPackage |
			| element1       |
			| element2       |
			| element2       |
			| element3       |
			| element4       |
			| ElementPackage |
			| Hyperlinks     |

	@TC05 @TC06 @TC07 @TC08
	Scenario: Check if the user can select the package, element, diagram from the browser and user is restricted to select only one Artifact in the widget

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User expand the "Enterprise Architecture Model"
		And  User select "Hyperlinks" from repository browser
		Then Only the following artifacts should be shown in the selected item section
			| Hyperlinks |

		And  User expand the "Hyperlinks"
		And  User expand the "DiagramPackage"
		And  User select "Diagram2" from repository browser
		Then Only the following artifacts should be shown in the selected item section
			| Diagram2 |

		And  User expand the "ElementPackage"
		And  User select "element3" from repository browser
		Then Only the following artifacts should be shown in the selected item section
			| element3 |

	@TC09 @TC10
	Scenario: Check if the find in Browser option in selected item locates the item on browser and user can remove the selected item

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User selects "&Delete" from the Hyperlinks selection popup
		And  User find artifact from selected source "&Delete"
		Then Artifact should be highlighted in browser "&Delete"
		And  User remove artifact from selected source "&Delete"
		Then Selected items section should be empty

	@TC14 @TC15 @TC16 @TC17 @TC18
	Scenario: Validating the search in Hyperlinks

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User enter "act17" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name  |
			| act17 |

		And  User enter "automationTesting" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name   |
			| Actork |

		And  User enter "DiagramPackage" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name           |
			| DiagramPackage |

		And  User enter "usepackage" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name               |
			| Local test package |

		And  User enter "Diagram3" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name     |
			| Diagram3 |

		And  User enter "New wlemen" into "Search by Name / Alias"
		And  User open Category dropdown
		And  User select from dropdown "Element"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name       | Notes | Type     |
			| New wlemen | Notes | Activity |

		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name       | Notes | Type     |
			| New wlemen |       | Analysis |

	@TC19 @TC20 @TC21
	Scenario: Check if the table shows only diagrams, only elements, only packages based on category choose

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User click "Search" button
		Then Validate the "Diagram" artifacts only shown in the table

		And  User open Category dropdown
		And  User select from dropdown "Element"
		And  User click "Search" button
		Then Validate the "Element" artifacts only shown in the table

		And  User open Category dropdown
		And  User select from dropdown "Package"
		And  User click "Search" button
		Then Validate the "Package" artifacts only shown in the table

	@TC27 @TC28 @TC29
	Scenario: Check if the type shows Element, Diagram, Package types based on the Category choose

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User open Category dropdown
		And  User select from dropdown "Element"
		And  User open Type dropdown
		Then dropdown should display following values:
			| Activity  |
			| Component |

		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User open Type dropdown
		Then dropdown should display following values:
			| Activity |
			| Analysis |
			| Logical  |

		And  User open Category dropdown
		And  User select from dropdown "Package"
		And  User open Type dropdown
		Then dropdown should display following values:
			| Package |

	@TC30 @TC31 @TC32
	Scenario: Check if the Stereotype shows Element, Diagram, Package stereotypes based on the category choose

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User open Category dropdown
		And  User select from dropdown "Element"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| BPMN::Activity                             |
			| BPMN1.1::Activity                          |
			| BPMN2.0::Activity                          |
			| BPMN::BusinessProcess                      |
			| BPMN1.1::BusinessProcess                   |
			| BPMN2.0::BusinessProcess                   |
			| ArchiMate3::ArchiMate_ApplicationComponent |

		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Activity             |
			| BPMN2.0::Business Process |
			| UML::Logical              |

		And  User open Category dropdown
		And  User select from dropdown "Package"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Package |

	@TC33 @TC34 @TC35 @TC36
	Scenario: Verify that the Element, Diagram, and Package stereotype lists are displayed based on the type we choose and
	Stereotype filter shows element, Package and Diagram types by default

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| BPMN::Activity                             |
			| BPMN1.1::Activity                          |
			| BPMN2.0::Activity                          |
			| BPMN::BusinessProcess                      |
			| BPMN1.1::BusinessProcess                   |
			| BPMN2.0::BusinessProcess                   |
			| UML::Activity                              |
			| ArchiMate3::ArchiMate_ApplicationComponent |
			| BPMN2.0::Business Process                  |
			| UML::Logical                               |
			| UML::Package                               |

		And  User open Type dropdown
		And  User select from dropdown "Activity"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| BPMN::Activity           |
			| BPMN1.1::Activity        |
			| BPMN2.0::Activity        |
			| BPMN::BusinessProcess    |
			| BPMN1.1::BusinessProcess |
			| BPMN2.0::BusinessProcess |

		And  User click "Clear filters" button
		And  User open Type dropdown
		And  User select from dropdown "Logical"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Logical |

		And  User click "Clear filters" button
		And  User open Type dropdown
		And  User select from dropdown "Package"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Package |

	@TC37 @TC38 @TC39 @TC40
	Scenario: Validating ClearAll button and table shows all the items again once the filter is cleared

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User enter "B" into "Search by Name / Alias"
		Then "Clear filters" button should be visible
		And  User click "Clear filters" button
		Then Following filter fields should be cleared
			| FieldType | FieldName              |
			| Input     | Search by Name / Alias |

		And  User open Category dropdown
		And  User select from dropdown "Element"
		Then "Clear filters" button should be visible
		And  User click "Clear filters" button
		Then Following filter fields should be cleared
			| FieldType | FieldName |
			| DropDown  | Category  |

		And  User open Type dropdown
		And  User select from dropdown "Activity"
		Then "Clear filters" button should be visible
		And  User click "Clear filters" button
		Then Following filter fields should be cleared
			| FieldType | FieldName |
			| DropDown  | Type      |

		And  User open Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		Then "Clear filters" button should be visible
		And  User click "Clear filters" button
		Then Following filter fields should be cleared
			| FieldType | FieldName  |
			| DropDown  | Stereotype |

		And  User enter "Diagram2" into "Search by Name / Alias"
		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User open Type dropdown
		And  User select from dropdown "Activity"
		And  User open Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name     |
			| Diagram2 |

		And  User click "Clear filters" button
		Then Following filter fields should be cleared
			| FieldType | FieldName                 |
			| Input     | Search by Name / Alias    |
			| DropDown  | Category,Type, Stereotype |

		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name           |
			| Diagram1       |
			| Diagram2       |
			| Diagram3       |
			| DiagramPackage |
			| element1       |
			| element2       |
			| element2       |
			| element3       |
			| element4       |
			| ElementPackage |
			| Hyperlinks     |

	@TC41 @TC42 @TC43 @TC44 @TC45 @TC46
	Scenario: Check if the table list the specific Stereotyped Element, Diagram, Package when the respective stereotype is choosed in filter and
	user can able to choose the Element, Diagram, Package from the table

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User open Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User click "Search" button
		Then User validates the "Datatable" table
			| Name     |
			| element3 |
		And  User selects "element3" from the Hyperlinks selection popup
		Then Only the following artifacts should be shown in the selected item section
		  |element3|
		And  User click "Clear filters" button

		And  User open Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User click "Search" button
		Then User validates the "Datatable" table
			| Name     |
			| Diagram2 |
			| Diagram3 |
		And  User selects "Diagram2" from the Hyperlinks selection popup
		Then Only the following artifacts should be shown in the selected item section
			|Diagram2|
		And  User click "Clear filters" button

		And  User open Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User click "Search" button
		Then User validates the "Datatable" table
			| Name           |
			| DiagramPackage |
			| ElementPackage |
			| Hyperlinks     |
		And  User selects "DiagramPackage" from the Hyperlinks selection popup
		Then Only the following artifacts should be shown in the selected item section
		  |DiagramPackage|

	@TC47
	Scenario: TC47 Check if the user can locate the Artifact in the browser using Find in Browser option from table

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		And  User click Action Eye icon of "&Delete" Artifact
		Then Artifact should be highlighted in browser "&Delete"

		And  User click Action Eye icon of "00 Opportunity Definition" Artifact
		Then Artifact should be highlighted in browser "00 Opportunity Definition"

		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User click "Search" button
		And  User click Action Eye icon of "01 Brain Storming" Artifact
		Then Artifact should be highlighted in browser "01 Brain Storming"

	@TC48 @TC51
	Scenario: Check if the user can add the element in the widget and their links in the widget navigate to the respective overview page and
	user is shown proper message when they don't have access to the element in widget

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Hyperlinks" widget
		And  User selects "&Delete" from the Hyperlinks selection popup
		And  User click "Select" button
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then PB Alert message "Dashboard Created Successfully!" should be displayed

		And  User click "Widget1" widget in the dashboard view page
		Then User should be navigate to the "Artifacts - &Delete | Prolaborate" page

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User removes "Super Admin" from artifact access permissions

		And  User open top menu "Dashboards"
		And  User select from dropdown "testDashboard"
		And  User click "Widget1" widget in the dashboard view page
		Then Permission Denied page should be displayed

	@TC49 @TC52
	Scenario: Check if the user can add the diagram in the widget and their links in the widget navigate to the respective overview page and
	user is shown proper message when they don't have access to the diagram in widget

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Hyperlinks" widget
		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User click "Search" button
		And  User selects "01 Brain Storming" from the Hyperlinks selection popup
		And  User click "Select" button
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button

		And  User click "Widget1" widget in the dashboard view page
		Then User should be navigate to the "Artifacts - 01 Brain Storming | Prolaborate" page

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User removes "Super Admin" from artifact access permissions

		And  User open top menu "Dashboards"
		And  User select from dropdown "testDashboard"
		And  User click "Widget1" widget in the dashboard view page
		Then Proper message should show for the access restricted

	@TC50 @TC53
	Scenario: Check if the user can add the Package in the widget and their links in the widget navigate to the respective overview page

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Hyperlinks" widget
		And  User selects "00 Opportunity Definition" from the Hyperlinks selection popup
		And  User click "Select" button

		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button

		And  User click "Widget1" widget in the dashboard view page
		Then User should be navigate to the "Artifacts - 00 Opportunity Definition | Prolaborate" page

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User removes "Super Admin" from artifact access permissions

		And  User open top menu "Dashboards"
		And  User select from dropdown "testDashboard"
		And  User click "Widget1" widget in the dashboard view page
		Then Permission Denied page should be displayed

  @TC57 @TC58
	Scenario: Check if the proper message is shown when there is no matched result for the filter and Check if the Artifact details are shown properly in the table

		When User open repository
		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Hyperlinks"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  User click on "Hyperlinks" widget
		Then User validates the "DataTable" table
			| Name           | Notes                | Alias      | Type      | Author   |
			| Diagram1       | Diagram1 Notes       |            | Logical   | Test Test|
			| Diagram2       | Diagram2 Notes       |            | Activity  | Suresh J |
			| Diagram3       | Diagram3 Notes       |            | Activity  | Suresh J |
			| DiagramPackage | DiagramPackage Notes |            | Package   | Test Test|
			| element1       | element1 Notes       | testing    | Component | Test Test|
			| element2       | element2 Notes       |            | Activity  | Test Test|
			| element2       |                      |            | Analysis  | Test Test|
			| element3       | element3 Notes       |            | Activity  | Test Test|
			| element4       | element4 Notes       |            | Component | Test Test|
			| ElementPackage |                      | automation | Package   | Test Test|
			| Hyperlinks     |                      |            | Package   | Test Test|

		And  User enter "BB" into "Search by Name / Alias"
		And  User click "Search" button
		Then Table should shown proper message for no match result
