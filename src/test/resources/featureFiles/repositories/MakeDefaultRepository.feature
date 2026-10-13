#Author: Saravanan
@Repository
Feature: Make Default Repository Scenarios

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the Make Default option visible to Admin users

    When User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
       | Make Default |
       | Menu         |
       | Copy         |
       | Delete       |
       | Copy Repo ID |

  @TC02
  Scenario: TC02 Check if the Make default option visible to non admin users

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Make Default |
      | Menu         |
      | Copy         |
      | Delete       |
      | Copy Repo ID |

  @TC03 @TC11
  Scenario: TC03 Check if the proper message shown when user set the Repository as default TC11 Check if the user can remove the default status of the repository

    When User click More on action column of "Test Repository" Repository
    And  User click "Make Default" link
    Then PB Alert message "Test Repositoryrepository has been made the default successfully! This repository will open automatically on login" should be displayed
    And  User click More on action column of "Test RepositoryDefault" Repository
    And  User click "Remove Default" link
    Then User should hidden the default label for the "Test Repository" Repository


  @TC04 @TC12 @TC07
  Scenario: Validating Default label of Repository name

    When User click More on action column of "Test Repository2" Repository
    And  User click "Make Default" link
    Then User should visible the default label for the "Test Repository2" Repository

    When User click More on action column of "Test Repository" Repository
    And  User click "Make Default" link
    Then User should visible the default label for the "Test Repository" Repository
    Then User should hidden the default label for the "Test Repository2" Repository

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    Then User should hidden the default label for the "Test Repository" Repository


  @TC05
  Scenario: TC05 Check if the option changes to Remove Default for the default repository

    When User click More on action column of "Test Repository" Repository
    And  User click "Make Default" link
    And  User click More on action column of "Test RepositoryDefault" Repository
    Then dropdown should display following values:
      | Remove Default |
      | Menu           |
      | Copy           |
      | Delete         |
      | Copy Repo ID   |


  @TC06
  Scenario: TC06 Check if the user login to the application they should be navigated to the default repository

    When User click More on action column of "Test Repository" Repository
    And  User click "Make Default" link
    And  Sign out the user
    And  Login as "Admin"
    Then User Should be navigate to the default repository "Test Repository"

  @TC10
  Scenario: TC10 Check if any of the repositories are not made default user should be navigated to repositories page when login

    Then User should hidden the default label for the "Test Repository" Repository
    Then User should hidden the default label for the "Test Repository2" Repository
    And  Sign out the user
    And  Login as "Admin"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC13
  Scenario: TC13 Check if user can't make inactive repository as default

    When User click Edit on action column of "Test Repository" Repository
    And  User disable the "Status" toggle
    And  User click "Save" button
    And  User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Delete  |
      | Copy Repo ID|