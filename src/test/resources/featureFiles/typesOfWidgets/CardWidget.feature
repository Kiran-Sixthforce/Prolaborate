#Author: shaik.mujahid@prolaborate.com
#Project designed by  : Shaik Mujahid
#project purpose : Prolaborate Automation Testing
#  Feature lines updated on - 3Nov2025 - By Kirankumar
@CardWidget

Feature: Prolaborate --- Card_Widget Testing

  Background:
    Given Login as "Admin"
    When  User open repository
    And   User click on burger menu

  @TC01 @TC02
  Scenario: TC01 Check whether Card Widget is available under EA Widgets

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    Then Validate choose a widget page should contain "Cards" in EA widget "TC01 Check whether Card Widget is available under EA Widgets"
    Then Validate Description of "Cards" in EA widget should displayed in chose a widget page "TC02 Check whether Description for Card Widget is shown below"
      | WidgetType          | Description                                                   |
      | Text                | Share information or notes about other widgets                |
      | Images              | Publish any images of your choice                             |
      | Rich Text           | Enhanced formatting to spice up the look and feel             |
      | Hyperlinks          | Add links to Packages, Diagrams and Elements                  |
      | Diagrams            | Publish EA diagrams directly to the dashboard                 |
      | Charts              | Build dynamic and clickable charts in a few clicks            |
      | Reports             | Build insightful reports using custom filters and SQL queries |
      | Cards               | Build insightful Cards using custom filters and SQL queries   |
      | Reviews List        | Track the progress of Reviews                                 |
      | Dashboards          | Publish a dashboard as a widget                               |
      | Integration Reports | Share contextual reports from integrated applications         |

  @TC06
  Scenario: TC06 Check whether Configuration Tab contains Designer, Query & Customized Card levels

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    Then Validate setup pages of Create Card Widget should displayed in appropriate sequence "TC06 Check whether Configuration Tab contains Designer, Query & Customized Card levels"

  @TC07
  Scenario: TC07 Check whether Card Title input Field is displayed under Configuration Tab

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    Then Validate Create Card Widget page Designer Configuration step should contain Card Title filed "TC07 Check whether Card Title input Field is displayed under Configuration Tab"

  @TC08
  Scenario: TC08 Check whether Card Title Input Field accepts Text, Numbers & Special Characters in Input Field

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    Then Validate Card Title field should accept the following values "TC08 Check whether Card Title Input Field accepts Text, Numbers & Special Characters in Input Field"
      | Input Type         | Value             |
      | Text               | CardTitleTest     |
      | Numbers            | 1234567890        |
      | Special Characters | !@#$$%^&*()_+=-   |
      | Mixed              | Text---2222---!@# |

  @TC16
  Scenario: TC16 Check whether Designer Configuration text is displayed under Card Title


    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    Then Validate Designer Configuration displayed under Card title "TC16 Check whether Designer Configuration text is displayed under Card Title"

  @TC17
  Scenario: TC17 Check whether Artifacts based on Sections is displayed on Designer Configuration Page under Browser Selection

    And  User click on the "Sections" option under Repository Configuration
    And  User click "Remove All" button
    And  User click "Remove Anyway" in model window
    And  User expand the "Enterprise Architecture Model"
    And  User drag and drop the "Integration map"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    Then Validate Designer Configuration browser section of create card widget should contain "Integration map" "TC17 Check whether Artifacts based on Sections is displayed on Designer Configuration Page under Browser Selection"

  @TC20
  Scenario: TC20 Check whether Select All levels option can be Checked under specification

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate the child elements and packages should be selected "LifeCycleRoadMap" "TC20 Check whether Select All levels option can be Checked under specification"

  @TC21
  Scenario: TC21 Check whether proper validation is shown when no packages is selected & saved

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Next" button
    Then Validation message should be shown in modal window footer "TC21 Check whether proper validation is shown when no packages is selected & saved"

  @TC22
  Scenario: TC22 Check whether Selected items are displayed on Selected Source

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User select "Charts1" from source selection
    Then Selected item should be shown in selected source field "LifeCycleRoadMap,Charts1" "TC008 Check if the selected source is shown under selected source"

  @TC23
  Scenario: TC23 Check whether Selected Packages are displayed with recursive on Selected Source when Packages are selected using Select All Levels

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User select "Charts1" from source selection
    And  User Unchecked select all levels
    And  User select "Charts2" from source selection
    And  User select "Charts3" from source selection
    Then Validate recursive icon should be shown for following artifacts "LifeCycleRoadMap,Charts1" "TC23 Check whether Selected Packages are displayed with recursive on Selected Source when Packages are selected using Select All Levels"

  @TC24
  Scenario: TC24 Check whether Items are removed from Selected Source when remove button is clicked(X)

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User select "Charts1" from source selection
    And  User remove artifact from selected source "Charts1"
    Then Validate package and child elements should be unchecked in browser "Charts1" "TC24 Check whether Items are removed from Selected Source when remove button is clicked(X)"

  @TC25
  Scenario: TC25 Check whether Items can be viewed in Source Selection when Eye Button is Clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User Unchecked select all levels
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User find artifact from selected source "Module1"
    Then Validate find button clicked artifact should be highlighted in browser "Module1" "TC25 Check whether Items can be viewed in Source Selection when Eye Button is Clicked"

  @TC30 @TC31
  Scenario: TC30 Check whether Specify Type dropdown is displayed under Designer Configuration

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Activity  |
      | Class     |
      | Component |
      | Package   |

  @TC32
  Scenario: TC32 Check whether artifact type can be selected

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select from dropdown "Requirement"
    Then "Type" field should display following values:
      | Component   |
      | Requirement |

  @TC33 @TC34
  Scenario: TC33 Check whether Specify Stereotype dropdown is displayed under Designer Configuration

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User expand the "Charts2"
    And  User expand the "Application Domain"
    And  User select "Projects" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Activity              |
      | Class                 |
      | ArchiMate_WorkPackage |
      | ArchiMate_WorkPackage |
      | component             |
      | Package               |

  @TC35
  Scenario: TC35 Check whether stereotypes should be displayed based on filtered Type

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    #closing purpose
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Module |

  @TC36
  Scenario: TC36 Check whether stereotypes are listed with Fully Qualified name when toggled ON (Fully Qualified Name option)

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User "ON" fully qualified name
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then dropdown should display following values:
      | Prolaborate::Module   |
      | UML::Package          |
      | Prolaborate::ProlTask |

  @TC37
  Scenario: TC37 Check whether selected stereotype should be listed on bar

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    #Designer Configuration
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    Then "Stereotype" field should display following values:
      | Module |

  @TC38 @TC40 @TC41 @TC42 @TC46
  Scenario: Validating Filter By Property Field

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Feature"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    Then Filter by property dropdown filed should be shown "TC38 Check whether Filter by Property is displayed under Designer Configuration Tab"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    Then Dropdown should shown "Basic Properties,Tagged Values"
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    Then The Condition field and values field should be disable state "TC46 Check whether Search dropdown, Condition & Filter values gets grey out when Filter type is not selected"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Alias        |
      | Author       |
      | Complexity   |
      | CreatedDate  |
      | Keywords     |
      | ModifiedDate |
      | Name         |
      | Phase        |
      | Status       |
      | Stereotype   |
      | Version      |
    And  User select from dropdown "Author"
    Then The Condition field and values field should be enabled state "TC46 Check whether Search dropdown, Condition & Filter values gets grey out when Filter type is not selected"

  @TC39
  Scenario: TC39 Check whether tooltip is seen when hovered on ? icon near Filter by Property

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate tooltip should be displayed on "Filter by Property" info icon

  @TC43
  Scenario: TC43 Check whether Condition Dropdown box lists IN or NOT IN options

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    And  User open "Filter by Property" dropdown 3 in designer configuration level 0
    Then Filter by property condition drop down should be shown all conditions "TC43 Check whether Condition Dropdown box lists IN or NOT IN options"

  @TC44 @TC45
  Scenario: TC45 Check whether user can add multiple values manually based on Filter

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User open "Filter by Property" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Filter by Property" dropdown 2 in designer configuration level 0
    And  User select from dropdown "Name"
    Then Filter value field should be accepts multiple input values "TC44 TC45 Check whether user can add multiple values manually based on Filter"

  @TC47
  Scenario: TC47 Check whether proper validation is shown when hovered on grey out Search dropdown, Condition & Filter values

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate Filter by Property search, condition, filter value fields should display proper tooltip message when disable state "TC47 Check whether proper validation is shown when hovered on grey out Search dropdown, Condition & Filter values"

  @TC48
  Scenario: TC48 Check whether "Display Results Based On" text  is displayed

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Display Result Based On dropdown filed should be shown "TC48 Check whether Display Results Based On text  is displayed"

  @TC49
  Scenario: TC49 Check whether tooltip is seen when hovered on ? icon near Display Results Based On

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate tooltip should be displayed on "Display Result Based On" info icon

  @TC50 @TC51 @TC52 @TC55
  Scenario: TC50 Check whether Count option is displayed under Display Results Based On

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate count option should be displayed under Displayed Result Based On "TC50 Check whether Count option is displayed under Display Results Based On"
    Then Validate tooltip should be displayed on Count info icon "TC51 Check whether tooltip is seen when hovered on ? icon near Count"
    Then Validate count option should be selected under Displayed Result Based On "TC52 Check whether radio button is seen near Count and can be selected"
    Then The type field and search field should be disable state "TC55 Check whether Filter Options should grey out under Count when Count Option is selected"

  @TC53 @TC172
  Scenario: TC53 Check whether Count is rendered in Card when configured using count option

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "12" "TC53 TC172 Check whether Count is rendered in Card when configured using count option"

  @TC54
  Scenario: TC54 Check whether Count is rendered in Card based on no. of Elements Filtered

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User select from dropdown "Requirement"
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "ProlTask"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "2" "TC54 Check whether Count is rendered in Card based on no. of Elements Filtered"

  @TC56 @TC57 @TC58 @TC59 @TC60 @TC61 @TC62
  Scenario: Validating Sum option under Display Results Based On

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    Then Validate sum option should be displayed under Displayed Result Based On "TC56 Check whether Sum option is displayed under Display Results Based On"
    Then Validate tooltip should be displayed on Sum info icon "TC57 Check whether tooltip is seen when hovered on ? icon near Sum"
    And  User select Sum radio button
    Then Validate sum option should be selected under Displayed Result Based On "TC58 Check whether radio button is seen near Sum and can be selected"
    Then The type field should be enable state "TC59 Check whether Filter Option(Select Type) is displayed under Sum when Sum is selected"
    Then The search field should be disable state "TC60 Check whether Search Option gets grey out when Filter type is not selected"
    Then Validate Displayed Result Based On search field should display proper tooltip message when disable state "TC61 Check whether proper validation is shown when hovered on greyout Search option"
    And  User open "Display Result Based On" dropdown 1 in designer configuration level 0
    Then Dropdown should shown "Basic Properties,Tagged Values"
    And  User select from dropdown "Basic Properties"
    Then The search field should be enable state "TC60 Check whether Search Option gets grey out when Filter type is not selected"

  @TC63
  Scenario: TC63 Check whether Search dropdown should display properties based on Filters of Type, Stereotype,Property & Type (under Display Information)

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Feature"
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select Sum radio button
    And  User open "Display Result Based On" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Basic Properties"
    And  User open "Display Result Based On" dropdown 1 in designer configuration level 0
    And  User open "Display Result Based On" dropdown 2 in designer configuration level 0
    Then "Filter by Property" dropdown should list
      | Alias        |
      | Author       |
      | Complexity   |
      | CreatedDate  |
      | Keywords     |
      | ModifiedDate |
      | Name         |
      | Phase        |
      | Status       |
      | Stereotype   |
      | Version      |

  @TC64
  Scenario: TC64 Check whether proper sum of All Tagged values is rendered in Card

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User select Sum radio button
    And  User open "Display Result Based On" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Tagged Values"
    And  User open "Display Result Based On" dropdown 1 in designer configuration level 0
    And  User open "Display Result Based On" dropdown 2 in designer configuration level 0
    And  User select from dropdown "demo"
    And  User open "Display Result Based On" dropdown 2 in designer configuration level 0
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "5" "TC64 Check whether proper sum of All Tagged values is rendered in Card"

  @TC82
  Scenario: TC82 Check whether Card Title input Field is displayed when switched to Query Tab

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Skip to Query" button in model window
    Then Validate Create Card Widget page Query Configuration step should contain Card Title filed "TC82 Check whether Card Title input Field is displayed when switched to Query Tab"

  @TC83
  Scenario: TC83 Check whether Level 1 query is displayed under Query Configuration

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Skip to Query" button in model window
    Then Validate Query input field should displayed under Query Configuration "TC83 Check whether Level 1 query is displayed under Query Configuration"

  @TC84
  Scenario: TC84 Check whether Level 1 query is clickable which displays/hides query when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    Then Validate query field should be able to Expand Collapse "TC84 Check whether Level 1 query is clickable which displays/hides query when clicked"

  @TC85
  Scenario: TC85 Check whether Level 1 query is generated when designer based configuration is made

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    Then Validate query textarea should be contain auto generated query based on designer configuration "TC85 Check whether Level 1 query is generated when designer based configuration is made"

  @TC90 @TC91
  Scenario: TC90 To check whether user is able to edit query when Edit Auto Generated Query is Toggled ON

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User ON edit auto-generated query
    And  User click "Ok" in model window
    Then Validate query textarea should be Editable "TC90 To check whether user is able to edit query when Edit Auto Generated Query is Toggled ON"
    Then validate prev button in Query Configuration page should hidden "TC91 check whether Designer Configuration is changed to Query Based Configuration and hided the previous button when Edit Auto Generated Query is Toggled ON"

  @TC95
  Scenario: TC95 To check whether user is able to view List of Place Holder Names & Value list when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "BusinessActor"
    And  User click "Next" button
    And  User click "Set Placeholder Values" button
    Then Stereotype field shown selected stereotype in Lifecycle Road Map designer configuration "BusinessActor" "TC95 To check whether user is able to view List of Place Holder Names & Value list when clicked"

  @TC96
  Scenario: TC96 To check whether sample query is displayed under Note

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User click "Next" button
    Then Validate Query Configuration section should contains notes section "TC96 To check whether sample query is displayed under Note"

  @TC97
  Scenario: TC97 To check whether Copy Query copies Query & Displays 'Copied to clipboard' when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User click "Next" button
    And  User click "Copy Query" button
    Then Validate query should be copied when Copy Query button clicked "TC97 To check whether Copy Query copies Query & Displays 'Copied to clipboard' when clicked"

  @TC98
  Scenario: TC98 To check whether Query & Identity Place Holders popup is displayed when Execute option is clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "LifeCycleRoadMap" from source selection
    And  User click "Next" button
    And  User click "Execute" button
    Then Validate Execute Query model window should contain Query and Identified Placeholders sections "TC98 To check whether Query & Identity Place Holders popup is displayed when Execute option is clicked"

  @TC99
  Scenario: TC99 To check whether Identity Place Holders popup is displayed with name & values

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Execute" button
    Then Validate Placeholder should be shown "RecursiveGUIDS" "{C49C9CA8-AA40-4adf-981A-09DF70D2A95F}" "TC99 To check whether Identity Place Holders popup is displayed with name & values"
    Then Validate Placeholder should be shown "type" "component" "TC99 To check whether Identity Place Holders popup is displayed with name & values"
    Then Validate Placeholder should be shown "stereotype" "module" "TC99 To check whether Identity Place Holders popup is displayed with name & values"
    Then Validate Placeholder should be shown "fqname" "prolaborate::module" "TC99 To check whether Identity Place Holders popup is displayed with name & values"

  @TC100
  Scenario: TC100 To check whether Preview Table is displayed for Identity Place Holders when Execute button is clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Execute" button
    And  User click "Execute" in model window
    Then Validate Preview table should displayed in Execute Query model window "TC100 To check whether Preview Table is displayed for Identity Place Holders when Execute button is clicked"

  @TC101
  Scenario: TC101 To check whether value for Place Holder should be saved once Save Value is clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User click "Next" button
    And  User ON edit auto-generated query
    And  User click "Ok" in model window
    And  User click "Execute" button
    And  User enter placeholder value of "type" is "Requirement"
    And  User click "Save Value" in model window
    Then Validate Placeholder updated alert message should be shown "TC101 To check whether value for Place Holder should be saved once Save Value is clicked"

  @TC102
  Scenario: TC102 Check whether Query is displayed when execute is clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Component"
    And  User click "Next" button
    And  User click "Execute" button
    Then Validate Execute Query model window should display query "TC102 Check whether Query is displayed when execute is clicked"

  @TC103
  Scenario: TC103 Check whether preview table is viewed using Query by clicking execute

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User open "Stereotype" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Module"
    And  User click "Next" button
    And  User click "Execute" button
    And  User expand the Query in Execute Query model window
    And  User click "Execute" in model window
    Then Validate Preview table should displayed in Execute Query model window "TC103 Check whether preview table is viewed using Query by clicking execute"

  @TC104 @TC173
  Scenario: TC104 TC173 Check whether custom query based on count display proper value in Card

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select  CONVERT(COUNT(*), CHAR) as cards from t_object where Object_Type = 'class'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "517" "TC104 Check whether custom query based on count display proper value in Card"

  @TC116
  Scenario: TC116 Check whether proper validation is shown when invalid query is given

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate error message should shown for invalid query used in card widget "TC116 Check whether proper validation is shown when invalid query is given"

  @TC117
  Scenario: TC117 To Check whether Card Title input Field is displayed when switched to Customize Card Tab

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Create Card Widget page Customize Card step should contain Card Title filed "TC117 To Check whether Card Title input Field is displayed when switched to Customize Card Tab"

  @TC118 @TC119
  Scenario: TC118 To Check whether Card Settings Tab is displayed under Card Settings

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Card Settings sections should be displayed under Customize Card "TC118 To Check whether Card Settings Tab is displayed under Card Settings"
    Then Validate Card Settings sections should contain Card Definition input field "TC119 To Check whether Card Definition input field is displayed under Customized Card Tab"

  @TC120
  Scenario: TC120 To Check whether Card Description Input Field accepts Text, Numbers & Special Characters in Input Field

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Card Definition field should accept the following values "TC120 To Check whether Card Description Input Field accepts Text, Numbers & Special Characters in Input Field"
      | Input Type         | Value             |
      | Text               | CardTitleTest     |
      | Numbers            | 1234567890        |
      | Special Characters | !@#$$%^&*()_+=-   |
      | Mixed              | Text---2222---!@# |

  @TC121 @TC122 @TC123
  Scenario: TC121 To Check whether Total Remaining Character should be displayed below Card Definition bar

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Character Counter should displayed under Card Definition input filed "60/60" "TC121 To Check whether Total Remaining Character should be displayed below Card Definition bar"
    And  User enters 30 characters in the Card Definition input field
    Then Validate Character Counter should displayed under Card Definition input filed "30/60" "TC123 To Check whether Total Remaining Character should get decreased when characters are entered in Card Definition Box"

  @TC124
  Scenario: TC124 To Check whether Total Remaining Character should get decreased when spaces are entered in Card Definition Box

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Test      " into "Card Definition"
    Then Validate Character Counter should displayed under Card Definition input filed "50/60" "TC124 To Check whether Total Remaining Character should get decreased when spaces are entered in Card Definition Box"

  @TC125
  Scenario: TC125 To Check whether Card Definition Input Field should not accept when characters reaches above 60

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enters 65 characters in the Card Definition input field
    Then Card Definition input field only 60 characters should be accepted "TC125 To Check whether Card Definition Input Field should not accept when characters reaches above 60"

  @TC126 @TC127 @TC128 @TC129
  Scenario: TC126 To Check whether symbol drop down is displayed under card settings

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Symbol dropdown filed should be shown "TC126 To Check whether symbol drop down is displayed under card settings"
    Then Validate tooltip should be displayed on "Symbol" info icon
    Then Validate Symbol dropdown value should be "None" "TC128 To Check whether Symbol dropdown should be displayed as None as default"
    And  User open Symbol dropdown
    Then Validate Dropdown should listed appropriate values "TC129 To Check whether Symbol dropdown contains $, Euro,Yen Pounds, Percentage"

  @TC130 @TC131 @TC132 @TC134 @TC137
  Scenario: TC130 To Check whether selected symbol should be displayed in Card Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then PrefixSuffix dropdown filed should be shown "TC131 Check whether Prefix/Suffix dropdown is displayed near symbol"
    Then Validate tooltip should be displayed on "Prefix/Suffix" info icon
    Then PrefixSuffix dropdown filed should be disable state "TC132 To Check whether dropdown should grey out by default"
    And  User open Symbol dropdown
    And  User select from dropdown "Dollar"
    And  User open Prefix/Suffix dropdown
    Then Validate PrefixSuffix Dropdown should listed appropriate values "TC134 To Check whether dropdown displays both Prefix & Suffix when clicked"
    And  User select from dropdown "Prefix"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "$3" "TC130 TC137 To Check whether selected symbol should be displayed in Card Widget"

  @TC135
  Scenario: TC135 Check whether Suffix should be displayed by default when Symbol is clicked as Percentage

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open Symbol dropdown
    And  User select from dropdown "Percentage"
    Then Validate Prefix/Suffix dropdown value should be "Suffix" "TC135 Check whether Suffix should be displayed by default when Symbol is clicked as Percentage"

  @TC136
  Scenario: TC136 Check whether Prefix/Suffix is displayed empty when None Symbol is selected

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Prefix/Suffix dropdown value should be "Select" "TC136 Check whether Prefix/Suffix is displayed empty when None Symbol is selected"

  @TC138
  Scenario: TC138 Check whether selected symbol in Suffix Format should be displayed in Card Widget when Suffix is selected

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open Symbol dropdown
    And  User select from dropdown "Dollar"
    And  User open Prefix/Suffix dropdown
    And  User select from dropdown "Suffix"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "3$" "TC138 Check whether selected symbol in Suffix Format should be displayed in Card Widget when Suffix is selected"

  @TC139 @TC147 @TC155
  Scenario: Validating Title Format, Data Format, Definition Format

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Card setting should contains Title Format section appropriate fields "TC139 Check whether Tittle format should contain Font Family Dropdown, Size & Color"
    Then Card setting should contains Data Format section appropriate fields "TC147 Check whether Data format should contain Font Family Dropdown, Size & Color"
    Then Card setting should contains Definition Format section appropriate fields "TC155 Check whether Definition format should contain Font Family Dropdown, Size & Color"

  @TC140 @TC148 @TC156
  Scenario: Validating Font Family displays list of Fonts when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    Then Validate Title Format section Font Family dropdown listed appropriate values "TC140 Check whether Font Family displays list of Fonts when clicked"
    Then Validate Data Format section Font Family dropdown listed appropriate values "TC148 Check whether Font Family displays list of Fonts when clicked"
    Then Validate Definition Format section Font Family dropdown listed appropriate values "TC156 Check whether Font Family displays list of Fonts when clicked"

  @TC141
  Scenario: TC141 Check whether selected Font for Title Format is displayed in Card Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open font family dropdown in Card Settings Title Format
    And  User select from dropdown "Arial"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview title should render Properly with selected font family "Arial" "TC141 Check whether selected Font for Title Format is displayed in Card Widget"

  @TC142 @TC144
  Scenario: TC142 Check whether user can enter sizes manually

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  Enter card setting Title Format Size "20"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview title should render Properly with mentioned Size "20" "TC142 TC144 Check whether user can enter sizes manually"

  @TC143
  Scenario: TC143 Check whether Size should accept only number & throws validation if any other

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  Enter card setting Title Format Size "2@e0"
    Then The Size input Field of Title Format should accept numbers only "20" "TC143 Check whether Size should accept only number & throws validation if any other"

  @TC145 @TC146
  Scenario: TC145 Check whether Color should display list of supported colours when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User select a color for Title Format "#fff500"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview title should render Properly with mentioned Color "#fff500" "TC145 TC146 Check whether selected Color for Title Format is displayed in Card Widget"

  @TC149
  Scenario: TC149 Check whether selected Font for Data Format is displayed in Card Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open font family dropdown in Card Settings Data Format
    And  User select from dropdown "Arial"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview content should render Properly with selected font family "Arial" "TC149 Check whether selected Font for Data Format is displayed in Card Widget"

  @TC150 @TC152
  Scenario: TC150 Check whether user can enter sizes manually

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  Enter card setting Data Format Size "20"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview content should render Properly with mentioned Size "20" "TC150 TC152 Check whether user can enter sizes manually"

  @TC151
  Scenario: TC151 Check whether Size should accept only number & throws validation if any other

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  Enter card setting Data Format Size "2@e0"
    Then The Size input Field of Data Format should accept numbers only "20" "TC151 Check whether Size should accept only number & throws validation if any other"

  @TC153 @TC154
  Scenario: TC153 Check whether Color should display list of supported colours when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User select a color for Data Format "#2889e9"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview content should render Properly with mentioned Color "#2889e9" "TC153 TC154 Check whether Color should display list of supported colours when clicked"

  @TC157
  Scenario: TC157 Check whether selected Font for Definition Format is displayed in Card Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User open font family dropdown in Card Settings Definition Format
    And  User select from dropdown "Arial"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview Definition should render Properly with selected font family "Arial" "TC157 Check whether selected Font for Definition Format is displayed in Card Widget"

  @TC158 @TC160
  Scenario: TC158 Check whether user can enter sizes manually

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  Enter card setting Definition Format Size "20"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview definition should render Properly with mentioned Size "20" "TC158 TC160 Check whether user can enter sizes manually"

  @TC159
  Scenario: TC159 Check whether Size should accept only number & throws validation if any other

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  Enter card setting Definition Format Size "2@e0"
    Then The Size input Field of Definition Format should accept numbers only "20" "TC159 Check whether Size should accept only number & throws validation if any other"

  @TC161 @TC162
  Scenario: TC161 Check whether Color should display list of supported colours when clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User select a color for Definition Format "#2889e9"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget preview Definition should render Properly with mentioned Color "#2889e9" "TC161 TC162 Check whether Color should display list of supported colours when clicked"

  @TC163
  Scenario: TC163 Check whether card Preview Box is displayed under Card Preview Title

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    Then Validate Card preview box should shown in card settings page "TC163 Check whether card Preview Box is displayed under Card Preview Title"

  @TC164 @TC165 @TC166
  Scenario: TC164 Check whether Refresh Chart Preview button is displayed in the Page

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Refresh Card Preview" button
    Then Validate card widget should render Properly "12" "TC165 Check whether Card Settings Configuration is displayed on Card Preview when Clicked on Refresh Chart Preview"
    Then Validate card widget preview title should render Properly with selected font family "Arial" "TC166 Check whether Card Title is Displayed in Card Preview Display"

  @TC167 @TC168
  Scenario: TC167 Check whether selected Symbol is Displayed in Card Preview Display

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open Symbol dropdown
    And  User select from dropdown "Dollar"
    And  User open Prefix/Suffix dropdown
    And  User select from dropdown "Prefix"
    And  User click "Refresh Card Preview" button
    Then Validate card widget should render Properly "$12" "TC167 Check whether selected Symbol is Displayed in Card Preview Display"
    And  User open Prefix/Suffix dropdown
    And  User select from dropdown "Suffix"
    And  User click "Refresh Card Preview" button
    Then Validate card widget should render Properly "12$" "TC168 Check whether Symbol based on Prefix/ Suffix Position is Displayed in Card Preview Display"

  @TC169
  Scenario: TC169 Check whether configured Title Format with Font, Size & Colour is displayed in Card Preview Display

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open font family dropdown in Card Settings Title Format
    And  User select from dropdown "Arial"
    And  Enter card setting Title Format Size "20"
    And  User select a color for Title Format "#fff500"
    And  User click "Refresh Card Preview" button
    Then Validate card widget preview title should render Properly with selected font family "Arial" "TC169 Check whether configured Title Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview title should render Properly with mentioned Size "20" "TC169 Check whether configured Title Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview title should render Properly with mentioned Color "#fff500" "TC169 Check whether configured Title Format with Font, Size & Colour is displayed in Card Preview Display"

  @TC170
  Scenario: TC170 Check whether configured Date Format with Font, Size & Colour is displayed in Card Preview Display

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User open font family dropdown in Card Settings Data Format
    And  User select from dropdown "Arial"
    And  Enter card setting Data Format Size "20"
    And  User select a color for Data Format "#fff500"
    And  User click "Refresh Card Preview" button
    Then Validate card widget preview content should render Properly with selected font family "Arial" "TC170 Check whether configured Date Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview content should render Properly with mentioned Size "20" "TC170 Check whether configured Date Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview content should render Properly with mentioned Color "#fff500" "TC170 Check whether configured Date Format with Font, Size & Colour is displayed in Card Preview Display"

  @TC171
  Scenario: TC171 Check whether configured Definition Format with Font, Size & Colour is displayed in Card Preview Display

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User open font family dropdown in Card Settings Definition Format
    And  User select from dropdown "Arial"
    And  Enter card setting Definition Format Size "20"
    And  User select a color for Definition Format "#fff500"
    And  User click "Refresh Card Preview" button
    Then Validate card widget preview Definition should render Properly with selected font family "Arial" "TC171 Check whether configured Definition Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview definition should render Properly with mentioned Size "20" "TC171 Check whether configured Definition Format with Font, Size & Colour is displayed in Card Preview Display"
    Then Validate card widget preview Definition should render Properly with mentioned Color "#fff500" "TC171 Check whether configured Definition Format with Font, Size & Colour is displayed in Card Preview Display"

  @TC174
  Scenario: TC174 Check whether Card Widget is displayed based onCard Setting Configuration

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly with title "Test" "TC174 Check whether Card Widget is displayed based onCard Setting Configuration"
    Then Validate card widget should render Properly "3" "TC174 Check whether Card Widget is displayed based onCard Setting Configuration"
    Then Validate card widget should render Properly with Definition "Automation" "TC174 Check whether Card Widget is displayed based onCard Setting Configuration"

  @TC175
  Scenario: TC175 Check whether Card Widget background is White by Default

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate background of widget should be white "TC175 Check whether Card Widget background is White by Default"

  @TC176
  Scenario: TC176 Check whether 5 Icons are Displayed when hovered on Card widget on Dashboard

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then It shown proper tooltip names are mention in below while mouse hover on "Test" 1
      | Refresh     |
      | Share       |
      | View        |
      | Maximize    |
      | Discussions |

  @TC177
  Scenario: TC177 Check whether Discussion Tab is opened when discussion icon is clicked

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Discussions" on the "Widget1" widget
    Then Validate Discussions create page should be displayed "TC177 Check whether Discussion Tab is opened when discussion icon is clicked"

  @TC178 @TC179
  Scenario: TC178 Check whether Card Widget is Maximized/Minimized when Clicked once/twice

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Validate Widget1 should be in full view "TC178 Check whether Card Widget is Maximized/Minimized when Clicked once/twice"
    Then Validate widget1 buttons should be displayed "TC179 Check whether all widget icons are displayed when widget is maximized"
      | Refresh     |
      | Share       |
      | View        |
      | Minimize    |
      | Discussions |
    And  User click "Minimize" on the "Widget1" widget toolbar
    Then Validate Widget1 should be minimized "TC178 Check whether Card Widget is Maximized/Minimized when Clicked once/twice"

  @TC180
  Scenario: 'TC180 Check whether Card Widget can be shared through Public Link using Share icon

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Share" on the "Widget1" widget
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Validate card widget should render Properly "3" "TC180 Check whether Card Widget can be shared through Public Link using Share icon"

  @TC181
  Scenario: TC181 Check whether Card Widget can be shared through Private Link using Share icon

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Share" on the "Widget1" widget
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Validate card widget should render Properly "3" "TC180 Check whether Card Widget can be shared through Public Link using Share icon"

  @TC197
  Scenario: TC197 Check whether user is able to View Card Widget in View Mode

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate card widget should render Properly "3" "TC197 Check whether user is able to View Card Widget in View Mode"

  @TC199
  Scenario: TC199 Check whether Respective Icon (Refresh, Discussion and Share) should Function working fine in View mode of card widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate card widget should render Properly "3" "TC197 Check whether user is able to View Card Widget in View Mode"
    Then Validate Refresh button should working properly for widget "TC199 Check whether Respective Icon (Refresh, Discussion and Share) should Function working fine in View mode of card widget"
    And  User click "Share" button
    Then Validate Share form should be displayed "TC199 Check whether Respective Icon (Refresh, Discussion and Share) should Function working fine in View mode of card widget"
    And  User click "Discuss" button
    Then Validate Discussions create page should be displayed "TC199 Check whether Respective Icon (Refresh, Discussion and Share) should Function working fine in View mode of card widget"

  @TC200 @TC204 @TC207
  Scenario: TC200 Check whether user is able to view Configure Option through Edit Dash Board Mode & TC204 Check whether Delete Option is displayed on Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    Then Validate Redirect to Edit Dashboard page "TC200 Check whether user is able to view Configure Option through Edit Dashboard Mode"
    Then Validate widget delete button should be shown "TC204 TC207 Check whether Delete Option is displayed on Widget"

  @TC201
  Scenario: TC201 Check whether configure option redirects to Designer Page when Card is created based on Designer

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    Then Validate setup pages of Create Card Widget should displayed in appropriate sequence "TC201 Check whether configure option redirects to Designer Page when Card is created based on Designer"

  @TC202
  Scenario: TC202 Check whether user can move to next page(query) from Designer through Configure Option

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    And  User click "Next" button
    Then Validate query textarea should be contain auto generated query based on designer configuration "TC202 Check whether user can move to next page(query) from Designer through Configure Option"

  @TC203
  Scenario: TC203 Check whether configure option redirects to Query Page when Card is created based on Query

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select  CONVERT(COUNT(*), CHAR) as cards from t_object where Object_Type = 'class'
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    And  User click on configure of Widget "Widget1"
    Then Validate Query input field should displayed under Query Configuration "TC203 Check whether configure option redirects to Query Page when Card is created based on Query"

  @TC205 @TC206
  Scenario: TC205 Check whether Delete Option Deletes the Configured Widget

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Edit" button
    And  Delete widget "Widget1"
    Then Validate delete widget type should disappeared in widget container "TC205 TC206 Check whether Delete Option Deletes the Configured Widget"

  @TC211
  Scenario: TC211 Check whetherAD/AD Group user is able to create Card Widget

    When User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User select "Add Active Directory User" tab
    And  Select the active directory domain
    And  Select AD user with AccessProfile "TestACP"
    And  User click "Add Users" button
    And  Sign out the user
    And  Login as "AD user"
    And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Cards" widget plus icon
    And  User enter "Test" into "Card Title"
    And  User expand the "Enterprise Architecture Model"
    And  User select "Charts1" from source selection
    And  User click "Next" button
    And  User click "Next" button
    And  User enter "Automation" into "Card Definition"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Validate card widget should render Properly "3" "TC211 Check whetherAD/AD Group user is able to create Card Widget"

  @Card_Widget_TC146
  Scenario: TC212 Check whether Card Widget can be configured with all type of widget in Dashboard

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Text "
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Images "
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Rich Text "
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Hyperlinks "
    And  User click on "Cancel" 3
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Diagrams "
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Charts "
    And  User click on "Close" 1
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Reports "
    And  User click on "Close" 1
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Reviews List "
    And  User click on "Cancel" 2
    And  User click on add "Widgets" +icon 3
    And  User click on type widget " Integration Reports "
    And  User click on "Cancel" 2
    And  User enter "dashboard11" into "Name *"
    And  User click "Save" button
    And  User click on Menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "dashboard11" Dashboards
    Then It shows " Card " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Text " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Image Content " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Rich Text " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Hyperlinks " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Diagrams " 1 text "widget configured in card widget" __ row no 213
    Then It shows " CHART " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Card " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Reports " 1 text "widget configured in card widget" __ row no 213
    Then It shows " Reviews " 1 text "widget configured in card widget" __ row no 213
    And User click on "Cancel" 1
    And User logout

  @TC213
  Scenario: TC213 Check whether proper validation is shown in Cards when Card is Added & NOT Configured

    When User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Cards" widget plus icon
    And  User click "Cancel" in model window
    Then Validate proper validation message should shown in widget content when not configured "TC213 Check whether proper validation is shown in Cards when Card is Added & NOT Configured"


