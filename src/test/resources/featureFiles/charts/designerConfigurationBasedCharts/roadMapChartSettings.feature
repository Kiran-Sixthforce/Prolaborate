#Author: kirankumar
@Charts
Feature: RoadMap chart Settings TestCases

  Background:
    Given Login as "Admin"

  @tag1
  Scenario: TC01 Check if the information on hover is by default ON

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    Then Information on Hover toggle should be show state "TC01 Check if the information on hover is by default ON"

  @tag2
  Scenario: TC02 Check if the user is not shown info on hovering the chart items while the option kept hide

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Chart Info On Hover" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate Information about road should not be displayed when hovering the road "TC02 Check if the user is not shown info on hovering the chart items while the option kept hide"

  @tag3
  Scenario: TC03 Check if the user is shown info on hovering the chart items when the option is kept shown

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate Information about road should be displayed when hovering the road "TC02 Check if the user is not shown info on hovering the chart items while the option kept hide"

  @tag4
  Scenario: TC05 Check if the user is shown displayname in info tooltip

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate display name of road should be displayed when hovering the road "TC05 Check if the user is shown displayname in info tooltip"

  @tag5
  Scenario: TC06 Check if the user is shown property value in info tooltip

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Color-code Roadmap items based on
    And  User open "Color-code Roadmap items based on" dropdown 1 in designer configuration level 0
    And User select from dropdown "Tagged Values"
    And  User open "Color-code Roadmap items based on" dropdown 2 in designer configuration level 0
    And User select from dropdown "demo"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate property value of road should be displayed when hovering the road "TC06 Check if the user is shown property value in info tooltip"

  @tag6
  Scenario: TC07 Check if the user is shown property value color in info tooltip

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Color-code Roadmap items based on
    And  User open "Color-code Roadmap items based on" dropdown 1 in designer configuration level 0
    And User select from dropdown "Tagged Values"
    And  User open "Color-code Roadmap items based on" dropdown 2 in designer configuration level 0
    And User select from dropdown "demo"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate property value color of road should be displayed when hovering the road "TC07 Check if the user is shown property value color in info tooltip"

  @tag7
  Scenario: TC08 Check if the user is shown correct start and end date in the info tooltip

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Color-code Roadmap items based on
    And  User open "Color-code Roadmap items based on" dropdown 1 in designer configuration level 0
    And User select from dropdown "Tagged Values"
    And  User open "Color-code Roadmap items based on" dropdown 2 in designer configuration level 0
    And User select from dropdown "demo"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Start date "12-Aug-22" and End date "25-Aug-22" should be displayed when hovering the road

  @tag8
  Scenario: TC09 Check if the items are colored based on color range chose from the option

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    And  User open "Type" dropdown 1 in designer configuration level 0
    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Use default color from Color Palette Configuration" toggle
    And User select color range "Theme-2"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate color of road should be displayed based on selected color range "TC09 Check if the items are colored based on color range chose from the option"

  @tag9
  Scenario: TC10 Check if the color applied to the series value is reflecting in the chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
