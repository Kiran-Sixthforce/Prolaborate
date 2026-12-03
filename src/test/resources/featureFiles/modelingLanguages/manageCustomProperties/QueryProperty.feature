#Author: Kirankumar

Feature: Manage Custom Properties Testcases - Query Property

	Background:
		When Login as "Admin"
		And  User open repository

	@TC01
	Scenario: Check if the Custom Property has a Query Attribute option

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		Then Dropdown should contain "Add Query Property"

	@TC02 @TC05
	Scenario: Create a Query Attribute and check whether it is created properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type        |
			| TestConnector | EA Custom Attribute | ProlEaQuery |

	@TC03 @TC04 @TC06 @TC13 @TC14 @TC15
	Scenario: Create a Connector Property from the Custom Property page and check whether the "Choose Report from List" modal window appears

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User selects "Query1" from the Report selection popup
		And  User click "Use Report" button
		And  User enter "TestConnector" into "Name *"
		And  User click "Save" button
		Then PB Alert message "Custom property created successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type        |
			| TestConnector | EA Custom Attribute | ProlEaQuery |

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table should not contain
			| Name          |
			| TestConnector |

		Then User validates the "Reports Configuration" table
			| Name   | Report Used In |
			| Query1 | 1              |

	@TC07 @TC08 @TC16 @TC19 @TC29
	Scenario: Check if the created Query Attribute can be edited from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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
		Then In element overview page attribute value of "TestConnector" should be
			| Actor                 |
			| New element actor     |
			| New element           |
			| BPMN Activity element |
			| New wlemen            |
			| Actork                |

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
		Then In element overview page attribute value of "TestConnector" should be
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |

	@TC09
	Scenario: Check if the user is able to update the placeholder value of the Query Attribute from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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
		Then In element overview page attribute value of "TestConnector" should be
			| Actor                 |
			| New element actor     |
			| New element           |
			| BPMN Activity element |
			| New wlemen            |
			| Actork                |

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
		Then In element overview page attribute value of "TestConnector" should be
			| Module1   |
			| ProlTask1 |
			| ProlTask2 |

	@TC10 @TC12
	Scenario: Check if the user is able to delete the used Query Attribute from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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

	@TC11
	Scenario: Delete the Query Attribute from Custom Property and check whether it is removed from Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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

	@TC20
	Scenario: Check if the Query Attribute property is displayed properly in the Elements Property window

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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
		Then Connected items should be displayed under Connector property "TestConnector"
			| Actor                 |
			| New element actor     |
			| New element           |
			| BPMN Activity element |
			| New wlemen            |
			| Actork                |

	@TC22
	Scenario: Click on the diagram object and check whether the Query Attribute property is displayed properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button
		And  User click "Modeling Languages" button
		And  User click More on action column of "ProlaborateMDG" MDG
		And  User click "Edit Default Profile" button
		And  User click FormDesigner on action column of "ProlTask" StereotypeProfile
		And  User click "Custom Properties" button
		And  User drag and drop the custom property "TestConnector" into "Custom Properties"
		And  User click "Save" button
		And  User click Home Button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts1"
		And  Select artifact in repository browser "Package1"
		And  User click Diagram object "ProlTask1"
		Then Connected items should be displayed under Connector property "TestConnector"
			| Actor                 |
			| New element actor     |
			| New element           |
			| BPMN Activity element |
			| New wlemen            |
			| Actork                |

	@TC26
	Scenario: Apply an invalid query and check whether the Query Attribute property displays the proper message

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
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
		Then Property "TestConnector" value should be shown "Not Set" in property window read only mode

	@TC27
	Scenario: Create a query with a base type and check whether the base type icon is displayed properly in the Query Attribute list

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Save" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  Enter the Report widget Query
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
		Then User validates element icons in connector "TestConnector2"
			| ElementName | BaseType    | ExpectedIcon |
			| Module1     | Component   | true         |
			| ProlTask1   | Requirement | true         |
			| ProlTask2   | Requirement | true         |

		Then User validates element icons in connector "TestConnector1"
			| ElementName | BaseType | ExpectedIcon |
			| Module1     |          | false        |
			| ProlTask1   |          | false        |
			| ProlTask2   |          | false        |

	@TC32 @TC33 @TC34 @TC36
	Scenario: Export the Query Attribute and check whether it is exported properly

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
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
			| Property Name  | Classification      | Type        |
			| TestConnector1 | EA Custom Attribute | ProlEaQuery |

		And  User select checkbox of "TestConnector1" in table
		And  User select checkbox of "TestConnector2" in table
		And  User click "Delete" button
		And  User click "Delete Anyway" in model window

		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-All.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name  | Classification      | Type        |
			| TestConnector1 | EA Custom Attribute | ProlEaQuery |
			| TestConnector2 | EA Custom Attribute | ProlEaQuery |

	@TC37 @TC38
	Scenario: Check whether the user is able to import the Query Attribute without the respective Report Configuration

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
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

		And  User performs browser action Refresh
		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector.xml"
		And  User click "Import" in model window
		Then PB Alert message "Custom properties imported successfully!" should be displayed
		Then User validates the "Custom Properties" table
			| Property Name | Classification      | Type        |
			| TestConnector | EA Custom Attribute | ProlEaQuery |

		And  User click on burger menu
		And  User click on the "Resources Manager" option under Repository Configuration
		And  User click ReportsConfiguration in Resources Manager sidebar
		Then User validates the "Reports Configuration" table
			| Name          | Report Used In |
			| TestConnector | 1              |

	@TC39
	Scenario: Check whether the user is able to import an already existing Query Attribute

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button

		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector.xml" should be available within 5 seconds
		And  User rename the downloaded file "CustomAttribute-TestConnector.xml" to "Update.xml"
		And  User click "Import" button
		And  Upload the downloaded properties file "Update.xml"
		And  User click "Import" in model window
		Then PB Alert message "Import aborted. The custom properties already exists in the repository." should be displayed

	@TC40
	Scenario: Check whether the user is able to import a Query Attribute with an already existing name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button

		And  User click More on action column of "TestConnector" CustomProperties
		And  User click "Export" button
		Then Downloaded file "CustomAttribute-TestConnector.xml" should be available within 5 seconds
		And  User performs browser action Refresh
		And  User click "Import" button
		And  Upload the downloaded properties file "CustomAttribute-TestConnector.xml"
		And  User click "Import" in model window
		Then PB Alert message "Import aborted. The custom properties already exists in the repository." should be displayed

	@TC41 @TC42 @TC43
	Scenario: Check whether the user is able to bulk import Connector Properties with an already existing name

		When User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" button
		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector1" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
		And  User click "Save" button

		And  User click "Add Property" button
		And  User click "Add Query Property" button
		And  User close the choose report window
		And  User enter "TestConnector2" into "Name *"
		And  Enter the Report widget Query
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where package_ID in (select Package_ID from t_package where Name = 'Local test package')
		"""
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