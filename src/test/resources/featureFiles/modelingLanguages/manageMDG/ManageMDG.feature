#Author: Kirankumar

Feature: Add, Delete, Update MDG Testcases

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC38
	Scenario: Check if the user is able to add the built in MDG successfully

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User open Choose from existing MDG dropdown
		And  User select from dropdown "ArchiMate2"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "ArchiMate2"
		And  Close Configure window
		Then MDG "ArchiMate2" should be listed in the MDG table

	@TC02 @TC04 @TC38
	Scenario: Check if the user is able to add custom MDG

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "VF-IOT.xml"
		And  User enter "VF" into "Name *"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "VF"
		And  Close Configure window
		Then MDG "VF" should be listed in the MDG table
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "VF-IOT.xml"
		And  User enter "VF1" into "Name *"
		And  User click "Save" button
		Then PB Alert message "The Modeling Language you are trying to add already exists!" should be displayed

	@TC03 @TC19 @TC20 @TC21
	Scenario: Check if the user is not allowed to add a MDG if the dependency is not added

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "ArchiMate 3.1" MDG
		And  User click "Delete" button
		Then Confirmation popup should be shown
		Then Confirmation popup should contain title "Delete Modeling Language"
		Then Confirmation popup should contain text "Are you sure you want to delete this Modeling Language?"
		And  User click "Delete" in model window
		Then PB Alert message "Modeling language deleted successfully!" should be displayed
		Then MDG "ArchiMate 3.1" should not be listed in the MDG table
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "InheritedMDG_of ArchiMate3.xml"
		And  User enter "Test" into "Name *"
		And  User click "Save" button
		Then MDG import error message should be displayed

	@TC05
	Scenario: Check if the user is not allowed to add the MDG with Same Name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "VF-IOT.xml"
		And  User enter "ArchiMate" into "Name *"
		And  User click "Save" button
		Then "Name *" input field should display error message "MDG Name already exists"

	@TC06
	Scenario: Check if the user is allowed to add the MDG if the dependency is already added

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "InheritedMDG_of ArchiMate3.xml"
		And  User enter "Test" into "Name *"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "Test"
		And  Close Configure window
		Then MDG "Test" should be listed in the MDG table

	@TC07
	Scenario: Check if the user is allowed to add the MDG as Inactive

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User open Choose from existing MDG dropdown
		And  User select from dropdown "ArchiMate2"
		And  User disable the "MDG Status" toggle
		And  User click "Save" button
		Then MDG added success modal should be displayed for "ArchiMate2"
		And  Close Configure window
		Then MDG "ArchiMate2" should be listed in the MDG table
		Then Status should be displayed Inactive in table for MDG "ArchiMate2"

	@TC08 @TC09
	Scenario: Check if the user is allowed to add the MDG when Attributes of Base Stereotypes excluded

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "TestTeam.xml"
		And  User enter "TestTeam" into "Name *"
		And  User disable the "Properties of Base Stereotype" toggle
		And  User click "Save" button
		Then MDG added success modal should be displayed for "TestTeam"
		And  Close Configure window
		Then MDG "TestTeam" should be listed in the MDG table
		And  User click More on action column of "TestTeam" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "TestComponent2" StereotypeProfile
		Then The "BPMN2.0:Activity Attributes" group should not be displayed in the form

	@TC10 @TC11
	Scenario: Check if the User is allowed to add the MDG When Technology Attributes Group is hidden

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "TestTeam.xml"
		And  User enter "TestTeam" into "Name *"
		And  User disable the "Technology Properties Group" toggle
		And  User click "Save" button
		Then MDG added success modal should be displayed for "TestTeam"
		And  Close Configure window
		Then MDG "TestTeam" should be listed in the MDG table
		And  User click More on action column of "TestTeam" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "TestComponent2" StereotypeProfile
		And  User hide "Basic Attributes" Form Designer group
		Then Form Designer group "TestTeam::TestComponent2 Attributes" should be hidden

	@TC12 @TC13
	Scenario: Check if the user is allowed to add the MDG when Inherited Attributes Group is hidden

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "TestTeam.xml"
		And  User enter "TestTeam" into "Name *"
		And  User disable the "Inherited Properties Group" toggle
		And  User click "Save" button
		Then MDG added success modal should be displayed for "TestTeam"
		And  Close Configure window
		Then MDG "TestTeam" should be listed in the MDG table
		And  User click More on action column of "TestTeam" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "TestComponent2" StereotypeProfile
		And  User hide "Basic Attributes" Form Designer group
		Then Form Designer group "BPMN2.0::Activity Attributes" should be hidden

	@TC14 @TC15 @TC16
	Scenario: Check if all the default profile settings are enabled by default

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		Then all Default Profile Settings toggles should be enabled by default
		Then Existing MDG radio button should be selected and status should be active by default

	@TC17 @TC18
	Scenario: Check if the Configure Stereotype modal dialog appears when an MDG is added

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User open Choose from existing MDG dropdown
		And  User select from dropdown "ArchiMate2"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "ArchiMate2"
		And  User click "Configure Stereotypes" button
		Then User should be redirected to the Stereotypes page "Default Profile"

	@TC24
	Scenario: Verify Technology Attributes appear under "Other Attributes" after MDG deletion.

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |

	@TC25 @TC28
	Scenario: Verify hidden attributes appear in the Attribute window after MDG deletion.

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hides specific property "adHoc" in form designer
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "adHoc" should be listed under "Other Attributes" in Element Overview Page
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Delete" button
		And  User click "Delete" in model window
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attribute "adHoc" should be listed under "Other Attributes" in Element Overview Page

	@TC26
	Scenario: Check if we are able to hide Basic Attribute Group in the Form Designer

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hide "Basic Attributes" Form Designer group
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| BPMN2.0::Activity Attributes |
			| Custom Properties            |
			| Other Attributes             |

	@TC27
	Scenario: Check if we are able to hide the Technology Attribute Group in the Form Designer

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hide "BPMN2.0::Activity Attributes" Form Designer group
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| Basic Attributes  |
			| Custom Properties |
			| Other Attributes  |

	@TC29
	Scenario: Check if we are able to hide the inherited attribute group in the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "TestTeam.xml"
		And  User enter "TestTeam" into "Name *"
		And  User click "Save" button
		And  Close Configure window
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "MDG"
		And  Select artifact in repository browser "test component 2"
		Then Attributes page should contain only
			| Basic Attributes                    |
			| TestTeam::TestComponent2 Attributes |
			| BPMN2.0::Activity Attributes        |
			| TestTeam::TestComponent1 Attributes |
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hide "BPMN2.0::Activity Attributes" Form Designer group
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "MDG"
		And  Select artifact in repository browser "test component 2"
		Then Attributes page should contain only
			| Basic Attributes                    |
			| TestTeam::TestComponent2 Attributes |
			| Other Attributes                    |
			| TestTeam::TestComponent1 Attributes |

	@TC30
	Scenario: Check if we are not allowed to remove all the Attribute Groups

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts1"
		And  Select artifact in repository browser "Module1"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		Then Only Basic Attributes group should have its delete button disabled
		Then only Basic Attributes group should remain

	@TC31
	Scenario: Check if we are not allowed to save Form Designer when there is no attribute in the Group

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts1"
		And  Select artifact in repository browser "Module1"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User remove "Custom Attributes" Form Designer group
		And  User remove "Prolaborate::Module Attributes" Form Designer group
		And  User remove "Name" from Form designer
		And  User remove "Notes" from Form designer
		And  User remove "Author" from Form designer
		And  User remove "BaseType" from Form designer
		And  User click "Save" button
		Then PB Alert message "You cannot create an empty Group! Please add some properties" should be displayed

	@TC34 @TC35 @TC36 @TC37
	Scenario: Validating update group and attribute name and help text

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User update the Attributes group name label text of "Basic Attributes" to "Test Attributes"
		And  User update the Attributes group name help text of "Basic Attributes" to "Help Attributes"
		And  User update the Attribute name label text of "Name" to "UserName"
		And  User update the Attribute name help text of "Name" to "Help User"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| Test Attributes              |
			| BPMN2.0::Activity Attributes |
			| Custom Properties            |
			| Other Attributes             |
		And  User click "Properties" button
		Then Proper text should shown on the mouse hovering "Test Attributes" help icon "Help Attributes"
		Then Proper text should shown on the mouse hovering "UserName" help icon "Help User"

	@TC39
	Scenario: Check if the list shows all the built-in MDGs if the Repository is automatically configured

		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User click "Add Repository" button
		And  Create Repository with:
			| Repository Name | Demo Repository       |
			| Model Name      | ea_db_automation      |
			| Protocol        | https                 |
			| Server          | meta-ea.sparxsaas.com |
			| Port            | 443                   |
			| Model Security  | Enabled               |
			| UserID          | admin                 |
			| Password        | password              |
		And  User click "Save" button
		And  User click "Configure Automatically" in model window
		Then Configuration should be configured successfully
		And  User click "Open Repository" in model window
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		Then Modeling Languages table should list only:
			| ArchiMate                |
			| ArchiMate 3.1            |
			| ArchiMate2               |
			| BPMN 1.1                 |
			| BPMN 2.0                 |
			| BPMN1.0                  |
			| Prolaborate              |
			| Prolaborate UML Extended |
			| SysML1.4                 |
			| Whiteboard               |

	@TC40 @TC41 @TC42 @TC43 @TC44 @TC45 @TC47 @TC48
	Scenario: Validating MDG table

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Add Modeling Language" button
		And  User open Choose from existing MDG dropdown
		And  User select from dropdown "ArchiMate2"
		And  User enter MDG description "This is Built-In MDG"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "ArchiMate2"
		And  Close Configure window
		And  User click "Add Modeling Language" button
		And  User select Upload MDG radio button
		And  User uploads the modeling language file "VF-IOT.xml"
		And  User enter "VF" into "Name *"
		And  User enter MDG description "This is Custom MDG"
		And  User click "Save" button
		Then MDG added success modal should be displayed for "VF"
		And  Close Configure window
		Then User validates the "Modeling Language" table
			| Modeling Language Name   | Description                                                       | Type     | Version | Profiles | Status |
			| APM_MDG                  |                                                                   | Custom   | 0.8     | 1        | Active |
			| ArchiMate                | Enterprise architecture modeling using the ArchiMate language.    | Built-In | 1.0     | 1        | Active |
			| ArchiMate 3.1            | MDG Technology for ArchiMate 3.1                                  | Built-In | 1       | 1        | Active |
			| BOE-MDG                  |                                                                   | Custom   | 4.8     | 0        | Active |
			| BPMN 1.1                 | Business process modeling using the BPMN 1.1 notation.            | Built-In | 1.5.6   | 1        | Active |
			| BPMN 2.0                 | Business process modeling using the BPMN 2.0 notation.            | Built-In | 1.0.7   | 1        | Active |
			| BPMN1.0                  | Business process modeling using the BPMN 1.0 notation.            | Built-In | 1.4.7   | 1        | Active |
			| K7_MDG                   |                                                                   | Custom   | 0.4     | 1        | Active |
			| Prolaborate              | Prolaborate UML Base                                              | Built-In | 1.1     | 1        | Active |
			| Prolaborate UML Extended | Prolaborate UML Base Extended                                     | Built-In | 1.1     | 1        | Active |
			| ProlaborateMDG           |                                                                   | Custom   | 1.30    | 1        | Active |
			| SysML1.4                 | SysML Profile for EA                                              | Built-In | 1.0     | 1        | Active |
			| TEA                      |                                                                   | Custom   | 1.0     | 1        | Active |
			| Whiteboard               | Shapes and lines for use with hand-drawn and whiteboard diagrams. | Built-In | 1       | 1        | Active |
			| ArchiMate2               | This is Built-In MDG                                              | Built-In | 2.1.1   | 1        | Active |
			| VF                       | This is Custom MDG                                                | Custom   | 1.11    | 1        | Active |
		When User clicks "Profiles" column value for Modeling Language "ArchiMate"
		Then User should be redirected to the MDG Profiles page "ArchiMate"

	@TC51 @TC52 @TC53
	Scenario: Validating Update MDG table

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click Edit on action column of "ArchiMate" MDG
		And  User enter "Updated" into "Name *"
		And  User enter MDG description "This is Built-In MDG"
		And  User disable the "MDG Status" toggle
		And  User click "Update" button
		Then User validates the "Modeling Language" table
			| Modeling Language Name   | Description                                                       | Type     | Version | Profiles | Status   |
			| APM_MDG                  |                                                                   | Custom   | 0.8     | 1        | Active   |
			| Updated                  | This is Built-In MDG                                              | Built-In | 1.0     | 1        | Inactive |
			| ArchiMate 3.1            | MDG Technology for ArchiMate 3.1                                  | Built-In | 1       | 1        | Active   |
			| BOE-MDG                  |                                                                   | Custom   | 4.8     | 0        | Active   |
			| BPMN 1.1                 | Business process modeling using the BPMN 1.1 notation.            | Built-In | 1.5.6   | 1        | Active   |
			| BPMN 2.0                 | Business process modeling using the BPMN 2.0 notation.            | Built-In | 1.0.7   | 1        | Active   |
			| BPMN1.0                  | Business process modeling using the BPMN 1.0 notation.            | Built-In | 1.4.7   | 1        | Active   |
			| K7_MDG                   |                                                                   | Custom   | 0.4     | 1        | Active   |
			| Prolaborate              | Prolaborate UML Base                                              | Built-In | 1.1     | 1        | Active   |
			| Prolaborate UML Extended | Prolaborate UML Base Extended                                     | Built-In | 1.1     | 1        | Active   |
			| ProlaborateMDG           |                                                                   | Custom   | 1.30    | 1        | Active   |
			| SysML1.4                 | SysML Profile for EA                                              | Built-In | 1.0     | 1        | Active   |
			| TEA                      |                                                                   | Custom   | 1.0     | 1        | Active   |
			| Whiteboard               | Shapes and lines for use with hand-drawn and whiteboard diagrams. | Built-In | 1       | 1        | Active   |

	@TC59 @TC60 @TC61 @TC62 @TC63
	Scenario: Validating Tagged Value Settings

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Tagged Values" button
		And  User select Show only for unrecognized Stereotypes radio button
		And  User click "Save" button
		Then PB Alert message "Tagged Values setting updated successfully!" should be displayed
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actor"
		Then Attributes page should contain only
			| Basic Attributes |

		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Tagged Values" button
		And  User select Show all Stereotypes radio button
		And  User click "Save" button
		Then PB Alert message "Tagged Values setting updated successfully!" should be displayed
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actor"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |
			












