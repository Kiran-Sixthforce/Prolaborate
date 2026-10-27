#Author: Kirankumar
Feature: Validating Selecting Review Items Step

	Background:
		Given Login as "Admin"

	@TC01
	Scenario: TC01 Check if the Repository browser showing the package tree based on the access applied to the Review creator

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  Select User Group Membership "Administrators"
		And  User click "Save" button

		And  User click on burger menu
		And  User click on the "Access Permissions" option under Repository Configuration
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Local test package"
		And  Select User in Access Permissions page "test user"
		And  User open permission selector dropdown in Access Permissions page
		And  User select from dropdown "Write"
		And  User click "Add" button

		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		Then Repository Browser should contain the following packages "Local test package"

	@TC02
	Scenario: TC02 Check if the Select All Levels option is disabled by default

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		Then select all level check box should be unchecked

	@TC03
	Scenario: TC03 Check if a selected package alone get added when user choose a package with children packages while Select All level option is disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Integration map"
		And  User expand the "TestPackage1"
		And  User expand the "d"
		And  Select artifact in repository browser "TestPackage1"
		Then Level one artifacts only should be selected for "TestPackage1"

	@TC04
	Scenario: TC04 Check if a selected package and its children elements alone get added when user choose package with elements and packages while select all levels option is enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "LifeCycleRoadMap"
		Then All level artifacts should be selected for "LifeCycleRoadMap"

	@TC05
	Scenario: TC05 Check if a selected package and its children diagrams alone get selected when user choose package with diagrams and sub packages while select all levels options enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Application Domains"
		And  User expand the "Application Repository"
		And  User expand the "Application Inventory"
		And  User expand the "COTS Applications"
		And  User expand the "Business Applications"
		And  Select artifact in repository browser "Application Inventory"
		Then All level artifacts should be selected for "Application Inventory"

	@TC06
	Scenario: TC06 Check if a selected package and its children elements, diagram alone get added when user choose a package while select all levels option is disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Unchecked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts3"
		And  User expand the "COTS application"
		And  User expand the "COTS Applications"
		And  User expand the "Element_1"
		And  Select artifact in repository browser "COTS Applications"
		Then Level one artifacts only should be selected for "COTS Applications"

	@TC07
	Scenario: TC07 Check if a user can add only one element when select all levels option is disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Unchecked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts3"
		And  User expand the "COTS application"
		And  User expand the "COTS Applications"
		And  User expand the "Element_1"
		And  Select artifact in repository browser "ApplicationComponent1"
		Then Following review items should be list:
			| ApplicationComponent1 |

	@TC08
	Scenario: TC08 Check if a user can add only one diagram when select all levels option is disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Unchecked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts1"
		And  Select artifact in repository browser "Package1"
		Then Following review items should be list:
			| Package1 |

	@TC09
	Scenario: TC09 Check if the user can remove any of the selected Packages child element through Repository Browser while select all level disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		And  Unselect artifact in repository browser "Module1"
		Then Following review items should be list:
			| Charts1   |
			| Package1  |
			| ProlTask1 |
			| ProlTask2 |

	@TC10
	Scenario: TC10 Check if the user can remove any of the selected Package's child diagram through Repository Browser while select all level disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		And  Unselect artifact in repository browser "Package1"
		Then Following review items should be list:
			| Charts1   |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |

	@TC11
	Scenario: TC11 Check if the user can remove package and its children elements,diagrams through repository browser while select all level disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		Then Following review items should be list:
			| Charts1   |
			| Package1  |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |
		And  Unselect artifact in repository browser "Charts1"
		Then Review items list should be empty

	@TC12
	Scenario: TC12 Check if the diagram gets selected when user select its parent element while select all level disabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "New wlemen"
		Then Following review items should be list:
			| New wlemen |
			| New wlemen |

	@TC13
	Scenario: TC13 Check if the user can add empty package in review

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		And  Unselect artifact in repository browser "Package1"
		And  Unselect artifact in repository browser "Module1"
		And  Unselect artifact in repository browser "ProlTask1"
		And  Unselect artifact in repository browser "ProlTask2"
		Then Following review items should be list:
			| Charts1 |

	@TC14	@TC15	@TC16	@TC21	@TC22
	Scenario: TC14 Check if the all levels of sub packages, elements and diagrams get selected when a parent package is chose while select all levels option enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  User expand the "DiagramPackage"
		And  User expand the "ElementPackage"
		And  User expand the "element2"
		And  Select artifact in repository browser "Hyperlinks"
		Then All level artifacts should be selected for "Hyperlinks"
		Then All level artifacts should be grayout "Hyperlinks"
		And  User Unchecked select all levels
		Then All level artifacts should be grayout "Hyperlinks"
		And  Unselect artifact in repository browser "Hyperlinks"
		Then All level artifacts should be unselected for "Hyperlinks"
	  Then Review items list should be empty

	@TC17
	Scenario: TC17 Check if the diagram gets selected when user select its parent element while select all level enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "New wlemen"
		Then All level artifacts should be selected for "New wlemen"

	@TC18
	Scenario: TC18 Check if the child element also get selected when choosing the parent element while select all level is enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Integration map"
		And  User expand the "TestPackage1"
		And  Select artifact in repository browser "d"
		Then All level artifacts should be selected for "d"

	@TC19
	Scenario: TC19 Check if a children element in 12th level package is selected then all its hierarchical parent packages /elements get grayed out while select all level is enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And User expand the "Enterprise Architecture Model"
		And User expand the "Integration map"
		And User expand the "TestPackage6"
		And User expand the "nabil"
		And User select "h" from source selection
		Then All the hierarchical parent artifacts should be disabled "h"

	@TC20
	Scenario: TC20 Check if the parent package is selected non recursively then it will gray out when select all levels option is enabled

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And User expand the "Enterprise Architecture Model"
		And User expand the "Integration map"
		And User expand the "TestPackage1"
		And User expand the "d"
		And User select "TestPackage1" from source selection
		And  User Checked select all levels
		Then Selected package should be disabled "TestPackage1"
		Then All the hierarchical parent artifacts should be disabled "TestPackage1"
		Then Level one artifacts only should be selected for "TestPackage1"

	@TC23
	Scenario: TC23 Check if the Parent package alone get unchecked when we remove that package from selected items

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		Then Following review items should be list:
			| Charts1   |
			| Package1  |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |
		And  User remove item from review "Charts1"
		Then Following artifact should be unchecked "Charts1"
		Then Following artifact should be checked "Package1"
		Then Following artifact should be checked "Module1"
		Then Following artifact should be checked "ProlTask1"
		Then Following artifact should be checked "ProlTask2"

	@TC24
	Scenario: TC24 Check if all level elements/packages/daigrams get unchecked when the recursively selected package is removed from selected items list

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  User expand the "DiagramPackage"
		And  User expand the "ElementPackage"
		And  User expand the "element2"
		And  Select artifact in repository browser "Hyperlinks"
		Then All level artifacts should be selected for "Hyperlinks"
		And  User remove item from review "Hyperlinks"
		Then All level artifacts should be unselected for "Hyperlinks"

	@TC25
	Scenario: TC25 Check if the user can individually remove element from selected items list

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		Then Following review items should be list:
			| Charts1   |
			| Package1  |
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |
		And  User remove item from review "Module1"
		Then Following artifact should be checked "Charts1"
		Then Following artifact should be checked "Package1"
		Then Following artifact should be unchecked "Module1"
		Then Following artifact should be checked "ProlTask1"
		Then Following artifact should be checked "ProlTask2"

	@TC26
	Scenario: TC26 Check if the find in browser option locates the elements/packages/diagrams at 12th level

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Charts1"
		And  User find artifact from selected source "Module1"
		Then Artifact should be highlighted in browser "Module1"

	@TC27 @TC29
	Scenario: TC27 Check if the no of items added in the review is shown correctly on create review success message

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		Then Review created successfully message should be displayed with "0" total items and "2" contributors
		And  User click "Open Reviews List" in model window
		Then Review "TestReview" status should be "Incomplete"

	@TC28
	Scenario: TC28 Check if the user can create and save the review in items level itself

		When User open "Test Repository" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Save and Exit" button
		Then Review "TestReview" status should be "Active"
