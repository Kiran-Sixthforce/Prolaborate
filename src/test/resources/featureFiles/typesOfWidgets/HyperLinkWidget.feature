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
			| Name            |
			| Diagram1        |
			| Diagram2        |
			| Diagram3        |
			| DiagramPackage  |
			| element1        |
			| element2        |
			| element2        |
			| element3        |
			| element4        |
			| ElementPackage  |
			| Hyperlinks      |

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
			| Name   |
			| act17  |

		And  User enter "automationTesting" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name    |
			| Actork  |

		And  User enter "DiagramPackage" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name            |
			| DiagramPackage  |

		And  User enter "usepackage" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name                |
			| Local test package  |

		And  User enter "Diagram3" into "Search by Name / Alias"
		And  User click "Search" button
		Then User validates the "DataTable" table
			| Name      |
			| Diagram3  |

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
			| Activity   |
			| Component  |
			| UMLDiagram |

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
#kiran scen desc and three scenarios seperate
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
			| BPMN::Activity                             |
			| BPMN1.1::Activity                          |
			| BPMN2.0::Activity                          |
			| BPMN::BusinessProcess                      |
			| BPMN1.1::BusinessProcess                   |
			| BPMN2.0::BusinessProcess                   |
			| ArchiMate3::ArchiMate_ApplicationComponent |
			| UML::UMLDiagram                            |

		And  User open Category dropdown
		And  User select from dropdown "Diagram"
		And  User open Type dropdown
		Then dropdown should display following values:
			| UML::Activity             |
			| BPMN2.0::Business Process |
			| UML::Logical              |

		And  User open Category dropdown
		And  User select from dropdown "Package"
		And  User open Type dropdown
		Then dropdown should display following values:
			| UML::Package |

	@TC33 @TC34 @TC35
	Scenario: Verify that the Element, Diagram, and Package stereotype lists are displayed based on the respective type we choose
		#35 doubt and scneior wuse crt aa and package choosn check and wthout clear filter filter sslect form dropdwon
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
		And  User open Type dropdown
		And  User select from dropdown "UMLDiagram"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::UMLDiagram |

		And  User open Type dropdown
		And  User select from dropdown "Logical"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Logical |

		And  User open Type dropdown
		And  User select from dropdown "Package"
		And  User open Stereotype dropdown
		Then dropdown should display following values:
			| UML::Package |




























