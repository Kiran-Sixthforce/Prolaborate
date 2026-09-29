#Author: kirankumar
@DynamicChart @Bar
Feature: Dynamic charts - Bar

  Background:
    Given Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type

  @TC01
  Scenario: Check if user can able add Bar chart

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "Module1"

  @TC04
  Scenario: Check if chart values can be shown based on value assign basic property or tagged value while creating

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Requirement                   |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              | Basic Properties              |
      | Property Search                      | Name                          |
      | Condition                            |                               |
      | Filter Value(s)                      | ProlTask2                     |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "ProlTask2"

  @TC06
  Scenario: Verify Dashboard Dropdown are not shown, when user create without select specific stereotype

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component                     |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC07
  Scenario: Verify Common dropdown not shown, when user create one chart with single stereotype & create another chart with another stereotype

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    Then Dashboard should not contain common dropdown

  @TC08
  Scenario: Verify common dropdown not shown, when MDG inactive or delete state

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click Edit on action column of "ProlaborateMDG" MDG
    And  User disable the "Add MDG Active" toggle
    And  User click "Update" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    Then Dashboard should not contain common dropdown

  @TC09 @TC16 @TC10 @TC11 @TC13
  Scenario: Validating Dashboard Common Dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    Then Dashboard should contain common dropdown
    Then Dashboard common dropdown should be clickable "@TC10 Check if user can able to access the Common dropdown options by clicking on it."
    Then Dashboard common dropdown should contain basic property and tagged values
    Then Dashboard common dropdown should display following tagged values:
      | Tagged Values    |
      | Iteration        |
      | Prol Priority    |
      | Prol Status      |
      | Release Versions |
      | boolean          |
      | demo             |
      | äöüandß          |
      | Добропожаловать  |
      | أهلًاسهلًا       |

  @TC14
  Scenario: Validating 'Reset to default' in dashboard common dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should contain reset to default option

  @TC15 @TC17 @TC20
  Scenario: Validate all charts are render based on selection and it is back to created state when click 'Reset to default'

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Version                       |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Dashboard should contain common dropdown
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "demo"
    Then Validate all charts are rendered based on the choose property in common dropdown "demo=1"
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "Reset to default"
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "Module1"
    And  User click "testDashboard" in breadcrumbs
    And  User click "View" on the "Widget2" widget toolbar
    Then Chart should render based on following "1.5"

  @TC19
  Scenario: Verify"Common dropdown" Multi language search are properly works.

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    Then Dashboard common dropdown search should properly working for multi language
      | InputData        |
      | Iteration        |
      | Prol Priority    |
      | Prol Status      |
      | Release Versions |
      | boolean          |
      | demo             |
      | äöüandß          |
      | Добропожаловать  |
      | أهلًاسهلًا       |

  @TC21
  Scenario: Verify user can select Multi language properties in 'common dropdown', the charts are render based on selection

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Version                       |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    And  User select from dropdown "äöüandß"
    Then Validate all charts are rendered based on the choose property in common dropdown "äöüandß=3"

  @TC22 @TC23
  Scenario: Verify inherited properties are properly shown in common dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Business Domain > Test Pack |
      | Source Name                          | Inherited attribute                                         |
      | Specify Type                         |                                                             |
      | Specify Stereotype                   | ChoreographyModel                                           |
      | Fully Qualified Name                 |                                                             |
      | Filter by Property Type              |                                                             |
      | Property Search                      |                                                             |
      | Condition                            |                                                             |
      | Filter Value(s)                      |                                                             |
      | Y-Axis Property Type                 | Basic Properties                                            |
      | Y-Axis Property Name                 | Name                                                        |
      | Group values in Y-axis Property Type |                                                             |
      | Group values in Y-axis Property Name |                                                             |
      | Group values By                      |                                                             |
      | X-Axis By                            |                                                             |
      | X-Axis Property Type                 |                                                             |
      | X-Axis Property Name                 |                                                             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should display following tagged values:
      | Tagged Values |
      | isClosed      |
    And  User select from dropdown "isClosed"
    Then Chart should render based on following "false"

  @TC24 @TC25
  Scenario: Verify technology properties are properly shown in common dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should display following tagged values:
      | Tagged Values            |
      | demo                     |
      | activityType             |
      | adHoc                    |
      | adHocOrdering            |
      | cancelRemainingInstances |
      | implementation           |
      | instantiate              |
      | isATransaction           |
      | isForCompensation        |
      | loopCharacteristics      |
      | state                    |
      | taskType                 |
      | triggeredByEvent         |
      | behavior                 |
      | testBefore               |
      | isACalledActivity        |
      | isSequential             |
      | boolean                  |
      | äöüandß                  |
      | Добропожаловать          |
      | أهلًاسهلًا               |
    And  User select from dropdown "adHoc"
    Then Chart should render based on following "false"

  @TC26
  Scenario: Verify user hide one property in form designer, that property does not shown in common dropdown.

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "Actork" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    Then Dashboard common dropdown should not contains following property "adHoc"

  @TC27
  Scenario: Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Tagged Values                                      |
      | Y-Axis Property Name                 | adHoc                                              |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "1" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User open Dashboard Filter dropdown
    Then Validate dashboard common dropdown should shown hidden properties "adHoc" "@TC27 Verify if suppose user create one chart with one property , that property are hide in form designer, common dropdown are shown created property"

  @TC28
  Scenario: Verify 'Widget Dropdown' are not shown, when user create without select 'specific stereotype'

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component                     |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown

  @TC29 @TC30 @TC31 @TC35
  Scenario: Validating Dashboard Widget Filter Dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown
    Then Widget filter dropdown should be clickable
    Then Widget filter dropdown should contain basic property and tagged values
    Then Widget filter dropdown should display following tagged values:
      | Tagged Values    |
      | Iteration        |
      | Prol Priority    |
      | Prol Status      |
      | Release Versions |
      | boolean          |
      | demo             |
      | äöüandß          |
      | Добропожаловать  |
      | أهلًاسهلًا       |

  @TC32
  Scenario: Verify chart created properties are only shown in widget dropdown 'Basic properties'

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Version                       |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Widget 1 filter dropdown should contain created basic properties only "Name"
    And  User click "Minimize" on the "Widget1" widget toolbar
    And  User click "Maximize" on the "Widget2" widget toolbar
    Then Widget 2 filter dropdown should contain created basic properties only "Version"

  @TC33 @TC70
  Scenario: Validation dynamic dropdown on widget and refresh button

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "1"
    And  User click "Refresh" button
    Then Chart should render based on following "Module1"

  @TC34
  Scenario: Verify widget Dropdown search are properly works

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown search properly working "@TC34 Verify widget Dropdown search are properly works"

  @TC36
  Scenario: Verify charts are properly render, when user select multi language properties 'Widget dynamic dropdown'

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "äöüandß"
    Then Chart should render based on following "3"

  @TC38
  Scenario: verify widget dropdown not showing any properties, when user Hide the Basic Attributes header .

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "Actork" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hide "Basic Attributes" Form Designer group
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    Then Widget filter dropdown should display following basic properties:
      | Basic Properties |
      | Name             |
      | Author           |

  @TC39
  Scenario: Verify Hide property are shown in dropdown, when user create a chart with that property

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "Actork" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "Name" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown hidden basic properties "Name" "@TC39 Verify Hide property are shown in dropdown, when user create a chart with that property"

  @TC41
  Scenario: Verify user select the custom properties in widget dropdown, charts are render based on selection

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "boolean"
    Then Chart should render based on following "True"

  @TC45
  Scenario: Verify Query based charts does not contain 'widget dropdown' when 'MDG based toggle' button are disable

    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown

  @TC46
  Scenario: Verify widget dropdown not shown, when user create Query based chart with enable 'MDG based toggle' button are enable

    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown

  @TC47 @mdgUpdate
  Scenario: Verify 'Widget dropdown' can't shown when user inactive the MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click Edit on action column of "ProlaborateMDG" MDG
    And  User disable the "Add MDG Active" toggle
    And  User click "Update" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown

  @TC48 @mdgUpdate
  Scenario: Verify 'Widget dropdown' can't shown, when user Delete the MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click More on action column of "BPMN 2.0" MDG
    And  User click "Delete" button
    And  User click "Delete" in model window
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should not contain filter dropdown

  @TC50 @mdgUpdate
  Scenario: Verify user create a new profile and set as default, now widget dropdown are properly works

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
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
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget dropdown should not contain tagged values

  @TC53 @TC54
  Scenario: Validation 'Archimate 3' MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Charts4    |
      | Source Name                          | ApplicationComponent1                      |
      | Specify Type                         |                                            |
      | Specify Stereotype                   | Archimate3::ArchiMate_ApplicationComponent |
      | Fully Qualified Name                 | true                                       |
      | Filter by Property Type              |                                            |
      | Property Search                      |                                            |
      | Condition                            |                                            |
      | Filter Value(s)                      |                                            |
      | Y-Axis Property Type                 | Basic Properties                           |
      | Y-Axis Property Name                 | Name                                       |
      | Group values in Y-axis Property Type |                                            |
      | Group values in Y-axis Property Name |                                            |
      | Group values By                      |                                            |
      | X-Axis By                            |                                            |
      | X-Axis Property Type                 |                                            |
      | X-Axis Property Name                 |                                            |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "2"

  @TC55 @TC56
  Scenario: Validation 'BPMN 1.0' MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Charts4 |
      | Source Name                          | Activity1                               |
      | Specify Type                         |                                         |
      | Specify Stereotype                   | BPMN::Activity                          |
      | Fully Qualified Name                 | true                                    |
      | Filter by Property Type              |                                         |
      | Property Search                      |                                         |
      | Condition                            |                                         |
      | Filter Value(s)                      |                                         |
      | Y-Axis Property Type                 | Basic Properties                        |
      | Y-Axis Property Name                 | Name                                    |
      | Group values in Y-axis Property Type |                                         |
      | Group values in Y-axis Property Name |                                         |
      | Group values By                      |                                         |
      | X-Axis By                            |                                         |
      | X-Axis Property Type                 |                                         |
      | X-Axis Property Name                 |                                         |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "ActivityType"
    Then Chart should render based on following "Task"

  @TC57 @TC58
  Scenario: Validation 'Prolaborate' MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | New element                                        |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | ProlRequirement                                    |
      | Fully Qualified Name                 |                                                    |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "Fix Version"
    Then Chart should render based on following "V3.1"

  @TC59 @TC60
  Scenario: Validation 'Custom' MDG

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > LifeCycleRoadMap |
      | Source Name                          | testingElement3                                  |
      | Specify Type                         |                                                  |
      | Specify Stereotype                   | APM_ApplicationService                           |
      | Fully Qualified Name                 |                                                  |
      | Filter by Property Type              |                                                  |
      | Property Search                      |                                                  |
      | Condition                            |                                                  |
      | Filter Value(s)                      |                                                  |
      | Y-Axis Property Type                 | Basic Properties                                 |
      | Y-Axis Property Name                 | Name                                             |
      | Group values in Y-axis Property Type |                                                  |
      | Group values in Y-axis Property Name |                                                  |
      | Group values By                      |                                                  |
      | X-Axis By                            |                                                  |
      | X-Axis Property Type                 |                                                  |
      | X-Axis Property Name                 |                                                  |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "3"

  @TC61
  Scenario: Verify widget dropdown can able to access by 'anonymous' user for widget shares

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > LifeCycleRoadMap |
      | Source Name                          | testingElement3                                  |
      | Specify Type                         |                                                  |
      | Specify Stereotype                   | APM_ApplicationService                           |
      | Fully Qualified Name                 |                                                  |
      | Filter by Property Type              |                                                  |
      | Property Search                      |                                                  |
      | Condition                            |                                                  |
      | Filter Value(s)                      |                                                  |
      | Y-Axis Property Type                 | Basic Properties                                 |
      | Y-Axis Property Name                 | Name                                             |
      | Group values in Y-axis Property Type |                                                  |
      | Group values in Y-axis Property Name |                                                  |
      | Group values By                      |                                                  |
      | X-Axis By                            |                                                  |
      | X-Axis Property Type                 |                                                  |
      | X-Axis Property Name                 |                                                  |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "3"

  @TC62
  Scenario: Verify widget dropdown can shown, when user access private share. for widget share

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > LifeCycleRoadMap |
      | Source Name                          | testingElement3                                  |
      | Specify Type                         |                                                  |
      | Specify Stereotype                   | APM_ApplicationService                           |
      | Fully Qualified Name                 |                                                  |
      | Filter by Property Type              |                                                  |
      | Property Search                      |                                                  |
      | Condition                            |                                                  |
      | Filter Value(s)                      |                                                  |
      | Y-Axis Property Type                 | Basic Properties                                 |
      | Y-Axis Property Name                 | Name                                             |
      | Group values in Y-axis Property Type |                                                  |
      | Group values in Y-axis Property Name |                                                  |
      | Group values By                      |                                                  |
      | X-Axis By                            |                                                  |
      | X-Axis Property Type                 |                                                  |
      | X-Axis Property Name                 |                                                  |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "3"

  @TC63
  Scenario: Verify widget dropdown can able to access by 'anonymous' user for Dashboard shares

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > LifeCycleRoadMap |
      | Source Name                          | testingElement3                                  |
      | Specify Type                         |                                                  |
      | Specify Stereotype                   | APM_ApplicationService                           |
      | Fully Qualified Name                 |                                                  |
      | Filter by Property Type              |                                                  |
      | Property Search                      |                                                  |
      | Condition                            |                                                  |
      | Filter Value(s)                      |                                                  |
      | Y-Axis Property Type                 | Basic Properties                                 |
      | Y-Axis Property Name                 | Name                                             |
      | Group values in Y-axis Property Type |                                                  |
      | Group values in Y-axis Property Name |                                                  |
      | Group values By                      |                                                  |
      | X-Axis By                            |                                                  |
      | X-Axis Property Type                 |                                                  |
      | X-Axis Property Name                 |                                                  |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Share dropdown
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "3"

  @TC64
  Scenario: Verify widget dropdown can shown, when user access private share. for Dashboard share

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > LifeCycleRoadMap |
      | Source Name                          | testingElement3                                  |
      | Specify Type                         |                                                  |
      | Specify Stereotype                   | APM_ApplicationService                           |
      | Fully Qualified Name                 |                                                  |
      | Filter by Property Type              |                                                  |
      | Property Search                      |                                                  |
      | Condition                            |                                                  |
      | Filter Value(s)                      |                                                  |
      | Y-Axis Property Type                 | Basic Properties                                 |
      | Y-Axis Property Name                 | Name                                             |
      | Group values in Y-axis Property Type |                                                  |
      | Group values in Y-axis Property Name |                                                  |
      | Group values By                      |                                                  |
      | X-Axis By                            |                                                  |
      | X-Axis Property Type                 |                                                  |
      | X-Axis Property Name                 |                                                  |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Widget should contain filter dropdown
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart should render based on following "3"

  @TC67
  Scenario: Verify when user click default MDg tagged value in widget dropdown, the charts & legends color are shown properly

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click More on action column of "BPMN 2.0" MDG
    And  User click "Color Configuration" link
    And  Note the tagged value color "activityType=Task"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "activityType"
    Then Chart and legend color should be shown based on property chosen

  @TC68
  Scenario: verify charts color & legends color are shown in charts, when user select the widget dropdown properties

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Modeling Languages" option under Repository Configuration
    And  User click "Custom Properties" link
    And  Note the property value color "demo=1"
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    Then Chart and legend color should be shown based on property chosen

  @TC72
  Scenario: Check if user click on any values in Bar chart, its should open report as datatable

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "demo"
    And  User redirects to detailed reports page by click element "1" in "Bar" chart
    Then Detailed reports table should be shown based on chosen property in widget dropdown "demo=1" "@TC72 Check report datatable should shown based on property chosen in widget dropdown when click pie chart"

  @TC73
  Scenario: Check if user switch from 'view as column' then its change based on it

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User open Widget Filter dropdown
    And  User select from dropdown "adHoc"
    And  User open Chart Settings dropdown
    And  User select from dropdown "View As Column"
    Then Chart should render based on following "false"

  @TC74 @mdgUpdate
  Scenario: Verify user can removed the properties in form designer, the widget dropdown not shown that properties

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "Actork" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User remove "adHoc" from Form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC74 Verify user can removed the properties in form designer, the widget dropdown not shown that properties."

  @TC76
  Scenario: Verify common dropdown not shown ,when user create one chart with single stereotype & another Bar chart with query based

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | ProlTask                      |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User click "Skip to Query" button
    And  Enter the query level "1"
		"""
select name, author as Owner, object_type, stereotype as series , ea_guid as classguid from t_object where object_type = 'Component' and package_ID in (select Package_ID from t_package where Name = 'Charts1')
		"""
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button

    Then Dashboard should not contain common dropdown

  @TC77 @mdgUpdate
  Scenario: Check that the hidden property is displayed, when chart is created with another property

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Basic Properties                                   |
      | Y-Axis Property Name                 | Name                                               |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    And  User redirects to detailed reports page by click element "Actork" in "Bar" chart
    And  User click "Actork" in data table
    And  User click "Open Form Designer" button
    And  User hides specific property "adHoc" in form designer
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User select from dropdown "testDashboard"
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate widget dropdown should shown not hidden properties "adHoc" "@TC77 Check that the hidden property is displayed, when chart is created with another property"

  @TC78
  Scenario: Verify created charts basic properties only shown in common dropdown

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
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

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget2"
    And  User click on "Charts" widget plus icon
    And  User close the choose report window
    And  User choose "Bar" chart type
    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | Y-Axis Property Type                 | Basic Properties              |
      | Y-Axis Property Name                 | Version                       |
      | Group values in Y-axis Property Type |                               |
      | Group values in Y-axis Property Name |                               |
      | Group values By                      |                               |
      | X-Axis By                            |                               |
      | X-Axis Property Type                 |                               |
      | X-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User open Dashboard Filter dropdown
    Then Dashboard common dropdown should display following basic properties:
      | Basic Properties |
      | Name             |
      | Author           |

  @TC79
  Scenario: Verify when user create a chart with Other attributes, widget dropdown View not shown that properties

    And  User config single level "Bar" chart
      | RootPackage                          | Enterprise Architecture Model > Local test package |
      | Source Name                          | Actork                                             |
      | Specify Type                         |                                                    |
      | Specify Stereotype                   | BPMN2.0::Activity                                  |
      | Fully Qualified Name                 | true                                               |
      | Filter by Property Type              |                                                    |
      | Property Search                      |                                                    |
      | Condition                            |                                                    |
      | Filter Value(s)                      |                                                    |
      | Y-Axis Property Type                 | Tagged Values                                      |
      | Y-Axis Property Name                 | integer                                            |
      | Group values in Y-axis Property Type |                                                    |
      | Group values in Y-axis Property Name |                                                    |
      | Group values By                      |                                                    |
      | X-Axis By                            |                                                    |
      | X-Axis Property Type                 |                                                    |
      | X-Axis Property Name                 |                                                    |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Widget dropdown should not contain created other attribute "integer" "@TC80 Verify when user create a chart with Other attributes, widget dropdown View not shown that properties"

