#Author: Kirankumar

Feature: Manage Profiles Testcases - Configure Stereotype

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC02 @TC03 @TC04 @TC05
	Scenario: Check if the "Configure Stereotype" button is available in the modal dialog after the Profile is created

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  User click "Configure Stereotypes" button
		Then User should be redirected to the Stereotypes page "Test"
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User hide "Basic Attributes" Form Designer group
		And  User hide "BPMN2.0::Activity Attributes" Form Designer group
		And  User hides specific property "Name" in form designer
		Then Form Designer group "Basic Attributes" should be hidden
		Then Form Designer group "BPMN2.0::Activity Attributes" should be hidden
		Then Form Designer property "Name" should be hidden

	@TC06 @TC07
	Scenario: Check if we are able to hide the inherited Attribute Group in the Form Designer

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  User click "Configure Stereotypes" button
		And  User click FormDesigner on action column of "ChoreographyModel" StereotypeProfile
		And  User hide "BPMN2.0::CollaborationModel Attributes" Form Designer group
		Then Form Designer group "BPMN2.0::CollaborationModel Attributes" should be hidden
		Then Only Basic Attributes group should have its delete button disabled
		Then only Basic Attributes group should remain

	@TC08
	Scenario: Check if we are not allowed to save the Form Designer when there are no attributes in the Group

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  User click "Configure Stereotypes" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User remove "BPMN2.0::Activity Attributes" Form Designer group
		And  User remove "Name" from Form designer
		And  User remove "Notes" from Form designer
		And  User remove "Author" from Form designer
		And  User remove "BaseType" from Form designer
		And  User click "Save" button
		Then PB Alert message "You cannot create an empty Group! Please add some properties" should be displayed

	@TC09 @TC10
	Scenario: Check if we are able to save the Form Designer by adding a new Attribute Group

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  User click "Configure Stereotypes" button
		And  User click FormDesigner on action column of "Activity" StereotypeProfile
		And  User adds a new Form Designer group "Test Group"
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "boolean" into "Test Group"
		And  User click "Save" button
		Then User should be redirected to the Stereotypes page "Test"




