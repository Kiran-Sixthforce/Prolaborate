#Author: kirankumar
@DynamicChart
Feature: Dynamic charts - Pie

	Background:
		Given Login as "Admin"
		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type

	@TC01 @TC18
	Scenario: Check if user can able add pie chart

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "Module1"

	@TC02
	Scenario: Check if chart values can be shown based on value assign basic property or tagged value while creating

		And  User config single level "Donut" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                | Requirement                   |
			| Specify Stereotype          |                               |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     | Basic Properties              |
			| Property Search             | Name                          |
			| Condition                   |                               |
			| Filter Value(s)             | ProlTask2                     |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "ProlTask2"

	@TC03 @TC04
	Scenario: Check if pie chart rendered based on selected package and applied stereotype filter.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "Module1"

	@TC05
	Scenario: Verify Dashboard Dropdown are not shown, when user create without select specific stereotype

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                | Component                     |
			| Specify Stereotype          |                               |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should not contain common dropdown

	@TC06
	Scenario: Verify Common dropdown not shown, when user create one chart with single stereotype & create another chart with another stereotype

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Donut" chart type
		And  User config single level "Donut" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should not contain common dropdown

	@TC07
	Scenario: Verify common dropdown not shown ,when user create one chart with single stereotype & another pie chart with All component.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          |                               |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should not contain common dropdown

	@TC08
	Scenario: Verify common dropdown not shown ,when user create one chart with single stereotype & another pie chart with query based

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Next" button
		And User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should not contain common dropdown

	@TC09
	Scenario: Verify common dropdown not shown, when MDG inactive or delete state

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click Edit on action column of "ProlaborateMDG" MDG
		And  User disable the "Add MDG Active" toggle
		And  User click "Update" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		Then Dashboard should not contain common dropdown

	@TC10 @TC11 @TC12 @TC13 @TC15 @TC42
	Scenario: Validating Dashboard Common Dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should contain common dropdown
		Then Dashboard common filter icon tooltip message should be shown when mouse over icon  "@TC15 Verify 'Apply filter on Dashboard' tooltip present in Common dropdown filter logo."
		Then Dashboard common dropdown should be clickable "@TC11 Check if user can able to access the Common dropdown options by clicking on it."
		Then Dashboard common dropdown should contain basic property and tagged values "@TC12 Check if after click on Common dropdown,its shown the both basic property and Tagged value  as an options based on Form designer."
		Then Tagged values should list based on "Module" stereotype in dashboard common dropdown

	@TC14
	Scenario: Validating 'Reset to default' in dashboard common dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Dashboard common dropdown should contain reset to default option "@TC14 Verify Rest to default option shown in common dropdown."

	@TC16
	Scenario: Check if in Dashboard contain same stereotypes with different charts, the Common dropdown will shown.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Donut" chart type
		And  User config single level "Donut" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Dashboard should contain common dropdown

	@TC20
	Scenario: Verify 'Common dropdown' search are properly works

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Validate dashboard common dropdown search properly working "@TC20 Verify 'Common dropdown' search are properly works"

	@TC21
	Scenario: Verify"Common dropdown" Multi language search are properly works.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Validate dashboard common dropdown search properly working for multi language "@TC21 Verify 'Common dropdown' Multi language search are properly works"

	@TC22 @TC19
	Scenario: Verify user click 'common dropdown' any of properties, below all charts are render based on selection.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Version                       |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "demo"
		Then Validate all charts are rendered based on the choose property in common dropdown "demo=1" "@TC22 Verify user click 'common dropdown' any of properties, below all charts are render based on selection"
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "Reset to default"
		And  User click "View" on the "Widget1" widget toolbar
		Then Chart should render based on following "Module1"
		And  User click "testDashboard" in breadcrumbs
		And  User click "View" on the "Widget2" widget toolbar
		Then Chart should render based on following "1.5"

	@TC23
	Scenario: Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Version                       |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "äöüandß"
		Then Validate all charts are rendered based on the choose property in common dropdown "äöüandß=3" "@TC23 Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection"

	@TC24
	Scenario: Verify inherited properties are properly shown in common dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Business Domain > Test Pack |
			| Source Name                 | Inherited attribute                                         |
			| Specify Type                |                                                             |
			| Specify Stereotype          | ChoreographyModel                                           |
			| Fully Qualified Name        |                                                             |
			| Filter by Property Type     |                                                             |
			| Property Search             |                                                             |
			| Condition                   |                                                             |
			| Filter Value(s)             |                                                             |
			| Build Chart based on        | Basic Properties                                            |
			| Build Chart based on Search | Name                                                        |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Validate dashboard common dropdown should shown inherited properties "@TC24 Verify inherited properties are properly shown in common dropdown"
		And  User select from dropdown "isClosed"
		Then Chart should render based on following "false"

	@TC25 @TC26
	Scenario: Verify technology properties are properly shown in common dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Validate dashboard common dropdown should shown technology properties "@TC25 Verify technology properties are properly shown in common dropdown"
		And  User select from dropdown "adHoc"
		Then Chart should render based on following "false"

	@TC27 @mdgUpdate
	Scenario: Verify user hide one property in form designer, that property does not shown in common dropdown.

		And  User config single level "Donut" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User hides specific property "adHoc" in form designer
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		Then Validate dashboard common dropdown should not shown hidden properties "adHoc" "@TC27 Verify user hide one property in form designer, that property does not shown in common dropdown"

	@TC28 @mdgUpdate
	Scenario: Verify if suppose user create one chart with one property, that property are hide in form designer, common dropdown are shown created property

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Tagged Values                                      |
			| Build Chart based on Search | adHoc                                              |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User hides specific property "adHoc" in form designer
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		And  User open Dashboard Filter dropdown
		Then Validate dashboard common dropdown should shown hidden properties "adHoc" "@TC28 Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property"

	@TC29
	Scenario: Verify 'Widget Dropdown' are not shown, when user create without select 'specific stereotype'

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Component                     |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC29 Verify 'Widget Dropdown' are not shown, when user create without select specific stereotype"

	@TC30 @TC31 @TC32 @TC36
	Scenario: Validating Dashboard Widget Filter Dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should contain filter dropdown "@TC30 Verify 'Widget dropdown' shown, when user create a chart with single stereotype."
		Then Widget filter dropdown should be clickable "@TC31 Check if user can able to access the Widget dropdown options by clicking on it."
		Then Widget filter dropdown should contain basic property and tagged values "@TC32 Verify Widget Dropdown  properties only shown, based on MDG profile form designer based."
		Then Widget filter dropdown should contain enum and boolean type tagged values only "@TC36 Verify Enum type & Boolean type properties only shown for Tagged values in widget Dropdown."

	@TC33
	Scenario: Verify chart created properties are only shown in widget dropdown 'Basic properties'

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Version                       |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		Then Widget 1 filter dropdown should contain created basic properties only "Name" "@TC33 Verify chart created properties are only shown in widget dropdown 'Basic properties'"
		Then Widget 2 filter dropdown should contain created basic properties only "Version" "@TC33 Verify chart created properties are only shown in widget dropdown 'Basic properties'"

	@TC34 @TC68
	Scenario: Validation dynamic dropdown and refresh button

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=1" "@TC34 Verify user change the dropdown properties, the charts are render based on selection"
		And  User click "Refresh" button
		Then Validate chart are rendered based on the chosen property "Name=Module1" "@TC68 Verify original type will render charts, when user refresh the widgets."

	@TC35
	Scenario: Verify widget Dropdown search are properly works

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate widget dropdown search properly working "@TC35 Verify widget Dropdown search are properly works"

	@TC37 @mdgUpdate
	Scenario: TC37 verify widget dropdown not showing any properties, when user Hide the Basic Attributes header.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User hide "Basic Attributes" Form Designer group
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC37 verify widget dropdown not showing any properties, when user Hide the Basic Attributes header"

	@TC38 @mdgUpdate
	Scenario: Verify Hide property are shown in dropdown, when user create a chart with that property

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User hides specific property "Name" in form designer
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate widget dropdown should shown hidden basic properties "Name" "@TC38 Verify Hide property are shown in dropdown, when user create a chart with that property"

	@TC39 @mdgUpdate
	Scenario: Verify Hide property are not shown, when user create chart with different properties

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User hides specific property "adHoc" in form designer
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC39 VVerify Hide property are not shown, when user create chart with different properties"

	@TC40
	Scenario: Verify user select the custom properties in widget dropdown, charts are render based on selection

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "boolean"
		Then Validate chart are rendered based on the chosen property "boolean=True" "@TC40 Verify user select the custom properties in widget dropdown, charts are render based on selection"

	@TC41
	Scenario: verify Multilanguage name of Boolean & Enum custom properties are properly shown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "äöüandß"
		Then Validate chart are rendered based on the chosen property "äöüandß=3" "@TC41 Verify charts are properly render, when user select multi language properties 'Widget dynamic dropdown'"

	@TC43
	Scenario: Verify Query based charts does not contain 'widget dropdown' when 'MDG based toggle' button are disable

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC43 Verify Query based charts does not contain 'widget dropdown' when 'MDG based toggle' button are disable"

	@TC44
	Scenario: Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable

		When User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User click "Skip to Query" button
		And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC44 Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable"

	@TC45 @mdgUpdate
	Scenario: Verify 'Widget dropdown' can't shown when user inactive the MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click Edit on action column of "ProlaborateMDG" MDG
		And  User disable the "Add MDG Active" toggle
		And  User click "Update" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC45 Verify 'Widget dropdown' can't shown when user inactive the MDG"

	@TC46 @mdgUpdate
	Scenario: Verify 'Widget dropdown' can't shown, when user Delete the MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" MDG
		And  User click "Delete" button
		And  User click on "Delete" in model window
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should not contain filter dropdown "@TC46 Verify 'Widget dropdown' can't shown, when user Delete the MDG"

	@TC48 @mdgUpdate
	Scenario: Verify user create a new profile and set as default, now widget dropdown are properly works

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click "Create Profile" button
		And  User enter "Test" into "Profile Name *"
		And  User disable the "Technology Properties Group" toggle
		And  User click "Save" button
		And  Close Configure window
		And  User click More on action column of "Test" Profile
		And  User click "Make Default" link
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget dropdown should not contain tagged values "@TC48 Verify user create a new profile and set as default, now widget dropdown are properly works"

	@TC49 @mdgUpdate
	Scenario: verify dropdown are properly shown in Dashboard overview page, when user copied the default MDG profile

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "BPMN 2.0" link
		And  User click Copy on action column of "Default" Profile
		And  User click "Save" button
		And  Close Configure window
		And  User click More on action column of "Default Profile-Copy" Profile
		And  User click "Make Default" link
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		Then Dashboard should contain common dropdown

	@TC51 @TC52
	Scenario: Validation 'Archimate 2' MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Charts4    |
			| Source Name                 | ApplicationComponent1                      |
			| Specify Type                |                                            |
			| Specify Stereotype          | Archimate2::ArchiMate_ApplicationComponent |
			| Fully Qualified Name        | true                                       |
			| Filter by Property Type     |                                            |
			| Property Search             |                                            |
			| Condition                   |                                            |
			| Filter Value(s)             |                                            |
			| Build Chart based on        | Basic Properties                           |
			| Build Chart based on Search | Name                                       |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should contain filter dropdown "@TC51 Verify widget Dropdown shown, when user create a charts with 'Archimate2' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=2" "@TC52 verify after create 'Archimate 2' MDG based charts, user can able to change the dropdown option dynamically"

	@TC53 @TC54
	Scenario: Validation 'BPMN 1.0' MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Charts4 |
			| Source Name                 | Activity1                               |
			| Specify Type                |                                         |
			| Specify Stereotype          | BPMN::Activity                          |
			| Fully Qualified Name        | true                                    |
			| Filter by Property Type     |                                         |
			| Property Search             |                                         |
			| Condition                   |                                         |
			| Filter Value(s)             |                                         |
			| Build Chart based on        | Basic Properties                        |
			| Build Chart based on Search | Name                                    |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should contain filter dropdown "@TC53 Verify widget Dropdown shown, when user create a charts with 'BPMN 1.0' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "ActivityType"
		Then Validate chart are rendered based on the chosen property "ActivityType=Task" "@TC54 verify after create 'BPMN 1.0' MDG based charts, user can able to change the dropdown option dynamically"

	@TC55 @TC56
	Scenario: Validation 'Prolaborate' MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | New element                                        |
			| Specify Type                |                                                    |
			| Specify Stereotype          | ProlRequirement                                    |
			| Fully Qualified Name        |                                                    |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should contain filter dropdown "@TC55 Verify widget Dropdown shown, when user create a charts with 'Prolaborate MDG, Requirement stereotypes' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "Fix Version"
		Then Validate chart are rendered based on the chosen property "Fix Version=V3.1" "@TC56 Verify after create 'Prolaborate MDG, Requirement stereotypes' MDG based charts, user can able to change the dropdown option dynamically"

	@TC57 @TC58
	Scenario: Validation 'Custom' MDG

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > LifeCycleRoadMap |
			| Source Name                 | testingElement3                                  |
			| Specify Type                |                                                  |
			| Specify Stereotype          | APM_ApplicationService                           |
			| Fully Qualified Name        |                                                  |
			| Filter by Property Type     |                                                  |
			| Property Search             |                                                  |
			| Condition                   |                                                  |
			| Filter Value(s)             |                                                  |
			| Build Chart based on        | Basic Properties                                 |
			| Build Chart based on Search | Name                                             |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget should contain filter dropdown "@TC57 Verify widget Dropdown shown, when user create a charts with 'Custom' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=3" "@TC58 Verify after create 'Custom' MDG based charts, user can able to change the dropdown option dynamically"

	@TC59
	Scenario: Verify widget dropdown can able to access by 'anonymous' user for widget shares

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > LifeCycleRoadMap |
			| Source Name                 | testingElement3                                  |
			| Specify Type                |                                                  |
			| Specify Stereotype          | APM_ApplicationService                           |
			| Fully Qualified Name        |                                                  |
			| Filter by Property Type     |                                                  |
			| Property Search             |                                                  |
			| Condition                   |                                                  |
			| Filter Value(s)             |                                                  |
			| Build Chart based on        | Basic Properties                                 |
			| Build Chart based on Search | Name                                             |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Share dropdown
		And  User click "Copy" icon
		And  Get copy url link
		Then Widget should contain filter dropdown "@TC59 Verify widget dropdown can able to access by 'anonymous' user for widget shares"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=3" "@TC59 Verify widget dropdown can able to access by 'anonymous' user for widget shares"

	@TC60
	Scenario: Verify widget dropdown can shown, when user access private share. for widget share

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > LifeCycleRoadMap |
			| Source Name                 | testingElement3                                  |
			| Specify Type                |                                                  |
			| Specify Stereotype          | APM_ApplicationService                           |
			| Fully Qualified Name        |                                                  |
			| Filter by Property Type     |                                                  |
			| Property Search             |                                                  |
			| Condition                   |                                                  |
			| Filter Value(s)             |                                                  |
			| Build Chart based on        | Basic Properties                                 |
			| Build Chart based on Search | Name                                             |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "ktest user" User
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Share dropdown
		And  User open share link type dropdown
		And  User select from dropdown "Private"
		And  User click "Copy" icon
		And  Sign out the user
		And  Get copy url link
		And  Login as "ktestuser@mail.com"
		Then Widget should contain filter dropdown "@TC60 Verify widget dropdown can shown, when user access private share for widget share"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=3" "@TC60 Verify widget dropdown can shown, when user access private share for widget share"

	@TC61
	Scenario: Verify widget dropdown can able to access by 'anonymous' user for Dashboard share

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > LifeCycleRoadMap |
			| Source Name                 | testingElement3                                  |
			| Specify Type                |                                                  |
			| Specify Stereotype          | APM_ApplicationService                           |
			| Fully Qualified Name        |                                                  |
			| Filter by Property Type     |                                                  |
			| Property Search             |                                                  |
			| Condition                   |                                                  |
			| Filter Value(s)             |                                                  |
			| Build Chart based on        | Basic Properties                                 |
			| Build Chart based on Search | Name                                             |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "Share" button
		And  User click "Copy" icon
		And  Sign out the user
		And  Get copy url link
		Then Widget should contain filter dropdown "@TC61 Verify widget dropdown can able to access by 'anonymous' user for Dashboard share"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=3" "@TC61 Verify widget dropdown can able to access by 'anonymous' user for Dashboard share"

	@TC62
	Scenario: Verify widget dropdown can shown, when user access private share for Dashboard share

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > LifeCycleRoadMap |
			| Source Name                 | testingElement3                                  |
			| Specify Type                |                                                  |
			| Specify Stereotype          | APM_ApplicationService                           |
			| Fully Qualified Name        |                                                  |
			| Filter by Property Type     |                                                  |
			| Property Search             |                                                  |
			| Condition                   |                                                  |
			| Filter Value(s)             |                                                  |
			| Build Chart based on        | Basic Properties                                 |
			| Build Chart based on Search | Name                                             |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "ktest user" User
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "Share" button
		And  User open share link type dropdown
		And  User select from dropdown "Private"
		And  User click "Copy" icon
		And  Sign out the user
		And  Get copy url link
		And  Login as "ktestuser@mail.com"
		Then Widget should contain filter dropdown "@TC62 Verify widget dropdown can shown, when user access private share for Dashboard share"
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=3" "@TC62 Verify widget dropdown can shown, when user access private share for Dashboard share"

	@TC65
	Scenario: Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" Profile
		And  User click "Color Configuration" link
		And  Note the tagged value color "activityType=Task"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "activityType"
		Then Chart and legend color should be shown based on property chosen "@TC65 Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly"

	@TC66
	Scenario: verify charts color & legends color are shown in charts, when user select the widget dropdown properties

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click "Custom Properties" link
		And  Note the property value color "demo=1"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Chart and legend color should be shown based on property chosen "@TC66 verify charts color & legends color are shown in charts, when user select the widget dropdown properties"

	@TC67
	Scenario: Verify charts & legends are shown custom color based, when user change the widget dropdown properties.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Modeling Languages" option under Repository Configuration
		And  User create custom color palette
		And  User click "Custom Properties" link
		And  Note the property value color "demo=1"
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click on dashboard "testDashboard" name
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		Then Chart and legend color should be shown based on property chosen "@TC67 Verify charts & legends are shown custom color based, when user change the widget dropdown properties."

	@TC69
	Scenario: check if user click on any values in pie chart ,its should open report as datatable.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
		And  User click chart
		Then Detailed reports table should be shown based on chosen property in widget dropdown "demo=1" "@TC69 check if user click on any values in pie chart ,its should open report as datatable."

	@TC70
	Scenario: check if user click on refresh button, value assign in dynamic dropdown options has reset back to default changes.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "demo"
		Then Validate chart are rendered based on the chosen property "demo=1" "@TC70 check if user click on refresh button, value assign in dynamic dropdown options has reset back to default changes.  "
		And  User performs browser action Refresh
		Then Validate chart are rendered based on the chosen property "Name=Module1" "@TC70 check if user click on refresh button, value assign in dynamic dropdown options has reset back to default changes.  "

	@TC71
	Scenario: Check chart is render based on widget dropdown chosen when switch to 'view as donut' after widget dropdown value change.

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "adHoc"
		And  User open Chart Settings dropdown
		And  User select from dropdown "View As Donut"
		Then Validate chart are rendered based on the chosen property "adHoc=false" "@TC71 Check chart is render based on widget dropdown chosen when switch to 'view as donut' after widget dropdown value change"

	@TC72 @mdgUpdate
	Scenario: Verify user can removed the properties in form designer, the widget dropdown not shown that properties

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Basic Properties                                   |
			| Build Chart based on Search | Name                                               |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		And  User click chart
		And  User click "Actork" in data table
		And  User click "Open Form Designer" button
		And  User remove "adHoc" from Form designer
		And  User click "Save" button
		And  User open top menu "Dashboards"
		And  User open "testDashboard" from the "Dashboards" table
		And  User click "View" on the "Widget1" widget toolbar
		Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC72 Verify user can removed the properties in form designer, the widget dropdown not shown that properties."

	@TC74
	Scenario: Verify when user create a chart with Other attributes, widget dropdown View not shown that properties

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model > Local test package |
			| Source Name                 | Actork                                             |
			| Specify Type                |                                                    |
			| Specify Stereotype          | BPMN2.0::Activity                                  |
			| Fully Qualified Name        | true                                               |
			| Filter by Property Type     |                                                    |
			| Property Search             |                                                    |
			| Condition                   |                                                    |
			| Filter Value(s)             |                                                    |
			| Build Chart based on        | Tagged Values                                      |
			| Build Chart based on Search | integer                                            |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click "View" on the "Widget1" widget toolbar
		Then Widget dropdown should not contain created other attribute "integer" "@TC74 Verify when user create a chart with Other attributes, widget dropdown View not shown that properties"

	@TC75
	Scenario: Verify created charts basic properties only shown in common dropdown

		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window

		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | Module                        |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Version                       |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Dashboard common dropdown should contain created basic properties only "Name,Version" "@TC75 Verify created charts basic properties only shown in common dropdown"