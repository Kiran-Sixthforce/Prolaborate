#Author: Saravanan
@EADiagramsWidget
Feature: EADiagram Widget Scenarios

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the user is shown packages added in sections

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
    And  User click on "Diagrams" widget
    And  User expand the "Enterprise Architecture Model"
    Then All packages should be shown based on section in source selection "TC01 Check if the user is shown packages added in sections"

  @TC02
  Scenario: TC02 Check if the user is shown only the diagrams in the browser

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
    And  User click on "Diagrams" widget
    And  User click "Search" button
    Then Validate the "diagram" artifacts only shown in the table

  @TC03 @TC08
  Scenario: Check if the user allowed to choose only one Diagram and restricted to select only one Diagram from the table

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User enter "testDashboard" into "Name *"
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Diagrams" widget
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts1"
		And  User select "Package1" from repository browser
		And  User expand the "Charts5"
		And  User select "Diagram5" from repository browser
		Then Only the following artifacts should be shown in the selected item section
			| Diagram5 |
		And  User click "Search" button
		And  User click the "01 Brain Storming" Diagram in the Diagram Widget table
		And  User click the "01 Common Components" Diagram in the Diagram Widget table
		Then Only the following artifacts should be shown in the selected item section
			| 01 Common Components |

  @TC04 @TC05 @TC07
  Scenario: Check if the user is able to save the widget with a Diagram and able to see the Diagram on dashboard and user is navigated to Diagram overview page when click on it

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts5"
    And  User select "Diagram5" from repository browser
    And  User click "Select" in model window
    And  User click "Save" button
    Then PB Alert message "Dashboard Created Successfully!" should be displayed
    Then Verify the diagram is displayed on dashboard
    And  User click "Widget1" widget in the dashboard view page
    Then User should be navigate to the "Artifacts - Diagram5 | Prolaborate" page

  @TC06 @TC11
  Scenario: Check if the Diagram on this dashboard is visible to the user who not even having access to this Diagram and the user without access is shown proper message when they click on that Diagram

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts1"
    And  User select "Package1" from repository browser
    And  User click "Select" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then Verify the diagram is displayed on dashboard
    And  User click "Widget1" widget in the dashboard view page
    Then Proper message should show for the access restricted

  @TC09 @TC10
  Scenario: TC09 Check if the find in Browser option in selected item locates the item on browser and Check if the user can remove the selected item

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User click "Search" button
    And  User click the "01 Common Components" Diagram in the Diagram Widget table
    And  User click find option of selected item in selected item field
    Then Artifact should be highlighted in browser "01 Common Components"
    And  User click remove button of selected item
    Then Selected item should removed from selected item field

  @TC13
  Scenario: TC13 Check if the user can search and find the diagram using name

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User click "Search" button
    And  User enter "01 Brain Storming" into "Search by Name / Alias"
    And  User click "Search" button
    Then Diagram should shown in table "01 Brain Storming"

  @TC14 @TC15 @TC16
  Scenario: Check if the type shows Diagram types of diagrams in browser and Diagram Stereotype list is shown based on the diagram Type we choose and Stereotype filter shows all stereotypes of Diagram in browser

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User open Type dropdown
    Then dropdown should display following values:
      | Activity           |
      | Analysis           |
      | Collaboration      |
      | Component          |
      | CompositeStructure |
      | Custom             |
      | Deployment         |
      | InteractionOverview|
      | Logical            |
      | Object             |
      | Package            |
      | Sequence           |
      | Statechart         |
      | Timing             |
      | Use Case           |
    And  User select from dropdown "Activity"
    And  User open Stereotype dropdown
    Then dropdown should display following values:
       |UML::Activity|
       |BRM::RuleFlow|
    And  User click "Clear filters" button
    And  User open Type dropdown
    And  User select from dropdown "Timing"
    And  User open Stereotype dropdown
    Then dropdown should display following values:
      |UML::Timing|
    And  User click "Clear filters" button
    And  User open Stereotype dropdown
    Then dropdown should display following values:
      |UML::Activity|
      |BRM::RuleFlow|

      |BPMN2.0::Business Process|
      |BPMN2.0::BPEL|
      |UML::Analysis|
      |StrategyMap::DecisionTree|
      |ZF Planner::PlannerFunction|
      |DMN1.1::DMNDiagram|
      |BPMN::BPMN|
      |BPMN2.0::Conversation|
      |BPMN2.0::Choreography|
      |MindMapping::MindMapping|
      |BPMN2.0::Collaboration|

      |UML::Collaboration|

      |UML::Component|
      |ZF::SC_Motivation|

      |UML::CompositeStructure|
      |SysML1.4::InternalBlock|
      |SysML1.4::Parametric|

      |Extended::Requirements|
      |User Interface - Win32::UserInterfaceWin32|
      |Extended::Dashboard|
      |UML::Custom|
      |Prolaborate::Prolaborate|
      |Extended::ModelDocument|
      |Extended::Maintenance|
      |Wireframing::Apple Wireframe|

      |UML::Deployment|

      |UML::InteractionOverview|

      |ArchiMate3::Motivation|
      |SysML1.4::BlockDefinition|
      |Simple::SimpleDiagram|
      |ArchiMate3::Application|
      |Archimate::Archimate|
      |ArchiMate3::Implementation|
      |ArchiMate3::Technology|
      |UML::Logical|
      |Enterprise Architecture::Business Architecture|
      |UAFP_StV/CV::StV-1|
      |UAFP_StV/CV::StV-4|
      |UAFP_AcV/PV::PV-3 |
      |System Engineering::Verilog|
      |StrategyMap::ValueChain    |
      |ArchiMate3::Business       |
      |Archimate2::Business       |

      |UML::Object      |
      |UAFP_OV::OV-4 Actual      |

      |UML::Package              |

      |UML::Sequence             |

      |UML::Statechart           |

      |UML::Timing               |

      |UML::Use Case             |
      |ZF Planner::PlannerPeople |

  @TC17 @TC18 @TC19 @TC20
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
    And  User click on "Diagrams" widget
    And  User enter "B" into "Search by Name / Alias"
    Then "Clear filters" button should be visible
    And  User click "Clear filters" button
    Then Following filter fields should be cleared
      | FieldType | FieldName              |
      | Input     | Search by Name / Alias |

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
      | DropDown  |    Type, Stereotype       |

    And  User click "Search" button
    Then User validates the "DataTable" table
      | Name           |
      | Diagram1       |
      | Diagram2       |
      | Diagram3       |
      | element2       |

  @TC21 @TC22
  Scenario: Check if the table list Specific stereotyped Diagram when the stereotype is chose in filter and user can choose the Diagram from table

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User open Stereotype dropdown
    And  User select from dropdown "BRM::RuleFlow"
    And  User click "Search" button
    Then Diagram should shown in table "RuleFlow"

		And  User click the "RuleFlow" Diagram in the Diagram Widget table
		Then Only the following artifacts should be shown in the selected item section
			| RuleFlow |

  @TC23 @TC27
  Scenario: Check if the user can locate the diagram in the browser using Find in Browser option from table and proper message is shown when there is no matched result for the filter

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User click "Search" button
    And  User click Action Eye icon of "01 Common Components" Artifact
    Then Artifact should be highlighted in browser "01 Common Components"

    And  User enter "BB" into "Search by Name / Alias"
    And  User click "Search" button
    Then Table should shown proper message for no match result

  @TC24 @TC25 @TC26
  Scenario: Check if the user can add the diagram in the widget and user can navigate to the respective overview page when click on Diagram  link in widget and user is shown proper message when they don't have access to the Diagram in widget

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Diagrams" widget
    And  User click "Search" button
    And  User click the "01 Brain Storming" Diagram in the Diagram Widget table
    And  User click "Select" in model window
    And  User click "Save" button
    Then PB Alert message "Dashboard Created Successfully!" should be displayed

    And  User click "Widget1" widget in the dashboard view page
    Then User should be navigate to the "Artifacts - 01 Brain Storming | Prolaborate" page

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click "Widget1" widget in the dashboard view page
    Then Proper message should show for the access restricted


