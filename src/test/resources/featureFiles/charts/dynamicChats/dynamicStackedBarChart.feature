#Author: kirankumar
@DynamicChart
Feature: Dynamic charts - Stacked Bar

  Background:
    Given Login as "Admin"

  @TC07
  Scenario: Verify Dashboard Dropdown are not shown, when user create without select specific stereotype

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC08
  Scenario: Verify Common dropdown not shown, when user create one chart with single stereotype & create another chart with another stereotype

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC09
  Scenario: Verify Common dropdown not shown, when user create one chart with single stereotype & create another chart with all stereotype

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC10 @mdgUpdate
  Scenario: Verify common dropdown not shown, when MDG inactive or delete state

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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

  @TC11 @TC12 @TC13 @TC15 @TC18
  Scenario: Validating dashboard common dropdown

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should contain common dropdown
    Then Dashboard common filter icon tooltip message should be shown when mouse over icon  "@TC18 Verify 'Apply filter on Dashboard' tooltip present in Common dropdown filter logo."
    Then Dashboard common dropdown should be clickable "@TC12 Check if user can able to access the Common dropdown options by clicking on it."
    Then Dashboard common dropdown should contain basic property and tagged values "@TC13 Check if after click on Common dropdown,its shown the both basic property and Tagged value  as an options based on Form designer."
    Then Tagged values should list based on "Module" stereotype in dashboard common dropdown

  @TC14
  Scenario: Verify created charts basic properties only shown in common dropdown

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should contain created basic properties only "Name,Version" "@TC14 Verify created charts basic properties only shown in common dropdown"

  @TC16 @TC17 @TC22
  Scenario: Validate all charts are render based on selection and it is back to created state when click 'Reset to default'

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "demo"
    Then Validate all charts are rendered based on the choose property in common dropdown "demo=1" "@TC22 Verify user click 'common dropdown' any of properties, below all charts are render based on selection"
		And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should contain reset to default option "@Stacked Bar-TC16 Verify Rest to default option shown in common dropdown."
    And  User select from dropdown "Reset to default"
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "Module1"
    And  User click "testDashboard" in breadcrumbs
    And  User click "View" on the "Widget2" widget toolbar
    Then Chart should render based on following "1.5"

  @TC19
  Scenario: Check if in Dashboard contain same stereotypes with different charts, the Common dropdown will shown.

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should contain common dropdown

  @TC20
  Scenario: Verify 'Common dropdown' search are properly works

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate dashboard common dropdown search properly working "@TC20 Verify 'Common dropdown' search are properly works"

  @TC21
  Scenario: Verify "Common dropdown" Multi language search are properly works.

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate dashboard common dropdown search properly working for multi language "@TC21 Verify 'Common dropdown' Multi language search are properly works"

  @TC23
  Scenario: Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "äöüandß"
    Then Validate all charts are rendered based on the choose property in common dropdown "äöüandß=3" "@TC23 Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection"

  @TC24 @TC25
  Scenario: Verify inherited properties are properly shown in common dropdown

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Business Domain"
    And  User expand the "Test Pack"
    And  User select "Inherited attribute" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ChoreographyModel"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
    Then Validate dashboard common dropdown should shown inherited properties "@TC24 Verify inherited properties are properly shown in common dropdown"
		And  User select from dropdown "isClosed"
    Then Chart should render based on following "isClosed"

  @TC26 @TC27
  Scenario: Verify technology properties are properly shown in common dropdown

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Validate dashboard common dropdown should shown technology properties "@TC26 Verify technology properties are properly shown in common dropdown"
		And  User select from dropdown "adHoc"
    Then Chart should render based on following "adHoc"

  @TC28 @mdgUpdate
  Scenario: Verify user hide one property in form designer, that property does not shown in common dropdown.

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Validate dashboard common dropdown should not shown hidden properties "adHoc" "@TC28 Verify user hide one property in form designer, that property does not shown in common dropdown"

  @TC29 @mdgUpdate
  Scenario: Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "adHoc"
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
    Then Validate dashboard common dropdown should shown hidden properties "adHoc" "@TC29 Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property"

  @TC30 @mdgUpdate
  Scenario: Verify if suppose user create one chart with one property , that property are Removed in form designer, common dropdown are shown created property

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "adHoc"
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
		And  User open Dashboard Filter dropdown
    Then Validate dashboard common dropdown should shown hidden properties "adHoc" "@TC29 Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property"

  @TC31
  Scenario: Verify 'Widget Dropdown' are not shown, when user create without select 'specific stereotype'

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown "@TC31 Verify 'Widget Dropdown' are not shown, when user create without select specific stereotype"

  @TC32 @TC33 @TC80 @TC37 @TC45
  Scenario: Validating Dashboard Widget Filter Dropdown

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC80 Verify 'Widget dropdown' shown, when user create a chart with single stereotype."
    Then Widget filter dropdown should be clickable "@TC32 Check if user can able to access the Widget dropdown options by clicking on it."
    Then Widget filter dropdown should contain basic property and tagged values "@TC33 Verify Widget Dropdown  properties only shown, based on MDG profile form designer based."
    Then Widget filter dropdown should contain enum and boolean type tagged values only "@TC37 & TC45 Verify Enum type & Boolean type properties only shown for Tagged values in widget Dropdown."

  @TC35 @TC73
  Scenario: Validation dynamic dropdown on widget and refresh button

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "1=demo" "@TC35 Verify user change the dropdown properties, the charts are render based on selection"
    And  User click "Refresh" button
    Then Validate chart are rendered based on the chosen property "Name=Module1" "@TC73 Verify original type will render charts, when user refresh the widgets."

  @TC36
  Scenario: Verify widget Dropdown search are properly works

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown search properly working "@TC36 Verify widget Dropdown search are properly works"

  @TC38 @TC46
  Scenario: Verify charts are properly render, when user select multi language properties 'Widget dynamic dropdown'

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "äöüandß"
    Then Validate chart are rendered based on the chosen property "3=äöüandß" "@TC38 & TC46 Verify charts are properly render, when user select multi language properties 'Widget dynamic dropdown'"

  @TC41 @mdgUpdate
  Scenario: Verify Hide property are shown in dropdown, when user create a chart with that property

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Validate widget dropdown should shown hidden basic properties "Name" "@TC41 Verify Hide property are shown in dropdown, when user create a chart with that property"

  @TC42 @mdgUpdate
  Scenario: Verify Hide property are not shown, when user create chart with different properties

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC42 Verify Hide property are not shown, when user create chart with different properties"

  @TC44
  Scenario: Verify user select the custom properties in widget dropdown, charts are render based on selection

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "boolean"
    Then Validate chart are rendered based on the chosen property "True=boolean" "@TC44 Verify user select the custom properties in widget dropdown, charts are render based on selection"

  @TC48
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
    And  User choose "Stacked Bar" chart type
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
    Then Widget should not contain filter dropdown "@Stacked Bar-TC48 Verify Query based charts does not contain 'widget dropdown' when 'MDG based toggle' button are disable"

  @TC49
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
    And  User choose "Stacked Bar" chart type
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
    Then Widget should not contain filter dropdown "@TC49 Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable"

  @TC50 @mdgUpdate
  Scenario: Verify 'Widget dropdown' can't shown when user inactive the MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Widget should not contain filter dropdown "@TC50 Verify 'Widget dropdown' can't shown when user inactive the MDG"

  @TC51 @mdgUpdate
  Scenario: Verify 'Widget dropdown' can't shown, when user Delete the MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Widget should not contain filter dropdown "@TC51 Verify 'Widget dropdown' can't shown, when user Delete the MDG"

  @TC53 @mdgUpdate
  Scenario: Verify user create a new profile and set as default, now widget dropdown are properly works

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Widget dropdown should not contain tagged values "@TC53 Verify user create a new profile and set as default, now widget dropdown are properly works"

  @TC56 @TC57
  Scenario: Validation 'Archimate 2' MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts4"
    And  User select "ApplicationComponent1" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Archimate2::ArchiMate_ApplicationComponent"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC56 Verify widget Dropdown shown, when user create a charts with 'Archimate2' MDG"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "2=demo" "@TC57 verify after create 'Archimate 2' MDG based charts, user can able to change the dropdown option dynamically"

  @TC58 @TC59
  Scenario: Validation 'BPMN 1.0' MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts4"
    And  User select "Activity1" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC58 Verify widget Dropdown shown, when user create a charts with 'BPMN 1.0' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "ActivityType"
    Then Validate chart are rendered based on the chosen property "Task=ActivityType" "@TC59 verify after create 'BPMN 1.0' MDG based charts, user can able to change the dropdown option dynamically"

  @TC60 @TC61
  Scenario: Validation 'Prolaborate' MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "New element" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlRequirement"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC60 Verify widget Dropdown shown, when user create a charts with 'Prolaborate MDG, Requirement stereotypes' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "Fix Version"
    Then Validate chart are rendered based on the chosen property "V3.1=Fix Version" "@TC61 Verify after create 'Prolaborate MDG, Requirement stereotypes' MDG based charts, user can able to change the dropdown option dynamically"

  @TC62 @TC63
  Scenario: Validation 'Custom' MDG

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC62 Verify widget Dropdown shown, when user create a charts with 'Custom' MDG"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "3=demo" "@TC63 Verify after create 'Custom' MDG based charts, user can able to change the dropdown option dynamically"

  @TC64
  Scenario: Verify widget dropdown can able to access by 'anonymous' user for widget shares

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Widget should contain filter dropdown "@TC64 Verify widget dropdown can able to access by 'anonymous' user for widget shares"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "3=demo" "@TC64 Verify widget dropdown can able to access by 'anonymous' user for widget shares"

  @TC65
  Scenario: Verify widget dropdown can shown, when user access private share. for widget share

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Widget should contain filter dropdown "@TC65 Verify widget dropdown can shown, when user access private share for widget share"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "3=demo" "@TC65 Verify widget dropdown can shown, when user access private share for widget share"

  @TC66
  Scenario: Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC66 Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "3=demo" "@TC66 Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares"

  @TC67
  Scenario: Verify widget dropdown can shown, when user access private share. for Dashboard share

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
		And  User open Share dropdown
		And  User open share link type dropdown
		And  User select from dropdown "Private"
		And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "ktestuser@mail.com"
    Then Widget should contain filter dropdown "@TC67 Verify widget dropdown can shown, when user access private share for Dashboard share"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "3=demo" "@TC67 Verify widget dropdown can shown, when user access private share for Dashboard share"

  @TC70
  Scenario: Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
		And  User click More on action column of "BPMN 2.0" MDG
    And  User click "Color Configuration" link
    And  Note the tagged value color "activityType=Task"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "activityType"
    Then Chart and legend color should be shown based on property chosen "@TC70 Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly"

  @TC75
  Scenario: Check if user click on any values in Stacked Bar chart, its should open report as datatable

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    And  User click chart
    Then Detailed reports table should be shown based on chosen property in widget dropdown "demo=1" "@TC75 Check report datatable should shown based on property chosen in widget dropdown when click Stacked Bar chart"

  @TC77
  Scenario: Check if user switch from 'view as Stacked column' then its change based on it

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "adHoc"
		And  User open Chart Settings dropdown
		And  User select from dropdown "View As Stacked Column"
    Then Validate chart are rendered based on the chosen property "false=adHoc" "@TC73 Check if user switch from 'view as Stacked column' then its change based on it"

  @TC78
  Scenario: Verify user can removed the properties in form designer, the widget dropdown not shown that properties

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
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
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC78 Verify user can removed the properties in form designer, the widget dropdown not shown that properties."

  @TC81
  Scenario: Verify chart created properties are only shown in widget dropdown 'Basic properties'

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Widget 1 filter dropdown should contain created basic properties only "Name" "@TC81 Verify chart created properties are only shown in widget dropdown 'Basic properties'"
    Then Widget 2 filter dropdown should contain created basic properties only "Version" "@TC81 Verify chart created properties are only shown in widget dropdown 'Basic properties'"

  @TC82
  Scenario: Verify when user create a chart with Other attributes, widget dropdown View not shown that properties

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "integer"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget dropdown should not contain created other attribute "integer" "@TC82 Verify when user create a chart with Other attributes, widget dropdown View not shown that properties"

  @TC83
  Scenario: Verify common dropdown not shown ,when user create one chart with single stereotype & another Donut chart with query based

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
    And  User choose "Stacked Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "Y-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "Y-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Stacked Bar" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown




