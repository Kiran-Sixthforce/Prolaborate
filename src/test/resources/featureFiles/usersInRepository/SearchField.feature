#Author: kirankumar
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"

  @SearchField
  Scenario: check search option in repository user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Search option should be shown "TC01 check if in users module  user search options is available"
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User click "Save" button
		Then Validating search results shown properly based on username "TC03 check if based on value enter in search options ,only shown in datatable"
		And  User click "Add User" button
    And  User enter the valid user credentials "@" "$"
		And  User click "Save" button
    Then List will be shown based on search with special character "@" "$" "TC02 check if user can enter all kind of  special character in search text successful"
    Then Proper message should shown for no match for search "No Users were found to match your search" "TC04 check if user enter details is not in datatable,then shows message in datatable as No Users were found to match your search"