#Author: Kirankumar

Feature: Manage Custom Properties Testcases - Custom Property

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC02 @TC03 @TC04 @TC05 @TC08 @TC09 @TC10 @TC18
	Scenario: Add integration attribute and check whether it is added properly or not

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button
#	@TC01
		Then PB Alert message "Custom property created successfully!" should be displayed
#	@TC02
		Then User validates the "Custom Properties" table
			| Property Name      | Classification      | Type |
			| TestCustomProperty | EA Custom Attribute | Enum |
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
#	@TC18
		Then The "TestCustomProperty" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
#	@TC03 @TC04
		Then The property "TestCustomProperty" should be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
#	@TC09
		Then Attribute "TestCustomProperty" should be listed under "Custom Properties" in Element Overview Page
		And  User click "Properties" button
#	@TC10
		Then Attribute "TestCustomProperty" should be displayed under "Custom Properties" in Properties window
		And  User click "Open Form Designer" button
		And  User remove "TestCustomProperty" from Form designer
#	@TC05
		Then The property "TestCustomProperty" should not be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		And  User click "Custom Properties" button
#	@TC08
		Then The "TestCustomProperty" should be listed under the "Custom Properties" section in the Available Properties Panel

	@TC06 @TC14
	Scenario: Check whether the user is able to add multiple EA attributes to the Form Designer Configuration Panel

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty1" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty2" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button
		Then User validates the "Custom Properties" table
			| Property Name       | Classification      | Type |
			| TestCustomProperty1 | EA Custom Attribute | Enum |
			| TestCustomProperty2 | EA Custom Attribute | Enum |

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty1" into "Custom Properties"
		And  User drag and drop the custom property "TestCustomProperty2" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select "2" from "TestCustomProperty1" dropdown in property window
		And  User select "3" from "TestCustomProperty2" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "TestCustomProperty1" should be
			| 2 |
		Then In element overview page attribute value of "TestCustomProperty2" should be
			| 3 |

	@TC07
	Scenario: Check whether the user can add more than one Custom Property with the same name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button
		Then "Name *" input field should display error message "A property with the same Name already exists. Please try a different Name"

	@TC11 @TC12 @TC19
	Scenario: Assign value to the Custom Property in Property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select "2" from "TestCustomProperty" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh
#	@TC11
		Then In element overview page attribute value of "TestCustomProperty" should be
			| 2 |

		And  User click "Properties" button
#	@TC19
		Then Dropdown "TestCustomProperty" in property window should displayed "2" value
		And  User select "3" from "TestCustomProperty" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh
#	@TC12
		Then In element overview page attribute value of "TestCustomProperty" should be
			| 3 |

	@TC15
	Scenario: Remove the EA attribute from the Form Designer and check whether it is removed from the property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should be displayed under "Custom Properties" in Properties window
		And  User click "Open Form Designer" button
		And  User remove "TestCustomProperty" from Form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should not be displayed under "Custom Properties" in Properties window

	@TC16 @TC17
	Scenario: Delete the EA attribute from the custom property and check whether it is reflected in the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should be displayed under "Custom Properties" in Properties window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click More on action column of "TestCustomProperty" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		Then The property "TestCustomProperty" should be displayed under the "Custom Properties" group in Form Designer Configuration Panel

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should be displayed under "Custom Properties" in Properties window

	@TC20
	Scenario: Check whether the user is able to add different data for the same EA attribute in different components

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "ProlaborateMDG" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Module" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Attributes"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select "2" from "TestCustomProperty" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh

		And  User expand the "Charts1"
		And  Select artifact in repository browser "Module1"
		And  User click "Properties" button
		And  User select "3" from "TestCustomProperty" dropdown in property window
		And  User click "Save" button

		And  User performs browser action Refresh
		Then In element overview page attribute value of "TestCustomProperty" should be
			| 3 |

		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then In element overview page attribute value of "TestCustomProperty" should be
			| 2 |

	@TC22 @TC23
	Scenario: Export and Import Custom Property

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click More on action column of "demo" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-demo.xml" should be available within 5 seconds
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  User click "Import" button
		And  Upload the exported properties file "CustomAttribute-demo.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type |
			| demo          | EA Custom Attribute | Enum |

	@TC24 @TC25
	Scenario: Disable the write option for the EA attribute and check whether the user is able to perform write operations

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User removes write access from specific property "TestCustomProperty" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Property "TestCustomProperty" value should be shown "1" in property window read only mode

		And  User click "Open Form Designer" button
		And  User give write access from specific property "TestCustomProperty" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button

		And  User select "3" from "TestCustomProperty" dropdown in property window
		And  User click "Save" button

		And  User performs browser action Refresh
		Then In element overview page attribute value of "TestCustomProperty" should be
			| 3 |

	@TC26 @TC27
	Scenario: Hide the EA attribute from the Form Designer and check whether it is displayed in the property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestCustomProperty" into "Custom Properties"
		And  User hides specific property "TestCustomProperty" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should not be displayed under "Custom Properties" in Properties window

		And  User click "Open Form Designer" button
		And  User shows specific property "TestCustomProperty" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Attribute "TestCustomProperty" should be displayed under "Custom Properties" in Properties window

	@TC29
	Scenario: Delete the EA attribute and check whether it is removed from the custom property list

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User enter "1,2,3,4,5,6" into "Values"
		And  User enter "1" into "Default Value"
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "TestCustomProperty" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click More on action column of "TestCustomProperty" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "PROL_TestIntegrationProperty1" should not be listed under the "Custom Properties" section in the Available Properties Panel
