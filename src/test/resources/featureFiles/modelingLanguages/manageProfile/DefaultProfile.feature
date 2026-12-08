#Author: Kirankumar

Feature: Manage Profiles Testcases - Default Profile

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01
	Scenario: Check if the default profile settings are visible in the Add MDG form

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		Then all Default Profile Settings toggles should be enabled by default

	@TC03
	Scenario: Check if the Attributes of Base Stereotypes option is shown as Exclude if the option is disabled during Add MDG

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User disable the "Properties of Base Stereotype" toggle
		Then "Properties of Base Stereotype" toggle state label should be "Exclude"

	@TC04
	Scenario: Check if the Inherited Attribute Group option is shown as Hide if it was set to Hide during Add MDG

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User disable the "Inherited Properties Group" toggle
		Then "Inherited Properties Group" toggle state label should be "Hide"

	@TC05
	Scenario: Check if the Technology Attribute Group option is shown as Hide if it was set to Hide during Add MDG

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User disable the "Technology Properties Group" toggle
		Then "Technology Properties Group" toggle state label should be "Hide"

	@TC07 @TC08 @TC09 @TC10
	Scenario: heck if the stereotype configuration displays lists of element, diagram, connector, and attribute stereotypes for the MDG technology

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User open Choose from existing MDG dropdown
		And  User select from dropdown "ArchiMate2"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "ArchiMate2"
		And  User click "Configure Stereotypes" button
		Then User validates the "Default Profile - Profiles" table
			| Stereotype Name                    | Category  |
			| Application                        | Diagram   |
			| ArchiMate_Access                   | Connector |
			| ArchiMate_Aggregation              | Connector |
			| ArchiMate_ApplicationCollaboration | Element   |
			| ArchiMate_ApplicationComponent     | Element   |
			| ArchiMate_ApplicationFunction      | Element   |
			| ArchiMate_ApplicationInteraction   | Element   |
			| ArchiMate_ApplicationInterface     | Element   |
			| ArchiMate_ApplicationService       | Element   |
			| ArchiMate_Artifact                 | Element   |
			| ArchiMate_Assessment               | Element   |
			| ArchiMate_Assignment               | Connector |
			| ArchiMate_Association              | Connector |
			| ArchiMate_BusinessActor            | Element   |
			| ArchiMate_BusinessCollaboration    | Element   |
			| ArchiMate_BusinessEvent            | Element   |
			| ArchiMate_BusinessFunction         | Element   |
			| ArchiMate_BusinessInteraction      | Element   |
			| ArchiMate_BusinessInterface        | Element   |
			| ArchiMate_BusinessObject           | Element   |
			| ArchiMate_BusinessProcess          | Element   |
			| ArchiMate_BusinessRole             | Element   |
			| ArchiMate_BusinessService          | Element   |
			| ArchiMate_CommunicationPath        | Connector |
			| ArchiMate_Composition              | Connector |
			| ArchiMate_Constraint               | Element   |
			| ArchiMate_Contract                 | Element   |
			| ArchiMate_DataObject               | Element   |
			| ArchiMate_Deliverable              | Element   |
			| ArchiMate_Device                   | Element   |
			| ArchiMate_Driver                   | Element   |
			| ArchiMate_Flow                     | Connector |
			| ArchiMate_Gap                      | Element   |
			| ArchiMate_Goal                     | Element   |
			| ArchiMate_Grouping                 | Element   |
			| ArchiMate_Influence                | Connector |
			| ArchiMate_InfrastructureFunction   | Element   |
			| ArchiMate_InfrastructureInterface  | Element   |
			| ArchiMate_InfrastructureService    | Element   |
			| ArchiMate_Junction                 | Element   |
			| ArchiMate_Location                 | Element   |
			| ArchiMate_Meaning                  | Element   |
			| ArchiMate_Network                  | Connector |
			| ArchiMate_Node                     | Element   |
			| ArchiMate_Plateau                  | Element   |
			| ArchiMate_Principle                | Element   |
			| ArchiMate_Product                  | Element   |
			| ArchiMate_Realization              | Connector |
			| ArchiMate_Representation           | Element   |
			| ArchiMate_Requirement              | Element   |
			| ArchiMate_Specialization           | Connector |
			| ArchiMate_Stakeholder              | Element   |
			| ArchiMate_SystemSoftware           | Element   |
			| ArchiMate_Triggering               | Connector |
			| ArchiMate_UsedBy                   | Connector |
			| ArchiMate_Value                    | Element   |
			| ArchiMate_WorkPackage              | Element   |
			| Business                           | Diagram   |
			| Implementation                     | Diagram   |
			| Motivation                         | Diagram   |
			| Technology                         | Diagram   |