#    And  User open "Type" dropdown 1 in designer configuration level 0
#    And User select from dropdown "Component"
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User open "Color-code Roadmap items based on" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    And  User open "Color-code Roadmap items based on" dropdown 2 in designer configuration level 0
    And User select from dropdown "Stereotype"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Use default color from Color Palette Configuration" toggle
    And User select color range "Theme-2"
    And User set color for specific data "Module"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate color of road should be displayed based on selected color range with specific color by data (specific color "Module") "TC10 Check if the color applied to the series value is reflecting in the chart"

  @tag10
  Scenario: TC11 Check if the color on item is applied based on the series value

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts3"
    And User expand the "COTS application"
    And User expand the "COTS Applications"
    And User select "Element_1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User open "Color-code Roadmap items based on" dropdown 1 in designer configuration level 0
    And User select from dropdown "Tagged Values"
    And  User open "Color-code Roadmap items based on" dropdown 2 in designer configuration level 0
    And User select from dropdown "Strategic Importance"
    And  User click "Next" button
    And  User click "Next" button
    And  User disable the "Use default color from Color Palette Configuration" toggle
    And User select color range "Theme-2"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Validate color of road should be displayed based on series Value "TC11 Check if the color on item is applied based on the series value"

  @tag11
  Scenario: TC14 Check if the text style on chart is based on the Font Family we chose in settings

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    And  User open Font Family dropdown
    And  User select from dropdown "Sans serif"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Font style of texts in chart should be in selected font family "Sans serif" "TC14 Check if the text style on chart is based on the Font Family we chose in settings"

  @tag12
  Scenario: TC15 Check if the text size applied in the settings is reflecting on chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    And  User enter "15" into "Font Size"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Font size of texts in chart should be in entered font size "15px"  "TC15 Check if the text size applied in the settings is reflecting on chart"

  @tag13
  Scenario: TC16 Check if the text color applied is visible on chart data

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    And User select the text color "#fff500"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Text color of texts in chart should be in selected color "#fff500"  "TC16 Check if the text color applied is visible on chart data"

  @tag14
  Scenario: TC17 Check if the height is increased, the roadmap items height get increased in chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    And  User enter "25" into "Height"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Height of roads in chart should be in entered height "25"  "TC17 Check if the height is increased, the roadmap items height get increased in chart"

  @tag15
  Scenario: TC21 Check if the Click Through Capability is by default ON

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    Then Click through capability toggle button should be in ON state "TC21 Check if the Click Through Capability is by default ON"

  @tag16
  Scenario: TC22 Check  if we can navigate to the respective property window page when click on RoadMap items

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Road map bar should be clickable and shown property window after click "TC22 Check  if we can navigate to the respective property window page when click on RoadMap items"

  @tag17
  Scenario: TC23 Check if the RoadMap items are not clickable when the Click through Capability is set Off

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Road Map Settings" in chart settings
    And  User disable the "Chart Click Through Capability" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Road map bar should not be clickable and not shown property window after click "TC23 Check if the RoadMap items are not clickable when the Click through Capability is set Off"

  @tag18
  Scenario: TC24 Check if the Group item on roadmap is not clicable even the Click Through Capability is set ON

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Group Roadmap Items By
    And  User open "Group Roadmap Items By" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    And  User open "Group Roadmap Items By" dropdown 2 in designer configuration level 0
    And User select from dropdown "Stereotype"
    And  User click "Next" button
    And  User click "Next" button
    #Legend Filter Off
    And  User disable the "Chart Legend" toggle
    And User click on "Road Map Settings" in chart settings
    #Expand Parent Off
    And  User disable the "Expand Parent" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Road map bar of group item should not be clickable "TC24 Check if the Group item on roadmap is not clickable even the Click Through Capability is set ON"

  @tag19
  Scenario: TC25 Check if the Expand Parent is kept NO, the chart will render with groups opened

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Group Roadmap Items By
    And  User open "Group Roadmap Items By" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    And  User open "Group Roadmap Items By" dropdown 2 in designer configuration level 0
    And User select from dropdown "Stereotype"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Road map bar of groups should be expanded state  "TC25 Check if the Expand Parent is kept NO, the chart will render with groups opened"

  @tag20
  Scenario: TC26 Check if the Expand Parent is kept OFF, the chart will render with groups collapsed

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    # Group Roadmap Items By
    And  User open "Group Roadmap Items By" dropdown 1 in designer configuration level 0
    And User select from dropdown "Basic Properties"
    And  User open "Group Roadmap Items By" dropdown 2 in designer configuration level 0
    And User select from dropdown "Stereotype"
    And  User click "Next" button
    And  User click "Next" button
    #Legend Filter Off
    And  User disable the "Chart Legend" toggle
    And User click on "Road Map Settings" in chart settings
    #Expand Parent Off
    And  User disable the "Expand Parent" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Road map bar of groups should be collapsed state "TC26 Check if the Expand Parent is kept OFF, the chart will render with groups collapsed"

  @tag21
  Scenario: TC27 Check if the Timeline option is enabled by default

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    Then Timeline toggle should be in show state "TC27 Check if the Timeline option is enabled by default"

  @tag22
  Scenario: TC28 Check if the Timeline is not visible in chart when it is kept hidden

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    And  User disable the "Chart Timeline" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Time of chart should not be shown in road map chart "TC28 Check if the Timeline is not visible in chart when it is kept hidden"

  @tag23
  Scenario: TC29 Check if the time line appears when we specify the start date alone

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click on "Timeline" in chart settings
    And  User select start date "8/Aug/2022"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Specify start date of chart should be shown in road map chart "08-Aug-22" "TC29 Check if the time line appears when we specify the start date alone"

  @tag24
  Scenario: TC30 Check if the time line appears when we specify the End Date alone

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    And User select end date "20/Aug/2022"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Specify end date of chart should be shown in road map chart "20-Aug-22" "TC30 Check if the time line appears when we specify the End Date alone"

  @tag25
  Scenario: TC31 Check if the time line is showing the years  when the start and end date is specified between few years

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "PPM" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline of chart should be shown in road map chart as year wise "TC31 Check if the time line is showing the years  when the start and end date is specified between few years"

  @tag26
  Scenario: TC32 Check if the time shows in the weeks format when the start and End date is between a month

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "TMS" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline of chart should be shown in road map chart as week wise "TC32 Check if the time shows in the weeks format when the start and End date is between a month"

  @tag27
  Scenario: TC33 Check if the time line shows in the days format when the start and end date is between 3 weeks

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts1"
    And User select "Module1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline of chart should be shown in road map chart as date wise "TC33 Check if the time line shows in the days format when the start and end date is between 3 weeks"

  @tag28
  Scenario: TC34 Check if the time line shows in the months format when start and end date is between a year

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline of chart should be shown in road map chart as month wise "TC34 Check if the time line shows in the months format when start and end date is between a year"

  @tag29
  Scenario: TC35 Check if the Display date format applied in settings is reflecting in time line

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts1"
    And User select "Module1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    And  User open Display Date Format dropdown
    And  User select from dropdown "dd/MM/yy"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Timeline date format of chart should be shown in as per the chosen "dd/MM/yy" "TC35 Check if the Display date format applied in settings is reflecting in time line"

  @tag30
  Scenario: TC36 Check if the time line position is by default top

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    Then Timeline position of chart should be top by default in settings "TC36 Check if the time line position is by default top"

  @tag31
  Scenario: TC38 Check if the separators option is by default kept on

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    Then Separators toggle should be in Yes state "TC38 Check if the separators option is by default kept on"

  @tag32
  Scenario: TC39 Check if the separators are not shown in the chart when it kept OFF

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    #Separator toggle OFF
    And  User disable the "Chart Separators" toggle
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separators should not be shown in road map chart "TC39 Check if the separators are not shown in the chart when it kept OFF"

  @tag33
  Scenario: TC40 Check if the pseparator is visible in chart when the widget of the separator is reduced below 1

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    #Separator
    And  User enter "0.5" into "Width"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separators should be shown in road map chart when reduced width "0.5" "TC40 Check if the pseparator is visible in chart when the widget of the separator is reduced below 1"

  @tag34
  Scenario: TC41 Check if the separators width got increased when the width is set above 1px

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    #Separator
    And  User enter "2" into "Width"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separators should be shown in road map chart when increase width "2" "TC41 Check if the separators width got increased when the width is set above 1"

  @tag35
  Scenario: TC42 Check if the color applied to the separator is visible in chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Timeline" in chart settings
    #Separator
    And User choose separator color
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Separator color should be shown as per the chosen in road map chart "TC42 Check if the color applied to the separator is visible in chart"

  @tag36
  Scenario: TC43 Check if the milestone is visible when it is added in between Start and End Date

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts1"
    And User select "Module1" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Started Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "End Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test" and date "15/Aug/2022"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in road map chart with milestone name "test" "TC43 Check if the milestone is visible when it is added in between Start and End Date"

  @tag37
  Scenario: TC44 Check if the milestone is not shown when the specified date is not betwen Start and End Date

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test" and date "14/Feb/2016"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should not be shown in road map chart "TC44 Check if the milestone is not shown when the specified date is not betwen Start and End Date"

  @tag38
  Scenario: TC45 Check if the gray color is by default applied to the milestone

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test" and date "5/Feb/2016"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in road map chart with color "#999999" "TC45 Check if the gray color is by default applied to the milestone"

  @tag39
  Scenario: TC46 Check if we can apply different color to the Milestone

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test" and date "5/Feb/2016"
    And User change the color of milestone "1" as "#fff500"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in road map chart with color "#fff500" "TC46 Check  if we can apply different color to the Milestone"

  @tag40
  Scenario: TC47 Check if we can add multiple milestone in the chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test1" and date "5/Feb/2016"
    And User add milestone "2" with name "test2" and date "10/Feb/2016"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Multiple Milestone should be shown in road map chart with milestone name "test1" "test2" "TC47 Check if we can add multiple milestone in the chart"

  @tag41
  Scenario: TC48 Check if we can remove any of the milestone from the chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
