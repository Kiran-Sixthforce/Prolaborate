#Author: Saravanan
@ImageWidget
Feature: Image Widget Scenarios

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

  @TC01
  Scenario: TC01 Check if the user can able to upload the GIF type image

    And  User click on "Images" widget plus icon
    And  User uploads image "img.gif" in Image Widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the image "img.gif" configured successfully

  @TC02
  Scenario: TC02 Check if the user can able to upload the png type image

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the image "test.png" configured successfully

  @TC03
  Scenario: TC03 Check if the user can upload JPG type image

    And  User click on "Images" widget plus icon
    And  User uploads image "img.jpg" in Image Widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the image "img.jpg" configured successfully

  @TC04
  Scenario: TC04 Check if the user can upload JPEG type image

    And  User click on "Images" widget plus icon
    And  User uploads image "chart.jpeg" in Image Widget
    And  User click "Save" in model window
    And  User click "Save" button
    Then Validate the image "chart.jpeg" configured successfully

  @TC05 @TC06
  Scenario: Check if the user is not allowed to upload the unsupported image type and documents

    And  User click on "Images" widget plus icon
    And  User uploads image "test.tiff" in Image Widget
    And  User click "Save" in model window
    Then User can unable to upload the image
    And  User performs browser action Refresh

    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Images" widget plus icon
    And  User uploads image "chart.pdf" in Image Widget
    And  User click "Save" in model window
    Then User can unable to upload the image

  @TC07 @TC08
  Scenario: Check if the user is able to add the image widget with SSL enabled website and website without SSL

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User enter "https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    Then PB Alert message "Dashboard Created Successfully!" should be displayed

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard1" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User enter "http://localhost/Account/Login?" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    Then PB Alert message "Dashboard Created Successfully!" should be displayed


  @TC09
  Scenario: TC09 Check if the click on image loads the website in new tab if link is added

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User enter "https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Widget1" widget in the dashboard view page
    Then Validate user should navigate to appropriate page "Prolaborate Repositories"

  @TC10 @TC11
  Scenario: Check if the upload image file and added link is visible in the edit view

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User enter "https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Edit" link
    And  User click on configure of Widget "Widget1"
    Then Validate the uploaded image and added link in the edit view


  @TC12 @TC13
    Scenario: Check if the user is able to change the image and URL in update

    And  User click on "Images" widget plus icon
    And  User uploads image "test.png" in Image Widget
    And  User enter "http://localhost/Account/Login?" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Edit" link
    And  User click on configure of Widget "Widget1"
    And  User uploads image "chart.jpeg" in Image Widget
    And  User enter "https://sparxsystems.com/prolaborate/resources/v4/documentation/add-repositories" into "Link"
    And  User click "Save" in model window
    And  User click "Save" button
    And  User click "Edit" link
    Then Validate the image "chart.jpeg" configured successfully
    And  User performs browser action Back
    And  User click "Widget1" widget in the dashboard view page
    Then Validate user should navigate to appropriate page "Prolaborate Repositories"


  @TC14
  Scenario: TC14 Check if the user is able to insert the image using image URL alone from google

    And  User click on "Images" widget plus icon
    And  User enter "https://sparxsystems.com/prolaborate/wp-content/uploads/2025/11/Prolaborate-og-image.webp" into "Link"
    And  User click "Save" in model window
    Then User not able to insert the image using image URL alone

