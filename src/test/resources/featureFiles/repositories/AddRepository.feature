#Author: Saravanan
@Repository
Feature: Add Repository Scenarios

  Background:
    Given Login as "Admin"


  @TC01 @TC02
  Scenario: Validating Add Repository button visibility for Admin and Registered Users

    Then "Add Repository" button should be visible

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    Then "Add Repository" button should not be visible

  @TC03
  Scenario: TC03 Check if the Learn More link navigates to the Add Repository Document

    When User click "Add Repository" button
    And  User click "Learn More" link
    Then Validate user should navigate to appropriate page "Prolaborate Repositories"

  @TC04
  Scenario: TC04 Check if the proper error message is shown when try to add repository without Name

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name |           |
      | Model Name      | ea_db     |
      | Protocol        | http      |
      | Server          | localhost |
      | Port            | 1804      |
      | Model Security  | Enabled   |
      | UserID          | admin     |
      | Password        | password  |
    And  User enter "demo-Repository" into "Alias Name *"
    And  User click "Save" button
    Then Proper Error Message "Repository Name should not be blank" Appears for "Repository Name"

  @TC05
  Scenario: TC05 Check if the proper error message is shown when try to add repository without Alias name

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User enter "" into "Alias Name *"
    And  User click "Save" button
    Then Proper Error Message "Alias Name should not be blank" Appears for "Alias Name"

  @TC06
  Scenario: TC06 Check if the proper error message is shown when the existing alias name is give to the repository

    When User click "Add Repository" button
    And  User enter "test-repository" into "Alias Name *"
    Then Proper Error Message "Alias Name already exists" Appears for "Alias Name"

  @TC07
  Scenario: TC07 Check if the user can't insert space in alias name

    When User click "Add Repository" button
    And  User enter "test repository" into "Repository Name *"
    Then Validate the entered data should be retained in the Add repository page:
      | Alias Name | test-repository |
    And  User enter "test repository" into "Alias Name *"
    Then Validate the entered data should be retained in the Add repository page:
      | Alias Name | testrepository |

  @TC08
  Scenario: TC08 Check if the user can add repository without description

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    And  Close Configure window
    Then Associated repositories should be listed in repository page "Demo Repository,Test Repository,Test Repository2"

  @TC09
  Scenario: TC09 Check if the user can add repository with large content in the descriptions

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User enter "Reading books every day is a simple habit that can change your life for the better. When you open a book, you give your brain a good workout and learn new things about the world. It also helps you relax after a long, hard day and lowers your stress levels. Furthermore, stories and information from books build your vocabulary and improve your focus. Taking just fifteen minutes each day to read can make you smarter, calmer, and much more creative." into "Description"
    And  User click "Save" button
    And  Close Configure window
    Then Associated repositories should be listed in repository page "Demo Repository,Test Repository,Test Repository2"

  @TC10 @TC24
  Scenario: TC10 Check if the user can add repository with Active status
  TC24Check if the user can add security enabled modal successfully

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User enable the "Status" toggle
    And  User click "Save" button
    And  Close Configure window
    Then Status should be displayed Active in table for repository "Demo Repository"

  @TC11
  Scenario: TC11 Check if the user can add repository with inactive status

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User disable the "Status" toggle
    And  User click "Save" button
    And  Close Configure window
    Then Status should be displayed Inactive in table for repository "Demo Repository"

  @TC12
  Scenario: TC12 Check if the proper error message is shown when user tries to add repository without EA modal name

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      |                 |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then Proper Error Message "Model Name should not be blank" Appears for "Model Name"

  @TC13
  Scenario: TC13 Check if the proper error message is shown when the model name is incorrect

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | test            |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then PB Alert message "Pro Cloud Server could not be reached! Please check the details in the Application Server" should be displayed

  @TC14
  Scenario: TC14 Check if the proper error message is shown when user tries to add repository with incorrect protocol

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | https           |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then PB Alert message "Invalid Pro Cloud Server details! Please check the details in the Application Server" should be displayed

  @TC15
  Scenario: TC15 Check if the proper error message is shown when user tries to add repository with incorrect server name

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | test            |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then PB Alert message "Invalid Pro Cloud Server details! Please check the details in the Application Server" should be displayed

  @TC20
  Scenario: TC20 Check if the proper error message is shown when the server name is not given

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          |                 |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then Proper Error Message "Server should not be blank" Appears for "Server"

  @TC21
  Scenario: TC21 Check if the proper error message is shown when the port is not given

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            |                 |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then Proper Error Message "Port should not be blank" Appears for "Port"

  @TC22
  Scenario: TC22 Check if the proper error message is shown when the port is incorrect

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 180             |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    Then PB Alert message "Invalid Pro Cloud Server details! Please check the details in the Application Server" should be displayed

  @TC25
  Scenario: TC25 Check if the proper error message is shown when user tries to add security enabled modal without Model

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  |                 |
      | UserID          |                 |
      | Password        |                 |
    And  User click "Save" button
    Then PB Alert message "Security has been enabled in the EA repository. Toggle 'Model Security' and provide valid credentials." should be displayed

  @TC26
  Scenario: TC26 Check if the proper error message is shown when EA login is left empty

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          |                 |
      | Password        | password        |
    And  User click "Save" button
    Then Proper Error Message "User Name should not be blank" Appears for "UserID"


  @TC27
  Scenario: TC27 Check if the proper error message is shown when EA user password is left empty

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        |                 |
    And  User click "Save" button
    Then PB Alert message "Pro Cloud Server could not be reached! Please check the details in the Application Server" should be displayed

  @TC30
  Scenario: TC30 Check if the proper error message is shown when try to add repository with incorrect EA user name

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | test            |
      | Password        | password        |
    And  User click "Save" button
    Then PB Alert message "Pro Cloud Server could not be reached! Please check the details in the Application Server" should be displayed

  @TC31
  Scenario: TC31 Check if the proper error message is shown when try to add repository with incorrect password

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | test            |
    And  User click "Save" button
    Then PB Alert message "Pro Cloud Server could not be reached! Please check the details in the Application Server" should be displayed


  @TC44
  Scenario: TC44 Check if the user is shown Unsaved Changes warning when tries to go away from the Add repository form window

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Cancel" button
    Then Discard window should be appeared

  @TC45
  Scenario: TC45 Check if the data entered in the for get retained when click on Go back button  in the Unsaved changes

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        |                 |
      | Server          |                 |
      | Port            |                 |
      | Model Security  |                 |
      | UserID          |                 |
      | Password        |                 |
    And  User click "Cancel" button
    And  User click "Go Back" in model window
    Then Validate the entered data should be retained in the Add repository page:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |


  @TC46
  Scenario: TC46 Check if the form get closed and redirects to appropriate page when click on discard in Unsaved Changes

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        |                 |
      | Server          |                 |
      | Port            |                 |
      | Model Security  |                 |
      | UserID          |                 |
      | Password        |                 |
    And  User click "Cancel" button
    And  User click "Discard" in model window
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC48
  Scenario: TC48 Check if the user can navigate to the Repositories page from Add Repository page

    When User click "Add Repository" button
    And  User click "Repositories" in breadcrumbs
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC49
  Scenario: TC49Check if the user can navigate to the Portal settings page from Add Repository page

    When User click "Add Repository" button
    And  User click "Portal Settings" in breadcrumbs
    Then User should be navigate to the "Portal Settings | Prolaborate" page

  @TC50
  Scenario: TC50 Check if the user is navigated to Repositories page when click on cancel in Add Repository page when no

    When User click "Add Repository" button
    And  User click "Cancel" button
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC51
  Scenario: TC51 Check if the user is navigated to sections page when click on manual configuration in Repository added

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    And  User click "Configure Manually" in model window
    Then User should be navigate to the "Sections | Prolaborate" page


  @TC52
  Scenario: TC52 Check if the Sections, Access Permissions and MDG are configured automatically when click on Automatically

    When User click "Add Repository" button
    And  Create Repository with:
      | Repository Name | Demo Repository |
      | Model Name      | ea_db           |
      | Protocol        | http            |
      | Server          | localhost       |
      | Port            | 1804            |
      | Model Security  | Enabled         |
      | UserID          | admin           |
      | Password        | password        |
    And  User click "Save" button
    And  User click "Configure Automatically" in model window
    Then Configuration should be configured successfully
    Then "Open Repository" button should be visible
