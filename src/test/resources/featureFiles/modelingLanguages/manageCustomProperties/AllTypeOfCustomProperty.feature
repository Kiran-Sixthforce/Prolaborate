#Author: Kirankumar

Feature: Manage Custom Properties Testcases - All Type Of Custom Property

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01
	Scenario: Check if changing the data of a Boolean attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select "True" from "adHoc" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "adHoc" should be
			| True |

	@TC02
	Scenario: Check if changing the color of a Color attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select the color "#fff500" for "color" property in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "color" should be
			| #fff500 |

	@TC03
	Scenario: Check if a Constant attribute can be edited in the property window

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		Then Property "Const" value should be shown "Not Set" in property window read only mode

	@TC04
	Scenario: Check if changing the date of a Date attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User click date "Tomorrow" for "End Date" property in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "End Date" should be
			| Tomorrow |

	@TC05
	Scenario: Check if changing the value of an Enum attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User select "3" from "demo" dropdown in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "demo" should be
			| 3 |

	@TC06
	Scenario: Check if changing the value of an Enum attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "DiagramRef" property in property window
		And  User selects "01 Brain Storming" from the Diagram selection popup
		And  User click "Select" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "DiagramRef" should be
			| 01 Brain Storming |

	@TC10 @TC11 @TC12 @TC13 @TC14 @TC15 @TC16 @TC17
	Scenario: Check if the user is able to create a all-type custom property

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty1" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Date"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty2" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Directory"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty3" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Enum"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty4" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "File"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty5" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Float"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty6" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Decimal"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty7" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "DiagramRef"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty8" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Double"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty9" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Integer"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty10" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Memo"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty11" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "RefGUID"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty12" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "String"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty13" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Time"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty14" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "URL"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty15" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Const"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty16" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Color"
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Custom Property" button
		And  User enter "TestCustomProperty17" into "Name *"
		And  User open Type * dropdown
		And  User select from dropdown "Boolean"
		And  User click "Save" button

		Then User validates the "Custom Properties" table
			| Property Name        | Classification      | Type       |
			| TestCustomProperty1  | EA Custom Attribute | Date       |
			| TestCustomProperty2  | EA Custom Attribute | Directory  |
			| TestCustomProperty3  | EA Custom Attribute | Enum       |
			| TestCustomProperty4  | EA Custom Attribute | File       |
			| TestCustomProperty5  | EA Custom Attribute | Float      |
			| TestCustomProperty6  | EA Custom Attribute | Decimal    |
			| TestCustomProperty7  | EA Custom Attribute | DiagramRef |
			| TestCustomProperty8  | EA Custom Attribute | Double     |
			| TestCustomProperty9  | EA Custom Attribute | Integer    |
			| TestCustomProperty10 | EA Custom Attribute | Memo       |
			| TestCustomProperty11 | EA Custom Attribute | RefGUID    |
			| TestCustomProperty12 | EA Custom Attribute | String     |
			| TestCustomProperty13 | EA Custom Attribute | Time       |
			| TestCustomProperty14 | EA Custom Attribute | URL        |
			| TestCustomProperty15 | EA Custom Attribute | Const      |
			| TestCustomProperty16 | EA Custom Attribute | Color      |
			| TestCustomProperty17 | EA Custom Attribute | Boolean    |

	@TC18
	Scenario: Check if updating a Memo attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User enter "TestingAutomation" in "Memo" field in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "Memo" should be
			| TestingAutomation |

	@TC19
	Scenario: Check if updating the data of a RefGUID attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "RefGUID" property in property window
		And  User selects ".NET Server" from the Diagram selection popup
		And  User click "Select" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "RefGUID" should be
			| .NET Server |

	@TC20
	Scenario: Check if updating the data of a RefGUIDList attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User clicks the add button for "RefGUIDList" property in property window
		And  User select checkbox of ".NET Server" in table
		And  User select checkbox of "&Cancel" in table
		And  User click "Select" in model window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "RefGUIDList" should be
			| .NET Server |
			| &Cancel     |

	@TC21
	Scenario: Check if updating the time of a Time attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User enter "05:10 AM" in "Time" field in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "Time" should be
			| 05:10 AM |

	@TC22 @TC23
	Scenario: Check if updating the URL of a URL attribute in the property window is reflected on the Overview page

		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Local test package"
		And  Select artifact in repository browser "Actork"
		And  User click "Properties" button
		And  User enter "https://sparxsystems.com" in "URL" field in property window
		And  User click "Save" button
		And  User performs browser action Refresh
		Then In element overview page attribute value of "URL" should be
			| https://sparxsystems.com |
		And  User click "https://sparxsystems.com" link
		Then Validate user should navigate to appropriate page "Keep it real"




