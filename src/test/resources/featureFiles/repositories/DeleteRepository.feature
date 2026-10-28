#Author: Saravanan
@Repository
Feature: Delete Repository Scenarios

  Background:
    Given Login as "Admin"

  @TC01 @TC02
  Scenario: Check the visibility of Delete option to Admin and Non Admin users

    When User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Make Default |
      | Menu         |
      | Copy         |
      | Delete       |
      | Copy Repo ID |
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User click More on action column of "Test Repository" Repository
    Then dropdown should display following values:
      | Make Default |
      | Menu         |
      | Copy Repo ID |


  @TC03 @TC04 @TC05 @TC06
  Scenario: Verify the delete confirmation message appears on clicking Delete, closes on clicking Cancel, and displays the appropriate message after deletion, with the deleted repository removed from the repository list.

    When User click More on action column of "Test Repository" Repository
    And  User click "Delete" link
    Then Validate delete confirmation popup should be "Shown"
    And  User click "Cancel" button
    Then Validate delete confirmation popup should be "hidden"
    And  User performs browser action Refresh
    When User click More on action column of "Test Repository" Repository
    And  User click "Delete" link
    And  User click "Delete Anyway" button
    Then PB Alert message "Test Repository repository deleted successfully!" should be displayed
    Then Associated repositories should be listed in repository page "Test Repository2"