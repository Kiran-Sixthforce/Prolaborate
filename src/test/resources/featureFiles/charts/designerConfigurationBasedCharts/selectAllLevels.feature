#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model)
  @Charts
Feature: Select all level feature TestCases

  Background:
    Given Login as "Admin"

  @tag1
  Scenario: TC01 Check if a selected package alone get added when user choose a package with children packages while Select All level option is disabled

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
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Hyperlinks" from source selection
    Then Validate the child package should not be selected "Hyperlinks" "TC01 Check if a selected package alone get added when user choose a package with children packages while Select All level option is disabled"

  @tag2
  Scenario: TC02 Check if a selected package and its children elements alone get added when user choose package with elements and packages while select all levels option is disabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "LifeCycleRoadMap" from source selection
    Then Validate the child elements should be selected "LifeCycleRoadMap" "TC01 Check if a selected package alone get added when user choose a package with children packages while Select All level option is disabled"

  @tag3
  Scenario: TC03 Check if the parent element alone get selected when user select package with second level children while select all levels option is disabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User select "ApplicationComponents" from source selection
    Then Validate the child elements should not be selected "Customer Management" "TC03 Check if the parent element alone get selected when user select package with second level children while select all levels option is disabled"

  @tag4
  Scenario: TC04 Check if the user can remove any of the selected Package's child element through Repository Browser while select all level disabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    Then Validate User should able to uncheck the elements individually "Module1" in "Charts1" "TC04 Check if the user can remove any of the selected Package's child element through Repository Browser while select all level disabled"

  @tag5
  Scenario: TC05 Check if the user can remove  package and its children elements through repository browser while select all level disabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    Then Validate User should able to remove package and children when uncheck package "Charts1" "TC05 Check if the user can remove  package and its children elements through repository browser while select all level disabled"

  @tag6
  Scenario: TC06 Check if the all levels of sub packages, elements get selected when a parent package is choosed while select all levels option enabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "LifeCycleRoadMap" from source selection
    Then Validate the child elements and packages should be selected "LifeCycleRoadMap" "TC01 Check if a selected package alone get added when user choose a package with children packages while Select All level option is disabled"

  @tag7
  Scenario: TC07 Check if the all levels of sub packages, elements get selected and gray out when a parent package is choosed while select all levels option enabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "LifeCycleRoadMap" from source selection
    Then Validate the child elements and packages should be grayout "LifeCycleRoadMap" "TC07 Check if the all levels of sub packages, elements get selected and gray out when a parent package is choosed while select all levels option enabled"

  @tag8
  Scenario: TC08 Check if the select all level option disabled  user can't uncheck the sub packages, elements which are selected recursively

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "LifeCycleRoadMap" from source selection
    And  User Unchecked select all levels
    Then Validate the user should not able to uncheck the child artifacts "LifeCycleRoadMap" "TC08 Check if the select all level option disabled  user can't uncheck the sub packages, elements which are selected recursively"

  @tag9
  Scenario: TC09 Check if the child element also get selected when choosing the parent element while select all level is enabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User select "ApplicationComponents" from source selection
    Then Validate the child element of the child element should be selected "Customer Management" "TC09 Check if the child element also get selected when choosing the parent element while select all level is enabled"

  @tag10
  Scenario: TC10 Check if a children element in 12 th level package is selected then all its hierarchical parent packages /elements get grayed out while select all level is enabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User expand the "Charts2"
    And User expand the "Application Domain"
    And User expand the "Application Repository"
    And User expand the "ApplicationComponents"
    And User expand the "Customer Management"
    And User select "Applications - By Vendor" from source selection
    Then Validate all the hierarchical parent artifacts should be disabled "Applications - By Vendor" "TC10 Check if a children element in 12 th level package is selected then all its hierarchical parent packages /elements get grayed out while select all level is enabled"

  @tag11
  Scenario: TC11 Check if the parent package is selected non recursively then it will gray out when select all levels option is enabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    Then Validate selected package should be disabled when select all level checkbox checked "Charts1" "TC11 Check if the parent  package is selected non recursively then it will gray out when select all levels option is enabled"

  @tag12
  Scenario: TC12 Check if the children elements/packages gray out in recursive selection still be the same when select All level option is disabled

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    And  User Unchecked select all levels
    Then Validate selected package childs should be disabled after unchecked recursive "Charts1" "TC12 Check if the children elements/packages gray out in recursive selection still be the same when select All level option is disabled"

  @tag13
  Scenario: TC13 Check if the user can remove recursively selected package and all its children through Repository browser

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    Then Validate user should able to remove selected package and children through browser "Charts1" "TC13 Check if the user can remove recursively selected package and all its children through Repository browser"

  @tag14
  Scenario: TC14 Check when select all level is disabled the Parent package alone get unchecked when we remove that package from selected items

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    And User remove artifact from selected source "Charts1"
    Then Validate package only should unchecked in browser child elements should be checked "Charts1" "TC14 Check when select all level is disabled the Parent package alone get unchecked when we remove that package from selected items"

  @tag15
  Scenario: TC15 Check if all level elements/packages get unchecked when the recursively selected package is removed from selected items list

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    And User remove artifact from selected source "Charts1"
    Then Validate package and child elements should be unchecked in browser "Charts1" "TC15 Check if all level elements/packages get unchecked when the recursively selected package is removed from selected items list"

  @tag16
  Scenario: TC16 Check if the user can individually remove element from selected Source items list

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    And User remove artifact from selected source "Module1"
    Then Validate user should able to remove element individually from selected source "Module1" package name "Charts1" "TC16 Check if the user can individually remove element from selected Source items list"

  @tag17
  Scenario: TC17 Check if the find in browser option locate the elements/packages in browser

    When User open repository
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And User click on "Charts" widget plus icon
    And User close the choose report window
    And User choose "Road Map" chart type
    And  User Unchecked select all levels
    And User expand the "Enterprise Architecture Model"
    And User select "Charts1" from source selection
    And User find artifact from selected source "Module1"
    Then Validate find button clicked artifact should be highlighted in browser "Module1" "TC17 Check if the find in browser option locate the elements/packages in browser"

