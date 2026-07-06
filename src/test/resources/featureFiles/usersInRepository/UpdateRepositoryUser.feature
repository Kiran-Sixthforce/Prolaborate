#Author: kirankumar
@Update_Repository_User
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"

  @TC01 @TC03
  Scenario: TC01 Check if we are able to edit and save the First name of the registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only first name to "testUpdate"
		And  User click "Save" button
		Then Validate user is listed with name "testUpdate user", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC02 @TC04
  Scenario: TC02 Check if we are able to edit and save the last name of the registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only last name to "userUpdate"
		And  User click "Save" button
		Then Validate user is listed with name "test userUpdate", email "testuser@mail.com", type "Registered User" and status "Active"

  @TC07
  Scenario: TC07 Check if the Updated First Name is visible in the users Profile

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only first name to "testUpdate"
		And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Updated name should be visible in users profile "testUpdate user"

  @TC08
  Scenario: TC08 Check if the updated last Name is visible in the users Profile

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only last name to "userUpdate"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		Then Updated name should be visible in users profile "test userUpdate"

  @TC09 @TC10 @TC11 @TC12
  Scenario: Update the email address of a registered user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click Edit on action column of "test user" User
		And  User updates only email to "testuserUpdate@mail.com"
		And  User click "Save" button
		Then Validate user is listed with name "test user", email "testuserUpdate@mail.com", type "Registered User" and status "Active"
		And  Sign out the user
		And  Login as "testuserUpdate@mail.com"
		Then Set Password window should be shown
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		Then Updated mailId should be visible in users profile "testuserUpdate@mail.com"

  @TC13 @TC14
  Scenario: Update Default Dashboard

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "test user" User
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC15
  Scenario: TC15 Check if we are not allowed to edit the Name and Email for AD users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Autotest user" User
    Then User should not able to edit the name and email

  @TC16
  Scenario: TC16 Check if we are not allowed to edit the Name and Email for the SAML users

    When User open repository
    And  Sign out the user
    And  Login as "SAML User"
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "kiran kumar" User
    Then User should not able to edit the name and email

  @TC17
  Scenario: TC17 Check if the Default Dashboard updated for the AD user is visible in their account Dashboards page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
    And  Select AD user
    And  User click "Add Users" button
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Autotest user" User
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
    And  Sign out the user
    And  Login as "AD user"
		Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC18
  Scenario: TC18 Check if the Default Dashboard updated for the SAML user is visible in their account

		When User open repository
		And  Sign out the user
		And  Login as "SAML User"
		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Dashboards" option under Repository Configuration
		And  User click "Create Dashboard" button
		And  User click "Create New" button
		And  User click "Add Widget" icon
		And  User click "Add New" button
		And  Enter the widget title "Widget1"
		And  User click on "Charts" widget plus icon
		And  User close the choose report window
		And  User choose "Pie" chart type
		And  User config single level "Pie" chart
			| RootPackage                 | Enterprise Architecture Model |
			| Source Name                 | Charts1                       |
			| Specify Type                |                               |
			| Specify Stereotype          | ProlTask                      |
			| Fully Qualified Name        |                               |
			| Filter by Property Type     |                               |
			| Property Search             |                               |
			| Condition                   |                               |
			| Filter Value(s)             |                               |
			| Build Chart based on        | Basic Properties              |
			| Build Chart based on Search | Name                          |
		And  User click "Next" button
		And  User click "Next" button
		And  User click on "Save" in model window
		And  User enter "testDashboard" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "kiran kumar" User
		And  Select Default Dashboard "testDashboard"
		And  User click "Save" button
		And  Sign out the user
    And  Login as "SAML User"
		And  User open "Test Repository" Repository in Repositories page
		Then Validate assigned default dashboard should be shown "testDashboard" "Verify updated default dashboard is shown"

  @TC32 @TC33
  Scenario: Update the User Groups Membership from the edit Repository membership window.

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		And  User click RepositoryMembership edit icon of "test user" User
		And  Select group "Administrators" for "Test Repository" in Repository Membership window
		And  User click on "Save" in model window
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		Then Validate Associated repositories should be listed in repository page "Test Repository,Test Repository2" "TC32 Check if we are able to add the User Groups Membership from the edit Repository membership window."
		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click RepositoryMembership edit icon of "test user" User
		And  Remove group "Administrators" for "Test Repository" in Repository Membership window
		And  User click on "Save" in model window
		And  Sign out the user
		And  Login as "testuser@mail.com"
		And  User click on burger menu
		Then Validate user should not have all repository menu access "TC33 Check if we are able to remove the User Groups Membership from the edit Repository membership window"

