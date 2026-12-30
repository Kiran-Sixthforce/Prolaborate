#Author: Kirankumar

Feature: Manage Connector Properties Testcases - Connector Property

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01
	Scenario: Verify the connector option is displayed in Add Property dropdown list

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		Then Dropdown should contain "Add Connector Property"

	@TC02
	Scenario: Verify the Connector Attributes page opens properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		Then "Create Connector Property" page should be displayed
		And  User should see the following fields in Connector Attributes page
			| Name *                    |
			| Description               |
			| Connector Stereotype *    |
			| Direction                 |
			| How do you want to build? |
			| Target Selection          |

	@TC03
	Scenario: Verify the Connector Attributes fields have proper field validation

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User click "Next" button
		Then Mandatory field validation message should be displayed in model window footer
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		Then "Name *" input field should display error message "Connector name cannot be blank"
		And  User enter "TestConnector" into "Name *"
		And  User click "Save" button
		Then "Connector Stereotype *" input field should display error message "Connector stereotype cannot be blank"

	@TC04 @TC05 @TC06
	Scenario: Verify the dropdown suggestions based on search keyword

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User select "Enterprise Architecture Model" from source selection
		Then User searches "BelongsTo" in "Connector Stereotype *" dropdown and verifies matching suggestions
		Then User searches "Activity" in "SpecifySStereotype" dropdown and verifies matching suggestions
		Then User searches "Activity" in "SpecifyTType" dropdown and verifies matching suggestions

	@TC07 @TC08 @TC15 @TC16 @TC17 @TC18 @TC19 @TC21
	Scenario: Verify the Connector is created properly as mentioned in Create Connector Attributes in Prolaborate

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
#	@TC15
		Then PB Alert message "Custom property created successfully!" should be displayed
#	@TC16
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type               |
			| TestConnector | Connector Attribute | Connector_Designer |
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
#	@TC17
		Then The "TestConnector" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
#	@TC18
		Then The property "TestConnector" should be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "TestConnector" should be listed under "Custom Properties" in Element Overview Page
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
#	@TC08
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User remove "TestConnector" from Form designer
#	@TC19
		Then The property "TestConnector" should not be displayed under the "Custom Properties" group in Form Designer Configuration Panel
		And  User click "Custom Properties" button
