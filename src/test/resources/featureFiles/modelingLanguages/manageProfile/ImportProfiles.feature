#Author: Kirankumar

Feature: Manage Profiles Testcases - Import Profile

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01
	Scenario: Check if we are able to navigate to the Import Profiles page from the Actions tab on the MDG list page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Import Profiles" button
		Then "Import Profiles from other Repositories" page should be displayed

	@TC02
	Scenario: Check if we are able to navigate to the Import Profiles page from the Manage Profiles page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button
		Then "Import Profiles from other Repositories" page should be displayed

	@TC03 @TC04 @TC05 @TC06
	Scenario: Check if the Import Profiles page shows all profiles with the same MDG ID and version from other repositories

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button
		Then User validates the "Import Profiles from other Repositories" table
			| Profile Name    | Modeling Language | Repository      |
			| Default Profile | BPMN 2.0          | Test Repository |
			| Test            | BPMN 2.0          | Test Repository |

	@TC07 @TC11
	Scenario: Check if the assigned user groups are not imported when importing the Profile

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User enter "Automation" into "Description"
		And  User open Assigned User Groups dropdown
		And  User select from dropdown "testUserGroup"
		And  User click "Save" button
		And  Close Configure window

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button

		And  User select checkbox of "Test" in table
		And  User click "Import" button
		Then PB Alert message "Profile imported successfully!" should be displayed
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           | Description                 | Assigned User Groups |
			| Test                   | Automation                  |                      |
			| Default ProfileDefault | Default Profile for BPMN2.0 |                      |

		When User click on burger menu
		And  User click on the "User Groups" option under Repository Configuration

		Then User validates the "User Groups" table should not contain
			| Group Name    |
			| testUserGroup |

	@TC08 @TC09 @TC10 @TC21
	Scenario: Check if the "Technology Properties Group" settings are retained when importing the Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button

		And  User select checkbox of "Test" in table
		And  User click "Import" button
		Then PB Alert message "Profile imported successfully!" should be displayed
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Test                   |
			| Default ProfileDefault |

		And  User click Edit on action column of "Test" Profile
		Then "Technology Properties Group" toggle state label should be "Show"
		Then "Properties of Base Stereotype" toggle state label should be "Include"
		Then "Inherited Properties Group" toggle state label should be "Show"

	@TC12 @TC13 @TC14 @TC16
	Scenario: Check if the Hide/Show settings of Attribute Groups in the Form Designer are retained in the imported Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click Copy on action column of "Default ProfileDefault" Profile
		And  User click "Save" button
		And  User click "Configure Stereotypes" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User hide "BPMN2.0::Activity Attributes" Form Designer group
		And  User hides specific property "Name" in form designer
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button

		And  User select checkbox of "Default Profile-Copy" in table
		And  User click "Import" button
		And  User click "Default Profile-Copy" link
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		Then Form Designer group "BPMN2.0::Activity Attributes" should be hidden
		Then Form Designer property "Name" should be hidden
		Then Following From Designer Groups should be shown:
			| Basic Attributes             |
			| BPMN2.0::Activity Attributes |
			| Custom Properties            |
		And  User performs browser action Back
		And  User click FormDesigner on action column of "ChoreographyModel" StereotypeProfile
		Then Following From Designer Groups should be shown:
			| Basic Attributes                       |
			| BPMN2.0::CollaborationModel Attributes |

	@TC20 @TC18
	Scenario: Check if the proper message is shown when importing multiple Profiles at a time

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository2" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Import Profile" button

		And  User select checkbox of "Test" in table
		And  User select checkbox of "Default Profile" in table
		And  User click "Import" button
		Then PB Alert message "Profile imported successfully!" should be displayed
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Test                   |
			| Default Profile        |
			| Default ProfileDefault |

		And  User click "Import Profile" button
		Then User validates the "Import Profiles from other Repositories" table
			| Profile Name    | Modeling Language | Repository      |
			| Default Profile | BPMN 2.0          | Test Repository |
			| Test            | BPMN 2.0          | Test Repository |