#    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
#    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test1" and date "5/Feb/2016"
    And User add milestone "2" with name "test2" and date "10/Feb/2016"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And User click on chart configure icon
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User delete milestone "2"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should be shown in road map chart with milestone name "test1" "TC48 Check if we can remove any of the milestone from the chart"

  @tag42
  Scenario: TC49 Check if we can clear all the milestone from the chart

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
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User select "Genesys" from source selection
    # Designer Configuration
    # Time Intervals
    And  User open "DATE FORMAT *" dropdown 1 in designer configuration level 0
    And User select from dropdown "dd-MM-yyyy"
    # Start Date
    And  User open "START DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Go Live Date"
    # End Date
    And  User open "END DATE *" dropdown 2 in designer configuration level 0
    And User select from dropdown "Sunset Date"
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User add milestone "1" with name "test1" and date "5/Feb/2016"
    And User add milestone "2" with name "test2" and date "10/Feb/2016"
    And  User click "Save" in model window
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click Edit on action column of "testDashboard" Dashboards
    And User click on chart configure icon
    And  User click "Next" button
    And  User click "Next" button
    And User click on "Milestones" in chart settings
    And User click "Clear all" button
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "View" on the "Widget1" widget toolbar
    Then Milestone should not be shown in road map chart "TC48 Check if we can remove any of the milestone from the chart"