#	@TC21
		Then The "TestConnector" should be listed under the "Custom Properties" section in the Available Properties Panel

	@TC09
	Scenario: Verify the Target-to-Source direction is created properly in Prolaborate

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User select Outgoing radio button
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type               |
			| TestConnector | Connector Attribute | Connector_Designer |
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		Then The "TestConnector" should be listed under the "Custom Properties" section in the Available Properties Panel
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "TestConnector" should be listed under "Custom Properties" in Element Overview Page
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source                | Connector Property | Target | Direction |
			| BPMN Activity element | Association        | Actork | from      |

	@TC20
	Scenario: Check whether the user is able to add multiple Connector Attributes to the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "APM::BelongsTo"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		Then User validates the "Custom Properties" table
			| Property Name  | Classification      | Type               |
			| TestConnector1 | Connector Attribute | Connector_Designer |
			| TestConnector2 | Connector Attribute | Connector_Designer |

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector1" into "Custom Properties"
		And  User drag and drop the custom property "TestConnector2" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "TestConnector1" should be listed under "Custom Properties" in Element Overview Page
		Then Attribute "TestConnector2" should be listed under "Custom Properties" in Element Overview Page

	@TC14
	Scenario: Verify the Create Connector Attributes page has a Cancel button and it works properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		Then "Create Connector Property" page should be displayed
		And  User click "Cancel" button
		Then "Modeling Languages" page should be displayed

	@TC22 @TC23
	Scenario: Disable the write option for the property and check whether the user is able to perform write operations

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User removes write access from specific property "TestConnector" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Add button should not be displayed for property in property window "TestConnector"

		And  User click "Open Form Designer" button
		And  User give write access from specific property "TestConnector" in form designer
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

	@TC24 @TC25 @TC26 @TC27 @TC28 @TC57
	Scenario: Verify that the confirmation modal dialog appears when the user clicks Remove

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

		And  User click "Properties" button
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		Then Confirmation popup should be shown
		Then Confirmation popup should contain title "Remove Connector"
		Then Confirmation popup should contain text "Are you sure you want to remove this BPMN Activity element connector?"
		And  User click "Cancel" in model window
		Then Connected items should be displayed under Connector property "TestConnector"
			| BPMN Activity element |
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		And  User click "Delete" in model window
		Then Property window Alert message "Saved successfully!" should be displayed
		Then Connected items should be empty under Connector property "TestConnector"

	@TC31 @TC83
	Scenario: Verify that the Delete option is shown for query-based Connector Attributes

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

		And  User click "Properties" button
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		Then Confirmation popup should be shown
		Then Confirmation popup should contain title "Remove Connector"
		Then Confirmation popup should contain text "Are you sure you want to remove this BPMN Activity element connector?"
		And  User click "Cancel" in model window
		Then Connected items should be displayed under Connector property "TestConnector"
			| BPMN Activity element |
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		And  User click "Delete" in model window
		Then Property window Alert message "Saved successfully!" should be displayed
		Then Connected items should be empty under Connector property "TestConnector"
		And  User click "Properties" button
		And  User select "Traceability" from dropdown in Properties window header
		Then User should see "No Traceability found." message in Traceability panel

	@TC34
	Scenario: Check if the deleted Connectors are no longer shown in Traceability

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		And  User click "Properties" button
		And  User select "Traceability" from dropdown in Properties window header
		Then User validates the following relationships in Traceability panel
			| Connector Property | Direction | Related Element       |
			| Association        | to        | BPMN Activity element |
		And  User select "Properties" from dropdown in Properties window header
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		And  User click "Delete" in model window
		Then Property window Alert message "Saved successfully!" should be displayed
		And  User select "Traceability" from dropdown in Properties window header
		Then User should see "No Traceability found." message in Traceability panel

	@TC37 @TC42
	Scenario: Check if the deleted Connector options are no longer shown in the public URL share

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User click "Skip Report" in model window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		And  User click "Share" button
		And  User click "CopyIcon" icon

		And  User click "Properties" button
		And  User clicks the remove button for "BPMN Activity element" connector property in property window
		And  User click "Delete" in model window
		Then Property window Alert message "Saved successfully!" should be displayed

		And  Sign out the user
		And  Get copy url link
		Then In element overview page attribute value of "TestConnector" should be empty

	@TC40 @TC41 @TC52
	Scenario: Create a Connector Property from the Custom Property page and check whether the "Choose Report from List" modal window appears

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User selects "Multiple_Stereotype" from the Report selection popup
		And  User click "Use Report" button
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Next" button
		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type               |
			| TestConnector | Connector Attribute | Connector_Designer |
		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table
			| Name                | Report Used In |
			| Multiple_Stereotype | 1              |

	@TC43
	Scenario: Create a Connector Property and check whether it is created automatically in Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table
			| Name          | Type     | Status |
			| TestConnector | Designer | Active |

	@TC44 @TC45
	Scenario: Check if the created Connector Property can be edited from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click Edit on action column of "TestConnector" ReportConfiguration
		And  Update the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" button
		Then PB Alert message "Report updated successfully!" should be displayed
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		And  User click "Properties" button
		Then Connected items should be empty under Connector property "TestConnector"
		And  User clicks the add button for "TestConnector" property in property window
		Then User validates the "Search Result Table" table
			| Name      |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |

	@TC46
	Scenario: Check if the user is able to update the placeholder value of Connector Properties from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = '<#PackageName#>')
		"""
		And  User click "Save" button
		And  User enter placeholder value of "PackageName" is "Local test Package"
		And  User click "Save" in model window
		And  User click "Save" button

		And  User click View on action column of "TestConnector" CustomProperties
		And  User clear query variable value for placeholder "PackageName"

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click Edit on action column of "TestConnector" ReportConfiguration
		And  User click "Execute" button
		And  User enter placeholder value of "PackageName" is "Charts1"
		And  User click "Save Value" in model window
		And  User click "Close" in model window
		And  User click "Save" button
		Then PB Alert message "Report updated successfully!" should be displayed
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		And  User click "Properties" button
		Then Connected items should be empty under Connector property "TestConnector"
		And  User clicks the add button for "TestConnector" property in property window
		Then User validates the "Search Result Table" table
			| Name      |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |

	@TC47 @TC49
	Scenario: Check if the user is able to delete the used Connector Properties from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table
			| Name          | Report Used In |
			| TestConnector | 1              |
		And  User select checkbox of "TestConnector" in table
		And  User click "Delete" button
		And  User click "Delete Anyway" in model window
		Then PB Alert message "Unable to delete the selected report configuration which is used as a reference. Please remove the reference to delete." should be displayed

	@TC48
	Scenario: Delete the Connector Properties from Custom Property and check whether they are removed from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window
		Then PB Alert message "Custom property deleted successfully!" should be displayed

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table
			| Name          |
			| TestConnector |

	@TC63
	Scenario: Apply an invalid query and check whether the Connector Properties property displays the proper message

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = Charts1)
		"""
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		Then Proper message should display for no data "No search results found! Alter your search term and try again"

	@TC65
	Scenario: Create a query with a base type and stereotype and check whether the stereotype icon is displayed properly in the Connector Properties list

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type as basetype, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector1" into "Custom Properties"
		And  User drag and drop the custom property "TestConnector2" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector2" property in property window
		Then User validates element icons in search results
			| ElementName | BaseType    | ExpectedIcon |
			| Module1     | Component   | true         |
			| ProlTask1   | Requirement | true         |
			| ProlTask2   | Requirement | true         |

		And  User click "Cancel" in model window
		And  User clicks the add button for "TestConnector1" property in property window
		Then User validates element icons in search results
			| ElementName | BaseType | ExpectedIcon |
			| Module1     |          | false        |
			| ProlTask1   |          | false        |
			| ProlTask2   |          | false        |

	@TC66
	Scenario: Click on the element listed in the Connector Properties property and check whether it redirects properly to the Element Overview page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |
		When User clicks the target element "BPMN Activity element" in traceability
		Then "BPMN Activity element" page should be displayed

	@TC67
	Scenario: Click on the element and check whether it shows all connected elements from different packages

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Charts1" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "Module1" in table
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target  | Direction |
			| Actork | Association        | Module1 | to        |
		When User clicks the target element "Module1" in traceability
		Then "Module1" page should be displayed

	@TC68 @TC69 @TC70 @TC72
	Scenario: Export Connector Properties and check whether they are exported properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click More on action column of "TestConnector1" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector1.xml" should be available within 5 seconds

		And  User select checkbox of "TestConnector1" in table
		And  User select checkbox of "TestConnector2" in table
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-All.xml" should be available within 5 seconds

		And  User performs browser action Refresh
		And  User click More on action column of "TestConnector1" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector1.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name  | Classification      | Type               |
			| TestConnector1 | Connector Attribute | Connector_Designer |

		And  User select checkbox of "TestConnector1" in table
		And  User select checkbox of "TestConnector2" in table
		And  User click "Delete" button
		And  User click "Delete Anyway" in model window

		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-All.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name  | Classification      | Type               |
			| TestConnector1 | Connector Attribute | Connector_Designer |
			| TestConnector2 | Connector Attribute | Connector_Designer |

	@TC73 @TC74
	Scenario: Check whether the user is able to import Connector Properties without the respective Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector.xml" should be available within 5 seconds
		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Delete" button
		And  User click "Delete" in model window

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click More on action column of "TestConnector" ReportConfiguration
		And  User click "Export" button

		And  User click More on action column of "TestConnector" ReportConfiguration
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  User performs browser action Refresh

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector.xml"
		And  User click "Import" in model window
		Then PB Alert message "The Attribute(s) appropriate Report Configuration not Found." should be displayed

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click "Import" button
		And  Upload the downloaded properties file "ExportProfile-TestConnector.xml"
		And  User click "Import" in model window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type               |
			| TestConnector | Connector Attribute | Connector_Designer |

	@TC75
	Scenario: Check whether the user is able to import already existing Connector Properties with Different name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector.xml" should be available within 5 seconds
		And  User rename the downloaded file "CustomAttribute-TestConnector.xml" to "Update.xml"
		And  User click "Import" button
		And  Upload the downloaded properties file "Update.xml"
		And  User click "Import" in model window
		Then PB Alert message "Import aborted. The custom properties already exists in the repository." should be displayed

	@TC76
	Scenario: Check whether the user is able to import Connector Properties with an already existing name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector.xml" should be available within 5 seconds
		And  User performs browser action Refresh
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector.xml"
		And  User click "Import" in model window
		Then PB Alert message "Import aborted. The custom properties already exists in the repository." should be displayed

	@TC77 @TC78 @TC79
	Scenario: Check whether the user is able to bulk import Connector Properties with an already existing name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User select checkbox of "TestConnector1" in table
		And  User select checkbox of "TestConnector2" in table
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-All.xml" should be available within 5 seconds

		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-All.xml"
		And  User click "Import" in model window
		Then PB Alert message "Import aborted. The custom properties already exists in the repository." should be displayed

		And  User click "Delete" button
		And  User click "Delete Anyway" in model window

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click More on action column of "TestConnector1" ReportConfiguration
		And  User click "Export" button
		And  User click More on action column of "TestConnector2" ReportConfiguration
		And  User click "Export" button

		And  User select checkbox of "TestConnector1" in table
		And  User select checkbox of "TestConnector2" in table
		And  User click "Delete" button
		And  User click "Delete Anyway" in model window
		And  User performs browser action Refresh

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-All.xml"
		And  User click "Import" in model window
		Then PB Alert message "The Attribute(s) appropriate Report Configuration not Found." should be displayed

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		And  User click "Import" button
		And  Upload the downloaded properties file "ExportProfile-TestConnector1.xml"
		And  User click "Import" in model window
		And  User performs browser action Refresh

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-All.xml"
		And  User click "Import" in model window
		Then PB Alert message "One or More Attribute(s) appropriate Report Configuration not Found.Please refer Log to know failed Attributes" should be displayed

	@TC89
	Scenario: Check if columns used in the query are not shown in the Add Connector page report when the "hide" prefix is used

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as hide_Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button

		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Reports" widget
		And  User selects "TestConnector" from the Report selection popup
		And  User click "Use Report" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate table should be contain "author, documentation, name, type" columns

	@TC90 @TC92
	Scenario: Check if pagination works properly on the Add Connector page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User select "Application Inventory" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		Then Pagination option should be shown
		Then Validate the user can able to change pagination value to 30
		Then Validate the user limit is reached 30 then balance user is shown in next page
		Then Validate Next and previous should be shown
		Then Validate next and previous button redirect to respective page
		Then Validate FirstPage FinalPage Option is shown "TC77 Check whether First Page/Final Page Option is Available"
		Then Validate FirstPage FinalPage directs respective page when clicked

	@TC91
	Scenario: Check if the search finds all column values on the Add Connector page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User select "Application Inventory" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		Then Validate table records based on global search "Component"

	@TC93
	Scenario: Check if the user can sort column values on the Add Connector page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User clicks "Name" column to sort "ascending"
		Then Validate "Name" column is sorted in "ascending" order

		And  User clicks "Name" column to sort "descending"
		Then Validate "Name" column is sorted in "descending" order

		And  User clicks "BaseType" column to sort "ascending"
		Then Validate "BaseType" column is sorted in "ascending" order

		And  User clicks "BaseType" column to sort "descending"
		Then Validate "BaseType" column is sorted in "descending" order

	@TC94
	Scenario: Verify All artifacts inside descendant selected packages should be only enable

		And  User click on burger menu
		And  User click on the "Sections" option under Repository Configuration
		And  User click "Remove All" button
		And  User click "Remove Anyway" in model window
		And  User expand the "Enterprise Architecture Model"
		And  User drag and drop the "Application Domains"
		And  User drag and drop the "Local test package"
		And  User click "Configure Access Permission" button
		And  User select Single Access radio button

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User select "Application Inventory" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		Then User validates the following tree nodes state
			| Node Name           | Expected State |
			| Application Domains | Disabled       |
			| Local test package  | Disabled       |

		And  User expand the "Application Domains"
		And  User expand the "Local test package"
		Then User validates the following child nodes state
			| Parent Node         | Expected State |
			| Application Domains | Disabled       |
			| Local test package  | Disabled       |

		And  User expand the "Application Repository"
		And  User expand the "Application Views"
		Then User validates the following child nodes state
			| Parent Node            | Expected State |
			| Application Repository | Disabled       |
			| Application Views      | Disabled       |

		And  User expand the "ApplicationInterfaces"
		And  User expand the "ApplicationServices"
		And  User expand the "ApplicationFunctions"
		Then User validates the following child nodes state
			| Parent Node           | Expected State |
			| ApplicationInterfaces | Disabled       |
			| ApplicationServices   | Disabled       |
			| ApplicationFunctions  | Disabled       |
		And  User expand the "Application Inventory"
		And  User expand the "Business Applications"
		And  User expand the "COTS Applications"
		Then All artifacts inside descendant packages "Application Inventory" should be enabled and all diagrams should be disabled

	@TC97 @TC99
	Scenario: Check if the user can select a package from the browser on the Add Connector page

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User select "Application Inventory" from source selection
		And  User click "Next" button
		And  User click "Save" button

		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User expand the "Application Inventory"
		And  Select artifact in repository browser "Business Applications"
		And  Select artifact in repository browser "COTS Applications"
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh

		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | Business Applications | to        |
			| Actork | Association        | COTS Applications     | to        |

	@TC98
	Scenario: Check if the user can select an element from the browser on the Add Connector page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "BPMN Activity element"
		And  User click "Save" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then User validates the following traceability relationships
			| Source | Connector Property | Target                | Direction |
			| Actork | Association        | BPMN Activity element | to        |

	@TC100 @TC101
	Scenario: Check if the Find in Browser option locates the selected item in the browser

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User find artifact from selected source "BPMN Activity element"
		Then Artifact should be highlighted in browser "BPMN Activity element"
		And  User remove artifact from selected source "BPMN Activity element"
		Then Selected items section should be empty

	@TC103
	Scenario: Check if the user can locate the artifact in the browser using the Find in Browser option from the table

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Connector Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  User open Connector Stereotype * dropdown
		And  User select from dropdown "BPMN2.0::Association"
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User click "Next" button
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "TestConnector" property in property window
		And  User select checkbox of "BPMN Activity element" in table
		And  User click Action Eye icon of "BPMN Activity element" Artifact
		Then Artifact should be highlighted in browser "BPMN Activity element"