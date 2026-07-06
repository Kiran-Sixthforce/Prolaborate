#Author: kirankumar
@DynamicChart
Feature: Dynamic charts - Landscape

  Background:
    Given Login as "Admin"

  @TC05 @TC20 @TC22 @TC23
  Scenario: Validating Dashboard Dropdown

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should contain common dropdown
    Then Widget filter dropdown should be clickable "@TC20 Check if user can able to access the Widget dropdown options by clicking on it"
    Then Widget filter dropdown should contain enum and boolean type tagged values only "@TC23 Verify Enum type & Boolean type properties only shown for Tagged values in widget Dropdown (With Multi Language)"
    Then Widget 1 filter dropdown should contain created basic properties only "Name" "@TC22 Verify chart created properties are only shown in widget dropdown Basic properties"

  @TC07
  Scenario: Verify common dropdown shown, user create one chart with single stereotypes & create another chart with same stereotype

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should contain common dropdown

  @TC15
  Scenario: Verify common dropdown not shown, when user create one chart with one stereotype & another chart with another stereotype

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "ProlTask"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC16
  Scenario: Verify common dropdown not shown, when user create one chart with one stereotype & another chart without select 'specify stereotype'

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "ProlTask"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window

    And  User click "Add Widget" icon
    And  User click "Add New" button
		And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC17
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate dashboard common dropdown search properly working "@TC17 Verify 'Common dropdown' search are properly works"

  @TC18
  Scenario: Verify 'Common dropdown' Multi language search are properly works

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate dashboard common dropdown search properly working for multi language "@TC18 Verify 'Common dropdown' Multi language search are properly works"

  @TC19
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown "@TC19 Verify 'Widget Dropdown' are not shown, when user create without select specific stereotype"

  @TC28 @mdgUpdate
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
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
    Then Widget should not contain filter dropdown "@TC28 Verify 'Widget dropdown' can't shown when user inactive the MDG"

  @TC29 @mdgUpdate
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "BPMN2.0::Activity"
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
    Then Widget should not contain filter dropdown "@TC29 Verify 'Widget dropdown' can't shown, when user Delete the MDG"

  @TC30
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "APM_ApplicationService"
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
    Then Widget should contain filter dropdown "@TC30 Verify widget dropdown can able to access by 'anonymous' user for widget shares"

  @TC31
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "APM_ApplicationService"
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
    Then Widget should contain filter dropdown "@TC31 Verify widget dropdown can shown, when user access private share for widget share"

  @TC32
  Scenario: Verify widget dropdown can able to access by 'anonymous' user for Dashboard share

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "APM_ApplicationService"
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
    Then Widget should contain filter dropdown "@TC32 Verify widget dropdown can able to access by 'anonymous' user for Dashboard share"

  @TC33
  Scenario: Verify widget dropdown can shown, when user access private share for Dashboard share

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "LifeCycleRoadMap"
    And  User select "testingElement3" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "APM_ApplicationService"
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
    Then Widget should contain filter dropdown "@TC33 Verify widget dropdown can shown, when user access private share for Dashboard share"

  @TC40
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
    And  User choose "Landscape" chart type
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
    Then Widget should not contain filter dropdown "@TC40 Verify Query based charts does not contain 'widget dropdown' when 'MDG based toggle' button are disable"

  @TC41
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
    And  User choose "Landscape" chart type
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
    Then Widget should not contain filter dropdown "@TC41 Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable"

  @TC42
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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Display Label *" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "Display Label *" dropdown 2 in designer configuration level 1
    And  User select from dropdown "integer"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget dropdown should not contain created other attribute "integer" "@TC42 Verify when user create a chart with Other attributes, widget dropdown View not shown that properties"

  @TC43
  Scenario: Verify when user create a chart with Other attributes, dashboard dropdown View not shown that properties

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Local test package"
    And  User select "Actork" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name level 1
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "BPMN2.0::Activity"
   #Propertie type Build Chart based on
    And  User open "Display Label *" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Tagged Values"
    #Propertie name
    And  User open "Display Label *" dropdown 2 in designer configuration level 1
    And  User select from dropdown "integer"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Dashboard dropdown should not contain created other attribute "integer" "@TC43 Verify when user create a chart with Other attributes, dashboard dropdown View not shown that properties"

  @TC44 @TC45
  Scenario: Validating widget dropdown for two levels landscape charts with different stereotypes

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts5" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User click "Add Group 2" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User select from dropdown "ProlTask"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC44 Verify widget dropdown shown, when user add level 1 for one stereotype & level 2 for another stereotype"
    Then Widget dropdown should contains tagged values based on stereotype "ProlTask" "@TC45 Verify widget dropdown properties are shown based on final level stereotype form designer based"
    Then Dashboard should contain common dropdown
		And  User open Dashboard Filter dropdown
    Then Dashboard dropdown should contains tagged values based on stereotype "ProlTask" "@TC45 Verify widget dropdown properties are shown based on final level stereotype form designer based."

  @TC50 @TC51
  Scenario: Validating widget dropdown for three levels landscape charts with different stereotypes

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts5" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "ProlRequirement"
    And  User open "Stereotype" dropdown 1 in designer configuration level 1

    And  User click "Add Group 2" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User select from dropdown "ProlTask"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2

    And  User click "Add Group 3" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 3
    And  User select from dropdown "Module"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 3

    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC50 verify widget dropdown shown, when user add level for one stereotype & level 2 for same stereotype. & Level 3 for another stereotype"
    Then Widget dropdown should contains tagged values based on stereotype "Module" "@TC51 Verify widget dropdown properties are shown based on final level stereotype form designer based"
#    Then Dashboard dropdown should contains tagged values based on stereotype "Module" "@TC51 Verify widget dropdown properties are shown based on final level stereotype form designer based."

  @TC53
  Scenario: Verify widget dropdown not shown  when last level of stereotypes contain multiple stereotype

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts5" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "ProlRequirement"
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User click "Add Group 2" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User select from dropdown "ProlTask"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User click "Add Group 3" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 3
    And  User select from dropdown "Module"
    And  User select from dropdown "ProlRequirement"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown "@TC53 Verify widget dropdown not shown  when last level of stereotypes contain multiple stereotype"
#    Then Dashboard should not contain common dropdown "@TC53 Verify widget dropdown not shown  when last level of stereotypes contain multiple stereotype"

  @TC54
  Scenario: Verify widget dropdown shown, when user set Level 1 has multiple stereotype & last level contain only one stereotype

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts5" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User select from dropdown "ProlRequirement"
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User click "Add Group 2" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User select from dropdown "ProlTask"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC54 Verify widget dropdown shown , when user set Level 1 has multiple stereotype & last level contain only one stereotype"

  @TC55
  Scenario: Verify widget dropdown shown , when user set Level 1 & Level 2 has multiple stereotype & last level contain only one stereotype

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
    And  User choose "Landscape" chart type
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts5" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User select from dropdown "Module"
    And  User open "Stereotype" dropdown 1 in designer configuration level 1
    And  User click "Add Group 2" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 2
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User select from dropdown "ProlTask"
    And  User select from dropdown "ProlRequirement"
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 2
    And  User click "Add Group 3" button
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User select from dropdown "Dependency"
    #close dropdown
    And  User open "Choose connectorTType" dropdown 1 in designer configuration level 3
    And  User open "Filter bySStereotype" dropdown 1 in designer configuration level 3
    And  User select from dropdown "ProlRequirement"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown "@TC55 Verify widget dropdown shown , when user set Level 1 & Level 2 has multiple stereotype & last level contain only one stereotype"





