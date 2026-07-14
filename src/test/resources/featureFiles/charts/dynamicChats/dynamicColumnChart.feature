#Author: kirankumar
@DynamicChart
Feature: Dynamic charts - Column

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: Check if user can able add Column chart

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    # Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "Module1"

  @TC04
  Scenario: Check if chart values can be shown based on value assign basic property or tagged value while creating

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget1"
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Column" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
#    Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Requirement"
    # for closing purposes-->
    And  User open "Type" dropdown 1 in designer configuration level 0
    #<--
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And User select from dropdown "Name"
    And User enter filter value for filter by property level 0 "ProlTask2"
    And User do keyboard action "ENTER"
    #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "ProlTask2"

  @TC06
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC07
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC08 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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

  @TC09 @TC10 @TC11 @TC13 @TC16
  Scenario: Validating Dashboard Common Dropdown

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Dashboard should contain common dropdown
    Then Dashboard common filter icon tooltip message should be shown when mouse over icon  "@TC16 Verify 'Apply filter on Dashboard' tooltip present in Common dropdown filter logo."
    Then Dashboard common dropdown should be clickable "@TC10 Check if user can able to access the Common dropdown options by clicking on it."
    Then Dashboard common dropdown should contain basic property and tagged values "@TC11 Check if after click on Common dropdown,its shown the both basic property and Tagged value  as an options based on Form designer."
    Then Tagged values should list based on "Module" stereotype in dashboard common dropdown

  @TC12
  Scenario: Verify specify stereotype Multiple charts are created with different properties, those properties are shown in common dropdown under 'BAsic properties'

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should contain created basic properties only "Name,Version" "@TC12 Verify specify stereotype Multiple charts are created with different properties, those properties are shown in common dropdown under 'BAsic properties'"

  @TC14 @TC15 @TC20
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "demo"
    Then Validate all charts are rendered based on the choose property in common dropdown "demo=1" "@TC20 Verify user click 'common dropdown' any of properties, below all charts are render based on selection"
		And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should contain reset to default option "@TC14 Verify Rest to default option shown in common dropdown."
    And  User select from dropdown "Reset to default"
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "Module1"
    And  User click "testDashboard" in breadcrumbs
    And  User click "View" on the "Widget2" widget toolbar
    Then Chart should render based on following "1.5"

  @TC17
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Dashboard should contain common dropdown

  @TC18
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Validate dashboard common dropdown search properly working "@TC18 Verify 'Common dropdown' search are properly works"

  @TC19
  Scenario: Verify"Common dropdown" Multi language search are properly works.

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Validate dashboard common dropdown search properly working for multi language "@TC19 Verify 'Common dropdown' Multi language search are properly works"

  @TC21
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		And  User select from dropdown "äöüandß"
    Then Validate all charts are rendered based on the choose property in common dropdown "äöüandß=3" "@Bar-TC21 Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection"

  @TC22 @TC23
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Business Domain"
    And  User expand the "Test Pack"
    And  User select "Inherited attribute" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ChoreographyModel"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
    Then Validate dashboard common dropdown should shown inherited properties "@TC22 Verify inherited properties are properly shown in common dropdown"
		And  User select from dropdown "isClosed"
    Then Chart should render based on following "false"

  @TC24 @TC25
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
		And  User open Dashboard Filter dropdown
		Then Validate dashboard common dropdown should shown technology properties "@TC24 Verify technology properties are properly shown in common dropdown"
		And  User select from dropdown "adHoc"
    Then Chart should render based on following "false"

  @TC26 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User click chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    Then Validate dashboard common dropdown should not shown hidden properties "adHoc" "@TC26 Verify user hide one property in form designer, that property does not shown in common dropdown"

  @TC27 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "adHoc"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User click chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
		And  User open Dashboard Filter dropdown
    Then Validate dashboard common dropdown should shown hidden properties "adHoc" "@TC27 Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property"

  @TC28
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown "@TC28 Verify 'Widget Dropdown' are not shown, when user create without select specific stereotype"

  @TC29 @TC30 @TC34 @TC75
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC75 Verify 'Widget dropdown' shown, when user create a chart with single stereotype."
    Then Widget filter dropdown should be clickable "@TC29 Check if user can able to access the Widget dropdown options by clicking on it."
    Then Widget filter dropdown should contain basic property and tagged values "@TC30 Verify Widget Dropdown  properties only shown, based on MDG profile form designer based."
    Then Widget filter dropdown should contain enum and boolean type tagged values only "@TC34 Verify Enum type & Boolean type properties only shown for Tagged values in widget Dropdown."

  @TC31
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Version"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Widget 1 filter dropdown should contain created basic properties only "Name" "@TC31 Verify chart created properties are only shown in widget dropdown 'Basic properties'"
    Then Widget 2 filter dropdown should contain created basic properties only "Version" "@TC31 Verify chart created properties are only shown in widget dropdown 'Basic properties'"

  @TC32 @TC71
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=1" "@TC32 Verify user change the dropdown properties, the charts are render based on selection"
    And  User click "Refresh" button
    Then Validate chart are rendered based on the chosen property "Name=Module1" "@TC71 Verify original type will render charts, when user refresh the widgets."

  @TC33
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown search properly working "@TC33 Verify widget Dropdown search are properly works"

  @TC36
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "äöüandß"
    Then Validate chart are rendered based on the chosen property "äöüandß=3" "@TC36 Verify charts are properly render, when user select multi language properties 'Widget dynamic dropdown'"

  @TC37 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User click chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "Name" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown hidden basic properties "Name" "@TC37 Verify Hide property are shown in dropdown, when user create a chart with that property"

  @TC39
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Widget Filter dropdown
		And  User select from dropdown "boolean"
    Then Validate chart are rendered based on the chosen property "boolean=True" "@TC39 Verify user select the custom properties in widget dropdown, charts are render based on selection"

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
    And  User choose "Column" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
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
    And  User choose "Column" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown "@TC44 Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable"

  @TC45 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    Then Widget should not contain filter dropdown "@TC45 Verify 'Widget dropdown' can't shown when user inactive the MDG"

  @TC46 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    Then Widget should not contain filter dropdown "@TC46 Verify 'Widget dropdown' can't shown, when user Delete the MDG"

  @TC48 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    Then Widget dropdown should not contain tagged values "@TC48 Verify user create a new profile and set as default, now widget dropdown are properly works"

  @TC51 @TC52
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts4"
    And  User select "ApplicationComponent1" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Archimate2::ArchiMate_ApplicationComponent"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC51 Verify widget Dropdown shown, when user create a charts with 'Archimate2' MDG"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=2" "@TC52 verify after create 'Archimate 2' MDG based charts, user can able to change the dropdown option dynamically"

  @TC53 @TC54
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts4"
    And  User select "Activity1" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC53 Verify widget Dropdown shown, when user create a charts with 'BPMN 1.0' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "ActivityType"
    Then Validate chart are rendered based on the chosen property "ActivityType=Task" "@TC54 verify after create 'BPMN 1.0' MDG based charts, user can able to change the dropdown option dynamically"

  @TC55 @TC56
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "New element" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlRequirement"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC55 Verify widget Dropdown shown, when user create a charts with 'Prolaborate MDG, Requirement stereotypes' MDG"
		And  User open Widget Filter dropdown
		And  User select from dropdown "Fix Version"
    Then Validate chart are rendered based on the chosen property "Fix Version=V3.1" "@TC56 Verify after create 'Prolaborate MDG, Requirement stereotypes' MDG based charts, user can able to change the dropdown option dynamically"

  @TC57 @TC58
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC57 Verify widget Dropdown shown, when user create a charts with 'Custom' MDG"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=3" "@TC58 Verify after create 'Custom' MDG based charts, user can able to change the dropdown option dynamically"

  @TC59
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
		And  User open Share dropdown
		And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Widget should contain filter dropdown "@TC59 Verify widget dropdown can able to access by 'anonymous' user for widget shares"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=3" "@TC59 Verify widget dropdown can able to access by 'anonymous' user for widget shares"

  @TC60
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    Then Widget should contain filter dropdown "@TC60 Verify widget dropdown can shown, when user access private share for widget share"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=3" "@TC60 Verify widget dropdown can shown, when user access private share for widget share"

  @TC61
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    Then Widget should contain filter dropdown "@TC61 Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=3" "@TC61 Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares"

  @TC62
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "APM_ApplicationService"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC62 Verify widget dropdown can shown, when user access private share for Dashboard share"
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    Then Validate chart are rendered based on the chosen property "demo=3" "@TC62 Verify widget dropdown can shown, when user access private share for Dashboard share"

  @TC65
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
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
    Then Chart and legend color should be shown based on property chosen "@TC65 Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly"

  @TC66
  Scenario: verify charts color & legends color are shown in charts, when user select the widget dropdown properties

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
    And  User choose "Bar" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts1"
    And  User select "Module1" from source selection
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
#    And  User click on dashboard "testDashboard" name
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
    Then Chart and legend color should be shown based on property chosen "@Bar-TC68 verify charts color & legends color are shown in charts, when user select the widget dropdown properties"

  @TC70
  Scenario: Check if user click on any values in Bar chart, its should open report as datatable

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
		And  User select from dropdown "demo"
    And  User click chart
    Then Detailed reports table should be shown based on chosen property in widget dropdown "demo=1" "@TC70 Check report datatable should shown based on property chosen in widget dropdown when click pie chart"

  @TC72
  Scenario: Check if user switch from 'view as Bar' then its change based on it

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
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
		And  User select from dropdown "View As Bar"
    Then Validate chart are rendered based on the chosen property "adHoc=false" "@TC72 Check if user switch from 'view as Bar' then its change based on it"

  @TC73 @mdgUpdate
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User click chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User remove "adHoc" from Form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC73 Verify user can removed the properties in form designer, the widget dropdown not shown that properties."

  @TC76 @NOT
  Scenario: Verify common dropdown not shown ,when user create one chart with single stereotype & another Donut chart with 'All' component.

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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Dashboard should not contain common dropdown

  @TC77 @NOT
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget2"
		And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    Then Dashboard should not contain common dropdown

  @TC78 @NOT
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    And  User click chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC78 Verify Hide property are not shown, when user create chart with different properties"

  @TC79 @NOT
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
    And  User choose "Column" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "X-Axis *" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "X-Axis *" dropdown 2 in designer configuration level 0
    And  User select from dropdown "integer"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
#    And  User click on dashboard "testDashboard" name
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget dropdown should not contain created other attribute "integer" "@TC79 Verify when user create a chart with Other attributes, widget dropdown View not shown that properties"



