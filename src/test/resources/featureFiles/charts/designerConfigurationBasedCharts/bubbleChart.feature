#Author: kirankumar
@Bubble
Feature: Bubble chart widget TestCases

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
    And   User choose "Bubble" chart type

  @TC01 @TC12
  Scenario: Check if we can create the chart using Type alone in the configuration
  && Check if the name on bubble is by default element name when no display name is specified

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component                     |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC02
  Scenario: Check if we can create chart using multiple object Type in the configuration

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component,Requirement         |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1,ProlTask1,ProlTask2"

  @TC03
  Scenario: Check if we can create chart using Stereotype alone in the configuration

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    | Module                        |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC04
  Scenario: Check if we can create chart using multiple stereotype in the configuration

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    | Module,ProlTask               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask2,ProlTask1,Module1"

  @TC05
  Scenario: Check if we can create the chart using both type and stereotype in the configuration

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component                     |
      | Specify Stereotype                    | Module                        |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "Module1"

  @TC06
  Scenario: Check if we can create chart by applying the Filter condition IN

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Requirement                   |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               | Basic Properties              |
      | Property Search                       | Name                          |
      | Condition                             |                               |
      | Filter Value(s)                       | ProlTask2                     |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask2"

  @TC07
  Scenario: Check if we can create chart by applying the Filter Condition NOT IN

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Requirement                   |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               | Basic Properties              |
      | Property Search                       | Name                          |
      | Condition                             | NOT IN                        |
      | Filter Value(s)                       | ProlTask2                     |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Chart should render based on following "ProlTask1"

  @TC08
  Scenario: Check if the chart renders properly with Basic Property in the X-Axis and Y-axis

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component,Requirement         |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display following values:
      | Label     | XAxis | YAxis |
      | Module1   | 1.5   | 3     |
      | ProlTask1 | 1     | 1     |
      | ProlTask2 | 2     | 1     |

  @TC09
  Scenario: Check if the chart renders properly with Tagged Value in the X axis and Y axis

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Tagged Values                 |
      | X-Axis Property Name                  | demo                          |
      | Y-Axis Property Type                  | Tagged Values                 |
      | Y-Axis Property Name                  | enum                          |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display following values:
      | Label     | XAxis | YAxis |
      | Module1   | 1     | 2     |
      | ProlTask1 | 2     | 3     |
      | ProlTask2 | 2     | 4     |

  @TC10
  Scenario: Check if the chart renders properly with the Basic Property in x-axis and Tagged value in y-axis

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Tagged Values                 |
      | Y-Axis Property Name                  | enum                          |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display following values:
      | Label     | XAxis | YAxis |
      | Module1   | 1.5   | 2     |
      | ProlTask1 | 1     | 3     |
      | ProlTask2 | 2     | 4     |

  @TC11
  Scenario: Check if the chart renders properly with theTagged Value in x-axis and Basic Property in Y-axis

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Tagged Values                 |
      | X-Axis Property Name                  | enum                          |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Version                       |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display following values:
      | Label     | XAxis | YAxis |
      | Module1   | 2     | 1.5   |
      | ProlTask1 | 3     | 1     |
      | ProlTask2 | 4     | 2     |

  @TC13
  Scenario: Check if the tagged value is shown on bubble when display label specified with Tagged value

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | Y-Axis Property Type                  | Tagged Values                 |
      | Y-Axis Property Name                  | enum                          |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Display Label Property Type           | Tagged Values                 |
      | Display Label Property Name           | demo                          |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display labels:
      | Label |
      | 1     |
      | 2     |
      | 2     |

  @TC14
  Scenario: Check if the Basic Property value is shown on bubble when display label is specified with Basic Property

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component                     |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           | Basic Properties              |
      | Display Label Property Name           | Version                       |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display labels:
      | Label |
      | 1.5   |

  @TC15
  Scenario: Check if the Proper error message is shown when we don't specify the X-axis and Y-axis in chart configuration


    And  User expand the "Enterprise Architecture Model"
    And  User select "Local test package" from source selection
#    Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Activity"
    And User click "Next" button
    Then X-Axis and Y-Axis field validation message should be shown when click next without specify

  @TC17
  Scenario: Check if the count is shown on hovering the bubble

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Tagged Values                 |
      | X-Axis Property Name                  | demo                          |
      | Y-Axis Property Type                  | Tagged Values                 |
      | Y-Axis Property Name                  | demo                          |
      | Display Label Property Type           | Tagged Values                 |
      | Display Label Property Name           | demo                          |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then bubble chart should display following count values:
      | Count |
      | 1     |
      | 2     |

  @TC20
  Scenario: Check if the proper message is showed for the maximum limit reached

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Enterprise Architecture Model |
      | Specify Type                          |                               |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Name                          |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Name                          |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    Then Proper message should be shown for the maximum limit reached "TC20 Check if the proper message is showed for the maximum limit reached"

  @TC21
  Scenario: Check if element report table is appeared when click bubble

    And  User config single level "Bubble" chart
      | RootPackage                           | Enterprise Architecture Model |
      | Source Name                           | Charts1                       |
      | Specify Type                          | Component                     |
      | Specify Stereotype                    |                               |
      | Fully Qualified Name                  |                               |
      | Filter by Property Type               |                               |
      | Property Search                       |                               |
      | Condition                             |                               |
      | Filter Value(s)                       |                               |
      | X-Axis Property Type                  | Basic Properties              |
      | X-Axis Property Name                  | Version                       |
      | Y-Axis Property Type                  | Basic Properties              |
      | Y-Axis Property Name                  | Complexity                    |
      | Display Label Property Type           |                               |
      | Display Label Property Name           |                               |
      | Size of Bubble based on By            |                               |
      | Size of Bubble based on Property Type |                               |
      | Size of Bubble based on Property Name |                               |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User redirects to detailed reports page by click element "Module1" in "Bubble" chart
    Then Detailed report should display data for "Module1"