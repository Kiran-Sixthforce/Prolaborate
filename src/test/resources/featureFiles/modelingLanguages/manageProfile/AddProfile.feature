#Author: Kirankumar

Feature: Manage Profiles Testcases - Add Profile

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01 @TC03
	Scenario: Check if the user is able to add the Profile successfully

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Default ProfileDefault |
			| Test                   |

	@TC02
	Scenario: Check if the user is not allowed to add a Profile without a name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User click "Save" button
		Then "Profile Name *" input field should display error message "Profile Name should not be blank"

	@TC04 @TC05
	Scenario: Check if the user is able to add a Profile with the Technology Attributes Group hidden

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User disable the "Technology Properties Group" toggle
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Default ProfileDefault |
			| Test                   |
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |

	@TC06 @TC07
	Scenario: Check if the user is able to add a Profile with the Inherited Attributes Group hidden

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User disable the "Inherited Properties Group" toggle
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Default ProfileDefault |
			| Test                   |
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Business Domain"
		And  User expand the "Test Pack"
		And  Select artifact in repository browser "Inherited attribute"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |
			| Children         |

	@TC08 @TC09
	Scenario: Check if the user is able to add a Profile with Attributes of Base Stereotype excluded

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User disable the "Properties of Base Stereotype" toggle
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           |
			| Default ProfileDefault |
			| Test                   |
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link

		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Business Domain"
		And  User expand the "Test Pack"
		And  Select artifact in repository browser "Inherited attribute"
		Then Attributes page should contain only
			| Basic Attributes |
			| Other Attributes |
			| Children         |

	@TC12
	Scenario: Check if the active User Groups are listed under "Assigned User Groups"

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User open Assigned User Groups dropdown
		Then Dropdown should shown "Administrators,Test1With Dash,Test2Without Dash"

	@TC13 @TC14
	Scenario: Check if the user groups assigned to the Profile are visible on the Manage Profiles page

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User open Assigned User Groups dropdown
		And  User select from dropdown "Administrators"
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name           | Assigned User Groups |
			| Default ProfileDefault |                      |
			| Test                   | Administrators       |
		And  User click Edit on action column of "Test" Profile
		And  User open Assigned User Groups dropdown
		And  User select from dropdown "Test1With Dash"
		And  User click "Save" button
		Then AssignedUserGroups column of respective group should contain more link "Test"
		Then AssignedUserGroups list popup window should be appeared when click more link "Test" "Administrators,Test1With Dash"

	@TC16
	Scenario: Check if an assigned user group is made inactive, the assigned user group information still displays the group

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
		And  User open Assigned User Groups dropdown
		And  User select from dropdown "testUserGroup"
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name | Assigned User Groups |
			| Test         | testUserGroup        |

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "testUserGroup" Group
		And  User disable the "Group Status" toggle
		And  User click "Save" button

		When User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		Then User validates the "Default Profile - Profiles" table
			| Profile Name | Assigned User Groups |
			| Test         | testUserGroup        |

	@TC17 @TC18 @TC19
	Scenario: Check if the Technology Attributes Group status is displayed as configured in the Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window
		Then User validates the "Default Profile - Profiles" table
			| Profile Name | Technology Properties Group | Inherited Properties Group | Properties of Base Stereotype |
			| Test         | Show                        | Show                       | Include                       |

	@TC20 @TC21
	Scenario: Check if the user is able to set a Profile as the default

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User click "Save" button
		And  Close Configure window
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link
		Then User validates the "Default Profile - Profiles" table
			| Profile Name |
			| TestDefault  |

	@TC22 @TC23 @TC24
	Scenario: Check if the user is able to copy a Profile

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click Copy on action column of "Default ProfileDefault" Profile
		And  User click "Save" button
		Then MDG Profile added success modal should be displayed for "Default Profile-Copy"

