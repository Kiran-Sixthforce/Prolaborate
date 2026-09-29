#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model)
@Column
Feature: Column chart widget TestCases

  Background:
    Given Login as "Admin"
    When  User open repository
    And   User click on burger menu
    And   User click on the "Dashboards" option under Repository Configuration
    And   User click "Create Dashboard" button
    And   User click "Create New" button
    And   User click "Add Widget" icon
    And   User click "Add New" button
    And   Enter the widget title "Widget1"
    And   User click on "Charts" widget plus icon
    And   User close the choose report window
    And   User choose "Column" chart type

  @TC01
  Scenario: Check if we can create the chart using Type alone in the configuration

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component                     |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC02
  Scenario: Check if we can create chart using multiple object Type in the configuration

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component,Requirement         |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @TC03
  Scenario: Check if we can create chart using Stereotype alone in the configuration

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC04
  Scenario: Check if we can create chart using multiple stereotype in the configuration

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         |                               |
      | Specify Stereotype                   | Module,ProlTask               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @TC05
  Scenario: Check if we can create the chart using both type and stereotype in the configuration

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component,Requirement         |
      | Specify Stereotype                   | Module                        |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC06
  Scenario: Check if we can create chart by applying the Filter condition IN

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Requirement                   |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              | Basic Properties              |
      | Property Search                      | Name                          |
      | Condition                            |                               |
      | Filter Value(s)                      | ProlTask2                     |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask2"

  @TC07
  Scenario: Check if we can create chart by applying the Filter Condition NOT IN

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Requirement                   |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              | Basic Properties              |
      | Property Search                      | Name                          |
      | Condition                            | NOT IN                        |
      | Filter Value(s)                      | ProlTask2                     |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask1"

  @TC08
  Scenario: Check if the chart renders properly with Basic Property in the Y-Axis and Count in X-axis

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Stereotype                    |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following values:
      | XAxis       | YAxis |
      | Activity    | 2     |
      | BPELProcess | 1     |

  @TC09
  Scenario: Check if the chart renders properly with Tagged Value in the Y-Axis and Count in X-axis

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Tagged Values                 |
      | X-Axis Property Name                 | demo                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following values:
      | XAxis | YAxis |
      | 2     | 1     |
      | 3     | 2     |

  @TC10
  Scenario: Check if the chart renders properly with Basic Property in the Y-Axis and Sum in X-axis

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Stereotype                    |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            | Sum                           |
      | Y-Axis Property Type                 | Tagged Values                 |
      | Y-Axis Property Name                 | demo                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following values:
      | XAxis       | YAxis |
      | Activity    | 5     |
      | BPELProcess | 3     |

  @TC11
  Scenario: Check if the chart renders properly with theTagged Value in x-axis and Sum in Y-axis

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Tagged Values                 |
      | X-Axis Property Name                 | demo                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            | Sum                           |
      | Y-Axis Property Type                 | Tagged Values                 |
      | Y-Axis Property Name                 | demo                          |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following values:
      | XAxis | YAxis |
      | 2     | 2     |
      | 3     | 6     |

  @TC12
  Scenario: Check if the chart renders properly with the group applied on X-axis using Basic Property

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type | Basic Properties              |
      | Group values in X-axis Property Name | Stereotype                    |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following X axis values:
      | XAxis       |
      | Activity    |
      | BPELProcess |

  @TC13
  Scenario: Check if the chart renders properly with the group applied on x-axis using Tagged Value-Value

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type | Tagged Values                 |
      | Group values in X-axis Property Name | demo                          |
      | Group values By                      | Value                         |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following X axis values:
      | XAxis |
      | 2     |
      | 3     |

  @TC14
  Scenario: Check if the chart renders properly with the group applied on Y-axis Tagged value Property

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Local test package            |
      | Specify Type                         | Activity                      |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type | Tagged Values                 |
      | Group values in X-axis Property Name | demo                          |
      | Group values By                      | Property                      |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then column chart should display following X axis values:
      | XAxis |
      | demo  |

  @TC15
  Scenario: Check if the Proper error message is shown when we don't specify the Y-axis in chart configuration

    And  User expand the "Enterprise Architecture Model"
    And  User select "Local test package" from source selection
#    Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And  User select from dropdown "Activity"
    And  User click "Next" button
    Then Y-Axis field validation message should be shown when click next without specify "TC15 Check if the Proper error message is shown when we don't specify the Y-axis in chart configuration"

  @TC16
  Scenario: Check if report table is appeared when click element chart bar

    And  User config single level "Column" chart
      | RootPackage                          | Enterprise Architecture Model |
      | Source Name                          | Charts1                       |
      | Specify Type                         | Component                     |
      | Specify Stereotype                   |                               |
      | Fully Qualified Name                 |                               |
      | Filter by Property Type              |                               |
      | Property Search                      |                               |
      | Condition                            |                               |
      | Filter Value(s)                      |                               |
      | X-Axis Property Type                 | Basic Properties              |
      | X-Axis Property Name                 | Name                          |
      | Group values in X-axis Property Type |                               |
      | Group values in X-axis Property Name |                               |
      | Group values By                      |                               |
      | Y-Axis By                            |                               |
      | Y-Axis Property Type                 |                               |
      | Y-Axis Property Name                 |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User redirects to detailed reports page by click element "Module1" in "Column" chart
    Then Detailed report should display data for "Module1"