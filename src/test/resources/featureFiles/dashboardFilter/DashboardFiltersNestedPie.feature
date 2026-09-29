@DashboardFilter
Feature: Dashboard Filter Scenarios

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
    And  User choose "Nested Pie" chart type

  @TC169 @TC170 @TC171 @TC172
  Scenario: Validating Dashboard filter in NestedPie Chart

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |
    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then "Filters" button should be visible
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    Then Chart should render based on following "DF Element2"
    And  User click the applied filter chip edit icon
    And  Select a Property Name in add filter model window "isClosed"
    And  Select a Condition "Includes"
    And  Select the Filter Value in add filter model window "true"
    And  User click "Apply" button
    Then Chart should render based on following "DF Element1"

  @TC173 @TC174
  Scenario: Validating Dashboard filter in NestedPie Chart - Maximize and view page

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Not Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    Then Chart should render based on following "DF Element1"
    And  User click "Maximize" on the "Widget1" widget toolbar
    Then Chart should render based on following "DF Element1"
    And  User click "View" on the "Widget1" widget toolbar
    Then Chart should render based on following "DF Element1"

  @TC175 @TC176
  Scenario: Validating Dashboard filter in NestedPie Chart - widget and page refresh

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    And  User performs browser action Refresh
    Then Chart should render based on following "DF Element2"
    And  User click "Refresh" on the "Widget1" widget toolbar
    Then Chart should render based on following "DF Element2"

  @TC177
  Scenario: Validating Dashboard filter in NestedPie Chart - Share widget

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    And  User open Share dropdown
    And  User open share link type dropdown
    And  User select from dropdown "Private"
    And  User click "Copy" icon
    And  Sign out the user
    And  Get copy url link
    And  Login as "registereduser@mail.com"
    Then Chart should render based on following "DF Element2"

  @TC178
  Scenario: If the admin user has applied the filter values, check to see if those values are changed in the admin user dashboard when the registered user applies the filter values

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button
    And  User open top menu "Dashboards"
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    And  User navigate to incognito browser and get "https://localhost/Account/Login"
    And  Switch to incognito window
    And  Login as "registereduser@mail.com"
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element1"
    And  User click "Apply" button
    And  Switch to normal window
    And  User click "Refresh" on the "Widget1" widget toolbar
    Then Chart should render based on following "DF Element2"

  @TC199
  Scenario: Check if the add filter dropdown is not available on dashboard overview page when create nested level chart with multiple stereotype

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                        |
      | Source Name                       | Dashboard Filters                                                    |
      | Filter by Type                    |                                                                      |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::BusinessProcess |
      | Fully Qualified Name              | true                                                                 |
      | Filter by Property Type           |                                                                      |
      | Property Search                   |                                                                      |
      | Condition                         |                                                                      |
      | Filter Value(s)                   |                                                                      |
      | Group Level by                    |                                                                      |
      | Group Level Search                |                                                                      |
      | Color-code pie based on           |                                                                      |
      | Color-code pie based on Type Name |                                                                      |
      | Display Label Section             | Basic Properties                                                     |
      | Display Label Field               | Name                                                                 |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both                      |
      | Choose connector Type             | Dependency,Aggregation    |
      | Choose connector Stereotype       |                           |
      | Fully Qualified Name              |                           |
      | Filter by Type                    |                           |
      | Filter by Stereotype              | Module,CollaborationModel |
      | Filter by Property Type           |                           |
      | Property Search                   |                           |
      | Condition                         |                           |
      | Filter Value(s)                   |                           |
      | Color-code pie based on           |                           |
      | Color-code pie based on Type Name |                           |
      | Display Label Section             | Basic Properties          |
      | Display Label Field               | Name                      |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    Then Applied filter chips should be empty

  @TC201
  Scenario: After applying filter values in the nested level widget detailed view page , check that the data's are displayed based on the filtered values that you have applied in the detailed view page

    And  User configures Level 1 filter with:
      | RootPackage                       | Enterprise Architecture Model                                           |
      | Source Name                       | Dashboard Filters                                                       |
      | Filter by Type                    |                                                                         |
      | Filter by Stereotype              | ArchiMate3::ArchiMate_ApplicationComponent, BPMN2.0::CollaborationModel |
      | Fully Qualified Name              | true                                                                    |
      | Filter by Property Type           |                                                                         |
      | Property Search                   |                                                                         |
      | Condition                         |                                                                         |
      | Filter Value(s)                   |                                                                         |
      | Group Level by                    |                                                                         |
      | Group Level Search                |                                                                         |
      | Color-code pie based on           |                                                                         |
      | Color-code pie based on Type Name |                                                                         |
      | Display Label Section             | Basic Properties                                                        |
      | Display Label Field               | Name                                                                    |

    And  User configures Level 2 filter with:
      | Choose connector direction        | Both             |
      | Choose connector Type             | InformationFlow  |
      | Choose connector Stereotype       |                  |
      | Fully Qualified Name              |                  |
      | Filter by Type                    |                  |
      | Filter by Stereotype              | BusinessProcess  |
      | Filter by Property Type           |                  |
      | Property Search                   |                  |
      | Condition                         |                  |
      | Filter Value(s)                   |                  |
      | Color-code pie based on           |                  |
      | Color-code pie based on Type Name |                  |
      | Display Label Section             | Basic Properties |
      | Display Label Field               | Name             |
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User redirects to detailed reports page by click element "DF Element5" in nested pie chart
    And  User click "Filters" button
    And  User open Stereotype* dropdown
    And  User select from dropdown "BusinessProcess"
    And  User click "Add Filter (1/15)" button
    And  Select a Property Name in add filter model window "Name"
    And  Select a Condition "Equals"
    And  Enter the Filter Value in add filter model window "DF Element2"
    And  User click "Apply" button
    Then Chart should render based on following "DF Element2"
