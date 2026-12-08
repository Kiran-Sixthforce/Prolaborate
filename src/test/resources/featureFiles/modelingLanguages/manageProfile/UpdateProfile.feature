#Author: Kirankumar

Feature: Manage Profiles Testcases - Update Profile

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC02 @TC03 @TC04 @TC05
	Scenario: Check if we are able to update the name and description of the Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User enter "Automation" into "Description"
		And  User open Assigned User Groups dropdown
		And  User select from dropdown "Administrators"
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name | Description | Assigned User Groups |
			| Test         | Automation  | Administrators       |

		And  User click Edit on action column of "Test" Profile
		And  User enter "Demo" into "Profile Name *"
		And  User enter "Manual" into "Description"
		And  User click "Save" button
		Then User validates the "Default Profile - Profiles" table
			| Profile Name | Description | Assigned User Groups |
			| Demo         | Manual      | Administrators       |
		And  User click Edit on action column of "Demo" Profile
		And  "Technology Properties Group" toggle should be Disabled
		And  "Properties of Base Stereotype" toggle should be Disabled
		And  "Inherited Properties Group" toggle should be Disabled

	@TC08
	Scenario: Check if we are able to update the Profile by hiding the Basic Attribute Group in the Form Designer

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

	@TC09
	Scenario: Check if we are able to update the Profile by hiding the Technology Attribute Group in the Form Designer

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

	@TC10
	Scenario: Check if we are able to update the Profile by hiding the Inherited Attribute Group in the Form Designer

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Business Domain"
		And  User expand the "Test Pack"
		And  Select artifact in repository browser "Inherited attribute"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User hide "BPMN2.0::CollaborationModel Attributes" Form Designer group
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Business Domain"
		And  User expand the "Test Pack"
		And  Select artifact in repository browser "Inherited attribute"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |
			| Children         |

	@TC11
	Scenario: Check if we are able to update the Profile by hiding a specific Attribute in the Form Designer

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

	@TC13
	Scenario: Check if we are able to update the Profile by removing an Attribute Group in the Form Designer

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click "Open Form Designer" button
		And  User remove "BPMN2.0::Activity Attributes" Form Designer group
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| Basic Attributes  |
			| Custom Properties |
			| Other Attributes  |
