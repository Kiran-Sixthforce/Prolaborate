#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model)
@Charts
Feature: Designer Configuration Filter By Property Field Of Chart Widget TestCases

	Background:
		Given Login as "Admin"


	@tag1
	Scenario: TC04 Check if the condition is by default set to IN

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Column" chart type
		And  User Unchecked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User select "Charts1" from source selection
		And  User open "Filter by Property" dropdown 1 in designer configuration level 0
		And User select from dropdown "Basic Properties"
		And  User open "Filter by Property" dropdown 2 in designer configuration level 0
		And User select from dropdown "Name"
		Then Condition drop-down field should be shown IN default "TC04 Check if the condition is by default set to IN"

	@tag2
	Scenario: TC05 Check if the Condition enables only when the Filter Property is chose

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Column" chart type
		And  User Unchecked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User select "Local test package" from source selection
		And  User select "Charts1" from source selection
		And  User open "Filter by Property" dropdown 1 in designer configuration level 0
		And  User select from dropdown "Basic Properties"
		Then Validate The condition field enabled only after chose filter property value "TC05 Check if the Condition enables only when the Filter Property is chose"

	@tag3
	Scenario: TC08 Check if we can get the chart results when multiple values are added to IN condition

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And User close the choose report window
		And User choose "Bar" chart type
		And User expand the "Enterprise Architecture Model"
		And User select "Charts1" from source selection
		And  User open "Filter by Property" dropdown 1 in designer configuration level 0
		And User select from dropdown "Basic Properties"
		And  User open "Filter by Property" dropdown 2 in designer configuration level 0
		And User select from dropdown "Name"
		And User enter filter value for filter by property level 0 "ProlTask2"
		And User do keyboard action "ENTER"
		And User enter filter value for filter by property level 0 "Module1"
		And User do keyboard action "ENTER"
		And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
		And User select from dropdown "Basic Properties"
		And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
		And User select from dropdown "Name"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Bar chart should be displayed based on Filter by property multiple IN condition "TC08 Check if we can get the chart results when multiple values are added to IN condition"

	@tag4
	Scenario: TC09 Check if we can get the chart results when multiple values are added to NOT IN condition

		When User open repository
		And  User click on burger menu
		And User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And User close the choose report window
		And User choose "Bar" chart type
		And  User config single level "Bar" chart
			| RootPackage                          | Enterprise Architecture Model |
			| Source Name                          | Charts1                       |
			| Specify Type                         |                               |
			| Specify Stereotype                   |                               |
			| Fully Qualified Name                 |                               |
			| Filter by Property Type              | Basic Properties              |
			| Property Search                      | Name                          |
			| Condition                            | NOT IN                        |
			| Filter Value(s)                      | ProlTask2,Module1             |
			| Y-Axis Property Type                 | Basic Properties              |
			| Y-Axis Property Name                 | Name                          |
			| Group values in Y-axis Property Type |                               |
			| Group values in Y-axis Property Name |                               |
			| Group values By                      |                               |
			| X-Axis By                            |                               |
			| X-Axis Property Type                 |                               |
			| X-Axis Property Name                 |                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "ProlTask1"

	@tag5
	Scenario: TC10 Check if the condition allows space separated values

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And User close the choose report window
		And User choose "Bar" chart type
		And User expand the "Enterprise Architecture Model"
		And User select "Charts1" from source selection
		And  User open "Filter by Property" dropdown 1 in designer configuration level 0
		And User select from dropdown "Basic Properties"
		And  User open "Filter by Property" dropdown 2 in designer configuration level 0
		And User select from dropdown "Name"
		And  User open "Filter by Property" dropdown 3 in designer configuration level 0
		And User enter filter value for filter by property level 0 "ProlTask2"
		And User do keyboard action "ENTER"
		And User do keyboard action "SPACE"
		And User enter filter value for filter by property level 0 "Module1"
		And User do keyboard action "ENTER"
		And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
		And User select from dropdown "Basic Properties"
		And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
		And User select from dropdown "Name"
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Bar chart should be displayed based on Filter by property multiple IN condition "TC10 Check if the condition allows space separated values"

	@tag6
	Scenario: TC11 Check if the condition allows special characters

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget
		And  User close the choose report window
		And  User choose "Bar" chart type
		And  User config single level "Bar" chart
			| RootPackage                          | Enterprise Architecture Model |
			| Source Name                          | Charts2                       |
			| Specify Type                         |                               |
			| Specify Stereotype                   |                               |
			| Fully Qualified Name                 |                               |
			| Filter by Property Type              | Basic Properties              |
			| Property Search                      | Name                          |
			| Condition                            |                         |
			| Filter Value(s)                      | Applications - By Vendor             |
			| Y-Axis Property Type                 | Basic Properties              |
			| Y-Axis Property Name                 | Name                          |
			| Group values in Y-axis Property Type |                               |
			| Group values in Y-axis Property Name |                               |
			| Group values By                      |                               |
			| X-Axis By                            |                               |
			| X-Axis Property Type                 |                               |
			| X-Axis Property Name                 |                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "Applications - By Vendor"








