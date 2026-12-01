#Author: Kirankumar

Feature: Manage Custom Properties Testcases - Integration Property

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC02 @TC03 @TC04 @TC05 @TC08 @TC09 @TC10 @TC15
	Scenario: Add integration attribute and check whether it is added properly or not

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"

		And  User open Application * dropdown
		And  User select from dropdown "Jira"

		And  User open Project * dropdown
		And  User select from dropdown "Jira"

		And  User open Item Type * dropdown
		And  User select from dropdown "Epic"

		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name                 | Classification        | Type |
			| PROL_TestIntegrationProperty1 | Integration Attribute | Jira |

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "PROL_TestIntegrationProperty1" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		Then The "PROL_TestIntegrationProperty1" should not be listed under the "Custom Properties" section in the Available Properties Panel
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "PROL_TestIntegrationProperty1" should be listed under "Custom Properties" in Element Overview Page
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User remove "PROL_TestIntegrationProperty1" from Form designer
		And  User click "Custom Properties" button
		Then The "PROL_TestIntegrationProperty1" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "PROL_TestIntegrationProperty1" should not be listed in Element Overview Page

	@TC06
	Scenario: Check whether the user is able to add multiple integration attributes to the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button

		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Epic"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty2" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User drag and drop the custom property "PROL_TestIntegrationProperty2" into "Custom Properties"
		Then The property "PROL_TestIntegrationProperty1" should be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		Then The property "PROL_TestIntegrationProperty2" should be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "PROL_TestIntegrationProperty1" should be listed under "Custom Properties" in Element Overview Page
		Then Attribute "PROL_TestIntegrationProperty2" should be listed under "Custom Properties" in Element Overview Page

	@TC07
	Scenario: Check whether the user can add more than one integration attribute with the same name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"

		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Epic"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button
		Then "Name *" input field should display error message "A property with the same Name already exists. Please try a different Name"

	@TC16
	Scenario: Delete the integration attribute from the custom property and check whether it is reflected in the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"

		And  User open Application * dropdown
		And  User select from dropdown "Jira"

		And  User open Project * dropdown
		And  User select from dropdown "Jira"

		And  User open Item Type * dropdown
		And  User select from dropdown "Epic"

		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "PROL_TestIntegrationProperty1" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User click "BPMN 2.0 (Modeling Languages)" in breadcrumbs
		And  User click "Custom Properties" button
		And  User click More on action column of "PROL_TestIntegrationProperty1" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "PROL_TestIntegrationProperty1" should not be listed under the "Custom Properties" section in the Available Properties Panel

	@TC11 @TC12 @TC14 @TC25 @TC27
	Scenario: Check if the user is able to add data to the integration attribute in the property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		Then Jira project items popup should be displayed for:
			| Attribute Name | Integration Property          | Application |
			| Actork         | PROL_TestIntegrationProperty1 | Jira        |
		When User selects the following Jira items:
			| Dashboard   |
			| Discussions |
		And  User click "Select" button
		Then Jira project items should be displayed under Integration property "PROL_TestIntegrationProperty1"
			| Dashboard   |
			| Discussions |
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		When User unselects the following Jira items:
			| Dashboard   |
			| Discussions |
		When User selects the following Jira items:
			| Notifications |
			| Reports       |
		And  User click "Select" button
		Then Jira project items should be displayed under Integration property "PROL_TestIntegrationProperty1"
			| Notifications |
			| Reports       |

	@TC13
	Scenario: Check if the user is able to delete the integration attribute data from the property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		Then Jira project items popup should be displayed for:
			| Attribute Name | Integration Property          | Application |
			| Actork         | PROL_TestIntegrationProperty1 | Jira        |
		When User selects the following Jira items:
			| Dashboard   |
			| Discussions |
		And  User click "Select" button
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "PROL_TestIntegrationProperty1" should be
			| Dashboard   |
			| Discussions |
		And  User click "Properties" button
		Then Jira project items should be displayed under Integration property "PROL_TestIntegrationProperty1"
			| Dashboard   |
			| Discussions |
		And  User clicks the delete button for "PROL_TestIntegrationProperty1" integration property
		Then Jira project items should be empty under Integration property "PROL_TestIntegrationProperty1"

	@TC20
	Scenario: Check whether the user is able to add different data for the same integration attribute in different components

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "ProlaborateMDG" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Module" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Attributes"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		When User selects the following Jira items:
			| Dashboard   |
			| Discussions |
		And  User click "Select" button
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "PROL_TestIntegrationProperty1" should be
			| Dashboard   |
			| Discussions |

		And  User expand the "Charts1"
		And  Select artifact in repository browser "Module1"
		And  User click "Properties" button
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		When User selects the following Jira items:
			| Reviews |

		And  User click "Select" button
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "PROL_TestIntegrationProperty1" should be
			| Reviews |

	@TC21
	Scenario: View the added integration attribute and check whether its details are displayed properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "PROL_TestIntegrationProperty1" property in property window
		Then Jira project items popup should be displayed for:
			| Attribute Name | Integration Property          | Application |
			| Actork         | PROL_TestIntegrationProperty1 | Jira        |
		When User selects the following Jira items:
			| Dashboard   |
		And  User click "Select" button
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "PROL_TestIntegrationProperty1" should be
			| Dashboard   |
		And  User click "Dashboard" link
		Then Validate user should navigate to appropriate page "Dashboard"

	@TC23
	Scenario: Check if the user is unable to export the integration attribute

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button
		And  User click More on action column of "PROL_TestIntegrationProperty1" CustomProperties
		Then dropdown should display following values:
			| Delete |
		And  User click More on action column of "demo" CustomProperties
		Then dropdown should display following values:
			| Export |
			| Delete |

	@TC24
	Scenario: Disable the write option for the integration attribute and check whether the user is able to perform write operations

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User removes write access from specific property "PROL_TestIntegrationProperty1" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Add button should not be displayed for property in property window "PROL_TestIntegrationProperty1"

	@TC26
	Scenario: Hide the integration attribute from the Form Designer and check whether it is displayed in the property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Integration Property" button
		And  User enter "TestIntegrationProperty1" into "Name *"
		And  User open Application * dropdown
		And  User select from dropdown "Jira"
		And  User open Project * dropdown
		And  User select from dropdown "Jira"
		And  User open Item Type * dropdown
		And  User select from dropdown "Task"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "PROL_TestIntegrationProperty1" into "Custom Properties"
		And  User hides specific property "PROL_TestIntegrationProperty1" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "PROL_TestIntegrationProperty1" should not be listed in Element Overview Page