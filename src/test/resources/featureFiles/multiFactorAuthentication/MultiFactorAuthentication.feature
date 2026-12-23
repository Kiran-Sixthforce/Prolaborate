#Author: kirankumar
#Before Run Add all the repository browsers in sections and customize access in access permissions for super admin (Enterprise Architecture Model) and Add Identity Provider User , AD User, AD Group user

@MFA
Feature: Multi-Factor Authentication Scenarios

  Background:
    Given Login as "Admin"

  @TC001 @TC002 @TC003 @TC004 @TC005
  Scenario: Check if the Security text are available in General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    Then Security field should be available
    Then MFA toggle button label name should be available
    Then MFA toggle help tooltip text should be displayed properly
    Then Toggle switch should be available for "MFA Mandate-isMFAMust"
    Then MFA toggle button should be OFF by default

  @TC006 @TC007 @TC008 @TC009
  Scenario: Validating MFA toggle in General Settings and its State

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
		And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		Then MFA Enforced toggle button should be On
    Then MFA Enforced toggle state label should be Yes
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		Then PB Alert message "General Settings Updated Successfully!" should be displayed
		Then MFA Enforced toggle button should be Off
    Then MFA Enforced toggle state label should be No

  @TC010
  Scenario: Verify that the MFA is not enabled for users without clicking the save button in the general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  Sign out the user
    And  Login as "Admin"
    Then User should navigate to repositories or home page without MFA setup page

  @TC011
  Scenario: Check if the MFA Enforced column available in UserManagement page

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA enforced column should be available in users table

  @TC012 @TC013
  Scenario: MFA Enforced Not Applicable users

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced column should be shown Not Applicable for Active Directory and Identity Provider

  @TC014 @TC015
  Scenario: Verify MFA Enforced and MFA Configured Column in Users Management page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced should be Yes for all system users in User List table
		Then MFA Configured should be No for all system users in User List table

  @TC016 @TC017
  Scenario: Verify MFA Enforced and MFA Configured Column users page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then MFA Enforced should be Yes for all system users in User List table
		Then MFA Configured should be No for all system users in User List table

  @TC018
  Scenario: Check if the Admin User can able to edit the MFA Enforced toggle in UserManagement page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click Edit on action column of "Super Admin" User
		And  User disable the "MFA Enforced" toggle
		And  User click "Save" button
		And  User click Edit on action column of "Super Admin" User
		Then MFA Enforced toggle button should be Off

  @TC020
  Scenario: Check if the Admin User can able to edit the MFA Enforced toggle in User page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Super Admin" User
		And  User disable the "MFA Enforced" toggle
		And  User click "Save" button
		And  User click Edit on action column of "Super Admin" User
		Then MFA Enforced toggle button should be Off

  @TC022
  Scenario: Check if the MFA toggle is enabled  when create new user in usermanagement page after enable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    Then MFA Enforced toggle button should be On

  @TC024
  Scenario: Check if able to disable the MFA toggle in userManagement page while create user after MFA enable in general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
		And  User disable the "MFA Enforced" toggle
		Then MFA Enforced toggle button should be Off

  @TC025
  Scenario: Check if the MFA Enforced toggle is  enabled  when create new user in users page after enable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    Then MFA Enforced toggle button should be On

  @TC027
  Scenario: Check if able to disable the MFA toggle in users page while create user after MFA enable in general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
		And  User disable the "MFA Enforced" toggle
		Then MFA Enforced toggle button should be Off

  @TC028
  Scenario: Check if the MFA Enforced Toggle Status is Yes in userManagement page after Disable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then All system users MFA Enforced options should be Yes state in userManagement edit user page

  @TC029
  Scenario: Check if the MFA Enforced Column Status is Yes in userManagement page after Disable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Enforced should be Yes for all system users in User List table

  @TC030
  Scenario: Check if the MFA Enforced toggle is editable in userManagement page after disable MFA from General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then All system users MFA Enforced options should be editable in userManagement

  @TC031
  Scenario: Check if the MFA Enforced status is NO in userManagement page After disable

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User change all system user MFA Enforced status
		Then MFA Enforced should be No for all system users in User List table

  @TC032
  Scenario: Check if the MFA Enforced toggle default status is NO when create New user in userManagement page after disable MFA from general settings

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
		Then MFA Enforced toggle button should be Off
    Then MFA Enforced toggle state label should be No

  @TC033
  Scenario: Check if it is possible to create a new user with MFA Enforced

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
		Then MFA Enforced column should be shown "Yes" for users
				|test user|

	@TC034
	Scenario: Check if it is possible to create a new user without MFA Enforced

		When User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials
		And  User disable the "MFA Enforced" toggle
		And  User click "Save" button
		Then MFA Enforced column should be shown "No" for users
			|test user|

  @TC035
  Scenario: Check if the MFA Enforced toggle default status is NO when create New user in Users page after disable MFA from general settings

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
		Then MFA Enforced toggle button should be Off
		Then MFA Enforced toggle state label should be No

  @TC036
  Scenario: Check if it is possible to create a new user with and without MFA Enforced in users page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
		Then MFA Enforced column should be shown "Yes" for users
				|test user|

	@TC037
	Scenario: Check if it is possible to create a new user with and without MFA Enforced in users page

		When User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User disable the "MFA Enforced" toggle
		And  User click "Save" button
		Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC038
  Scenario: Check if the MFA dropdown is clickable when select bulk select check box after enable and disable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click bulk select check box
    Then MFA dropdown button should be clickable

	@TC048
	Scenario: Check if the MFA dropdown is clickable when select bulk select check box after enable and disable MFA from general settings

		When User click on burger menu
		And  User click on the "General Settings" option under Portal Settings
		And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click bulk select check box
		Then MFA dropdown button should be clickable


  @TC040
  Scenario: Check if the RESET Button is Showing when select Bulk select check box in user management page after enable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click bulk select check box
    Then MFA configuration reset button should be visible

	@TC049
	Scenario: Check if the ReSet button is showing when select Bulk select check box in user management page after Disable MFA from general settings

		When User click on burger menu
		And  User click on the "General Settings" option under Portal Settings
		And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click bulk select check box
		Then MFA configuration reset button should be visible


  @TC041
  Scenario: Check if the RESET Button is not Grayed out when select Bulk select check box in user management page after enable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click bulk select check box
    Then MFA configuration reset button should be appeared in enable state

	@TC043 @TC044
  Scenario: Check if the MFA reset successfully for the selected users Pb alert showing when click Reset button with ON MFA mandate

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click bulk select check box
    And  User click "Reset" button
		Then PB Alert message "MFA reset successfully for the selected users" should be displayed

	@TC050
	Scenario: Check if the MFA reset successfully for the selected users Pb alert showing when click Reset button with OFF MFA mandate

		When User click on burger menu
		And  User click on the "General Settings" option under Portal Settings
		And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click bulk select check box
		And  User click "Reset" button
		Then PB Alert message "MFA reset successfully for the selected users" should be displayed


  @TC045
  Scenario: Check if the MFA reset option showing in more option dropdown only for MFA Configured Users

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Reset option should be shown in more only MFA configured users

  @TC046
  Scenario: Check if the MFA reset successfully for the selected users Pb alert showing when click Reset option in More option dropdown, when MFA mandate is ON

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "Super Admin" User
    And  User click "MFA Reset" link
		Then PB Alert message "Super Admin MFA reset successfully" should be displayed

  @TC047
  Scenario: Check if the MFA dropdown button is shown when select bulk select check box after disable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click bulk select check box
    Then MFA dropdown button should be appeared

  @TC051
  Scenario: Check if the MFA reset option showing in more option dropdown only for MFA Configured Users, when MFA Mandate is OFF

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Reset option should be shown in more only MFA configured users

  @TC052
  Scenario: Check if the MFA reset successfully for the selected users Pb alert showing when click Reset option in More option dropdown, when MFA mandate is OFF

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "Super Admin" User
    And  User click "MFA Reset" link
		Then PB Alert message "Super Admin MFA reset successfully" should be displayed

  @TC053
  Scenario: Check if the MFA Enforced toggle button label Name is available in add user page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    Then MFA Enforced toggle button label Name should be available

  @TC054
  Scenario: Check if the MFA Enforced toggle button label Name is available in add user page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    #    Toggle Switch Name-Id of the switch
    Then Toggle switch should be available for "MFA Enforced-isMFAEnabled"

  @TC055
  Scenario: Check if It's possible to create new user in UserManagement page with MFA Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
		Then PB Alert message "User added successfully!" should be displayed

  @TC056
  Scenario: Check if the MFA Enforced Column  status is "YES" When create users with MFA Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
		Then MFA Enforced column should be shown "Yes" for users
				|test user|

  @TC057
  Scenario: Check if the Password Reset window are shown when the New user tries to Login with MFA Enforced ON

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Set Password window should be shown

  @TC058
  Scenario: Check if the MFA OTP Authenticator window shown after Reset the Password

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown

  @TC059 @TC060 @TC061
  Scenario: Check MFA otp authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then SetUp now button should be shown in OTP Authenticator window
    Then Set up now button should be clickable
    Then User should be navigated to set up otp authenticator window

  @TC062 @TC063
  Scenario: Validating the set up OTP Authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    Then qrCode should be shown in set up authenticator window
    Then ManualEntryCode should be shown in set up authenticator window

  @TC064 @TC689
  Scenario: check if able to copy the Manual Entry code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
		And  User click "CopyIcon" icon
    Then Proper message should be shown for copied confirmation
    Then Manual entry code a copy must have been taken

  @TC065
  Scenario: Check if it's allow to access the Prolaborate after QR Code scanned successfully

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Continue" button
		Then User should be navigate to Repositories page

  @TC067
  Scenario: Check if it's allow to access the Prolaborate after enter Manual entery code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  Get the manual entry key "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Continue" button
		Then User should be navigate to Repositories page

  @TC068
  Scenario: Check if the Verify button is available in Set Up OTP Authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    Then Verify button should be available in set up otp authenticator page

  @TC069
  Scenario: Check if the Verify Your Device page is opened when click Verify button in Set up OTP Authenticator page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then User should be navigated to the OTP enter page

  @TC070
  Scenario: Check if the Enter 6 digit code field is available in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then OTP enter field should be available in verify your device page

  @TC071
  Scenario: Check if the "Enter 6 digit Verification code by your authenticator app" tooltip shown when hovers over the Enter 6 digit code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then Help icon tooltip text of "Enter 6 digit code *" field should be shown properly

  @TC072
  Scenario: Check if the Verify & Back button available in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then In verify your device page should be contain verify and back button

  @TC073
  Scenario: Check if the Previous page is shown when click Back button in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
		And  User click "Back" button
    Then User should be navigated to set up otp authenticator window

  @TC075
  Scenario: check if the "Please Enter 6 Digit Verification Code" text are shown when click Verify button without enter code in Verify your Device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "emptyField"

  @TC076
  Scenario: Check if its allow to access prolaborate after enter the Valid  MFA code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page should be appeared

  @TC077
  Scenario: Check if its not allow to access prolaborate after enter the InValid MFA code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "invalidOTP"

  @TC078
  Scenario: Check if the Click Here to login with MFA option shown in MFA Configured successfully Window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC079
  Scenario: check if able to access the Prolaborate when clicking the Click here to Login option

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC080
  Scenario: Check if it's not allow to access the Prolaborate without MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should not contains Skip option

  @TC081
  Scenario: Check if its not allow to enter above 6 digits in enter 6 digit code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC082
  Scenario: Check if the Enter 6 digit code field is not allowed to enter ALPHABET letters

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC083
  Scenario: Check if the previously entered code is still visible in the enter 6 digits code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    Then Validate OTP field should shown properly entered OTP "123456"

  @TC085
  Scenario: Check if the External TOTP window showing when login after MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window should be shown

  @TC096
  Scenario: Check if the User Name is shown in External TOTP Page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have user name "test user"

  @TC098
  Scenario: Check if the External TOTP field is available in TOTP Window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have external TOTP field

  @TC099
  Scenario: Check if the 'Use Your Authenticator app to generate a 6 digit TOTP' tooltip are shown when hovers over the External TOTP

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Help icon tooltip text of "Enter TOTP *" field should be shown properly

  @TC100
  Scenario: check if able to enter TOTP in enter TOTP field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    Then Validate OTP field should shown properly entered OTP "mfaOTP"

  @TC101
  Scenario: Check if able to enter above 6 digits in External TOTP filed

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC102
  Scenario: check if able to enter AlphaBat characters in External TOTP Field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC103
  Scenario: Check if the Continue button is available in External TOTP page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have continue button

  @TC105
  Scenario: Check if the use Recovery Code link available in External TOTP page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have recovery code link

  @TC106
  Scenario: Check if the Recovery Code page opened when click use recovery Code Link

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
		Then User should be navigate to the "AuthenticateRecoveryMFA | Prolaborate" page

  @TC108
  Scenario: Check if the 'Use previously generated 8 digit recovery code' tooltip shown in Recovery code page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    Then Help icon tooltip text of "Recovery Code *" field should be shown properly

  @TC109
  Scenario: Check if able to login using Valid recovery Code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		And  User click "Security" link
		And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
		And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
		Then User should be navigate to Repositories page

  @TC110 @TC112
  Scenario: Validating Recovery Code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
		And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    Then Error message should be shown for already used recovery code
    Then Error message should be shown for invalid recovery code

  @TC111
  Scenario: Check if its not allowed to access the prolaborate when enter invalid Recovery code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
		And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
		And  User enter "abcdefg" into "Recovery Code *"
    And  User click "Continue" button
    Then Error message should be shown for invalid recovery code

  @TC113
  Scenario: Check if the "MFA reset successfully for the selected users "message shown when ReSet the MFA for Single user

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
		Then PB Alert message "test user MFA reset successfully" should be displayed

  @TC114
  Scenario: Check if the MFA is RESET  while logging in after RESET the MFA in user Management page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then OTP Authenticator set up now window should be shown
		
  @TC115
  Scenario: Check if the MFA Reset for Multiple users when click Reset button after select multiple users

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    Then OTP Authenticator set up now window should be shown
    And  User navigate to incognito browser and get "https://localhost/Account/Login?"
    And  Switch to incognito window
    And  Login as "testuser2@mail.com"
    Then OTP Authenticator set up now window should be shown

  @TC116
  Scenario: Check if the MFA Enforced status is Yes when Reset the MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		Then MFA Enforced column should be shown "Yes" for users
			|test user1|
			|test user2|

  @TC117
  Scenario: Check if the MFA Enforced toggle status is YES when Reset the MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		And  User click Edit on action column of "test user1" User
    Then MFA Enforced toggle state label should be Yes
		And  User click "Cancel" button
		And  User click Edit on action column of "test user2" User
		Then MFA Enforced toggle state label should be Yes

  @TC118
  Scenario: Check if the MFA Configured status is NO when Reset the MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		Then MFA Configured column should be shown "No" for users
			|test user1|
			|test user2|

  @TC119
  Scenario: Check if the MFA Configured toggle status is NO when Reset the MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		And  User click Edit on action column of "test user1" User
    Then MFA Configured toggle state label should be No
		And  User click "Cancel" button
		And  User click Edit on action column of "test user2" User
		Then MFA Configured toggle state label should be No

  @TC120
  Scenario: Check if the MFA Enforced column status is NO when click disable option using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
    Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC121
  Scenario: Check if the MFA Enforced column status is NO when click disable option using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		And  User click Edit on action column of "test user" User
	  Then MFA Enforced toggle state label should be No

  @TC122
  Scenario: Check if the MFA Configured column status is YES when click disable option using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		Then MFA Configured column should be shown "Yes" for users
			|test user|

  @TC123
  Scenario: Check if the MFA Configured status is YES when click disable option using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		And  User click Edit on action column of "test user" User
		Then MFA Configured toggle state label should be Yes

  @TC124
  Scenario: Check if the MFA configuration is not shown when Reset the MFA after disable the MFA enforced Toggle

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
		Then User should be navigate to Repositories page

  @TC125
  Scenario: Check if the MFA configured is Reset when Reset the MFA after Enable the MFA enforced Toggle

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then OTP Authenticator set up now window should be shown

  @TC127
  Scenario: Check if the MFA Enforced column status is YES in userManagement page when Enable MFA using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Enable"
    Then MFA Enforced column should be shown "Yes" for users
				|test user|

  @TC128
  Scenario: Check if the MFA Enforced Toggle  status is YES in userManagement page when Enable MFA using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Enable"
		And  User click Edit on action column of "test user" User
		Then MFA Enforced toggle state label should be Yes

  @TC129
  Scenario: Check if the MFA configuration is shown when the Users login after MFA Enforced using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Enable"
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown

  @TC130
  Scenario: Check if the MFA Configured column status is YES in userManagement page when the user login with MFA configure after enable Mfa using Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Enable"
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Configured column should be shown "Yes" for users
			|test user|

  @TC131
  Scenario: Check if the MFA Enforced toggle and MFA enforced Column status is YES  when MFA enable from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    Then MFA Enforced column should be shown "Yes" for users
				|test user|

  @TC132
  Scenario: Check if able to disable MFA Enforced toggle while creating User

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC133
  Scenario: Check if The MFA Configuration is not mandatory when the user login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown with Skip option

  @TC136
  Scenario: Check if able to create New user with MFA Enforced in users Page after MFA enable from General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
		Then MFA Enforced column should be shown "Yes" for users
				|test user|

  @TC137
  Scenario: Check if able to create New user with MFA Disabled in users Page after MFA enable from General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
		Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC138
  Scenario: check if the Repository level user login with MFA configuration after enable MFA from general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page

  @TC139
  Scenario: Check if the Repository level user login with External TOTP when login second time

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Continue" button
    Then User should be navigate to the home page of repository

  @TC140
  Scenario: Check if the "MFA reset successfully for the selected users "message shown when ReSet the MFA for Single user

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
		Then PB Alert message "test user MFA reset successfully" should be displayed

  @TC141
  Scenario: Check if the MFA is RESET while logging in after RESET the MFA in user page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then OTP Authenticator set up now window should be shown

  @TC142
  Scenario: Check if the MFA Reset for Multiple users when click Reset button after select multiple users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    Then OTP Authenticator set up now window should be shown
    And  User navigate to incognito browser and get "https://localhost/Account/Login?"
    And  Switch to incognito window
    And  Login as "testuser2@mail.com"
    Then OTP Authenticator set up now window should be shown

  @TC143
  Scenario: Check if the MFA Enforced status is Yes when Reset the MFA configuration

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		Then MFA Enforced column should be shown "Yes" for users
			|test user1|
			|test user2|

  @TC144
  Scenario: Check if the MFA Enforced toggle status is YES when Reset the MFA configuration

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		And  User click Edit on action column of "test user1" User
		Then MFA Enforced toggle state label should be Yes
		And  User click "Cancel" button
		And  User click Edit on action column of "test user2" User
		Then MFA Enforced toggle state label should be Yes

  @TC145
  Scenario: Check if the MFA Configured column status is NO when Reset the MFA configuration

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		Then MFA Configured column should be shown "No" for users
			|test user1|
			|test user2|

  @TC146
  Scenario: Check if the MFA Configured toggle status is NO when Reset the MFA configuration

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  Adding multiple number of users in portal (i = 2)
    And  User click Edit on action column of "test user1" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click Edit on action column of "test user2" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser1@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey1"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey1"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser2@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey2"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey2"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user1" in table
    And  User select checkbox of "test user2" in table
    And  User click "Reset" button
		And  User click Edit on action column of "test user1" User
		Then MFA Configured toggle state label should be No
		And  User click "Cancel" button
#		And  User click Edit on action column of "test user1" User
		And  User click Edit on action column of "test user2" User
		Then MFA Configured toggle state label should be No

  @TC147
  Scenario: Check if the MFA Enforced column status is NO when click disable option using MFA Dropdown

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
    Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC148
  Scenario: Check if the MFA Enforced Toggle status is NO when click disable option using MFA Dropdown

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		And  User click Edit on action column of "test user" User
		Then MFA Enforced toggle state label should be No

  @TC149
  Scenario: Check if the MFA Configured column status is YES when click disable  option using MFA Dropdown

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		Then MFA Configured column should be shown "Yes" for users
			|test user|

  @TC150
  Scenario: Check if the MFA Configured  status is YES when click disable option using MFA Dropdown

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		And  User click Edit on action column of "test user" User
		Then MFA Configured toggle state label should be Yes

  @TC151
  Scenario: Check if the MFA configuration is not shown when Reset the MFA after disable the MFA enforced Toggle

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page

  @TC152
  Scenario: Check if the MFA configuration is Reset when Reset the MFA after Enable the MFA enforced Toggle

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then OTP Authenticator set up now window should be shown

  @TC155
  Scenario: Check if the Remove MFA Configuration Option is not Clickable in security page after enable MFA from General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Disable" state

  @TC156
  Scenario: Check if the Remove MFA Configuration Option is not Clickable in security page after enable MFA from UserManagement page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Disable" state

  @TC159
  Scenario: Check if the Password Reset window are shown when the New user tries to Login [MFA Disabled user]

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Set Password window should be shown

  @TC160
  Scenario: Check if the MFA OTP Authenticator window shown when MFA disabled user Reset the Password

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown

  @TC161 @TC162 @TC163
  Scenario: Check MFA otp authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then SetUp now button should be shown in OTP Authenticator window
    Then Set up now button should be clickable
    Then User should be navigated to set up otp authenticator window

  @TC164 @TC165
  Scenario: Validating the set up OTP Authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
		Then qrCode should be shown in set up authenticator window
		Then ManualEntryCode should be shown in set up authenticator window

  @TC166
  Scenario: check if able to copy the Manual Entry code (when MFA Enforced is disabled)

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
		And  User click "CopyIcon" icon
    Then Manual entry code a copy must have been taken

  @TC169
  Scenario: Check if it's allow to access the Prolaborate after enter Manual entry code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  Get the manual entry key "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC170
  Scenario: Check if the Verify button is available in Set Up OTP Authenticator window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    Then Verify button should be available in set up otp authenticator page

  @TC171
  Scenario: Check if the Verify Your Device page is opened when click Verify button in Set up OTP Authenticator page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then User should be navigated to the OTP enter page

  @TC172
  Scenario: Check if the Enter 6 digit code field is available in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then OTP enter field should be available in verify your device page

  @TC173
  Scenario: Check if the "Enter 6 digit Verification code by your authenticator app" tooltip shown when hovers over the Enter 6 digit code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then Help icon tooltip text of "Enter 6 digit code *" field should be shown properly

  @TC174
  Scenario: Check if the Verify & Back button available in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then In verify your device page should be contain verify and back button

  @TC175
  Scenario: Check if the Previous page is shown when click Back button in Verify your device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
		And  User click "Back" button
    Then User should be navigated to set up otp authenticator window

  @TC177
  Scenario: check if the "Please Enter 6 Digit Verification Code" text are shown when click Verify button without enter code in Verify your Device page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User click "Verify" link
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "emptyField"

  @TC178
  Scenario: Check if its allow to access prolaborate after enter the Valid  MFA code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page should be appeared

  @TC179
  Scenario: Check if its allow to access prolaborate after enter the Valid  MFA code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "invalidOTP"

  @TC180
  Scenario: Check if the Click Here to login with MFA option shown in MFA Configured successfully Window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC181
  Scenario: check if able to access the Prolaborate when clicking the Click here to Login option

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC182
  Scenario: Check if its not allow to enter above 6 digits in enter 6 digit code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC183
  Scenario: Check if the Enter 6 digit code field is not allowed to enter ALPHABET letters

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC184
  Scenario: Check if the previously entered code is still visible in the enter 6 digits code field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    Then Validate OTP field should shown properly entered OTP "123456"

  @TC186
  Scenario: Check if the External TOTP window showing when login after MFA configuration

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window should be shown

  @TC187
  Scenario: Check if able to login after 24 hours when enter External TOTP

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Continue" button
		Then User should be navigate to Repositories page

  @TC197
  Scenario: Check if the User Name is shown in External TOTP Page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have user name "test user"

  @TC199
  Scenario: Check if the External TOTP field is available in TOTP Window

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have external TOTP field

  @TC200
  Scenario: Check if the 'Use Your Authenticator app to generate a 6 digit TOTP' tooltip are shown when hovers over the External TOTP

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Help icon tooltip text of "Enter TOTP *" field should be shown properly

  @TC201
  Scenario: check if able to enter TOTP in enter TOTP field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    Then Validate OTP field should shown properly entered OTP "mfaOTP"

  @TC202
  Scenario: Check if able to enter above 6 digits in External TOTP filed

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC203
  Scenario: check if able to enter AlphaBat characters in External TOTP Field

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC204
  Scenario: Check if the Continue button is available in External TOTP page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have continue button

  @TC206
  Scenario: Check if the use Recovery Code link available in External TOTP page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then Authenticate MFA window must have recovery code link

  @TC207
  Scenario: Check if the Recovery Code page opened when click use recovery Code Link

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
		Then User should be navigate to the "AuthenticateRecoveryMFA | Prolaborate" page

  @TC209
  Scenario: Check if the 'Use previously generated 8 digit recovery code' tooltip shown in Recovery code page

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    Then Help icon tooltip text of "Recovery Code *" field should be shown properly

  @TC210
  Scenario: Check if able to login using Valid recovery Code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
		And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
		Then User should be navigate to Repositories page

  @TC211 @TC213
  Scenario: Validating Recovery Code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    Then Error message should be shown for already used recovery code
    Then Error message should be shown for invalid recovery code

  @TC212
  Scenario: Check if its not allowed to access the prolaborate when enter invalid Recovery code

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  Assign Access Control Profile "TestACP"
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
		And  User enter "abcdefg" into "Recovery Code *"
    And  User click "Continue" button
    Then Error message should be shown for invalid recovery code

  @TC214
  Scenario: Check if the MFA Enforced Column status is NO when the user Login With MFA without admin Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Enforced column should be shown "No" for users
				|test user|

  @TC215
  Scenario: Check if the MFA Enforced toggle status is NO when the user Login With MFA without admin Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "test user" User
		Then MFA Enforced toggle state label should be No

  @TC216
  Scenario: Check if the MFA Configured Column status is YES when the user Login With MFA without admin Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Configured column should be shown "Yes" for users
			|test user|

  @TC217
  Scenario: Check if the MFA Configured status is YES when the user Login With MFA without admin Enforced

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "test user" User
		Then MFA Configured toggle state label should be Yes

  @TC218
  Scenario: Check if MFA configuration window is not shown when ReSet the MFA Configuration using ReSet Button

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC219
  Scenario: Check if the MFA Configured column status is NO when ReSet the MFA Configuration using ReSet Button

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
    And  User click "Reset" button
		Then MFA Configured column should be shown "No" for users
			|test user|

  @TC220
  Scenario: Check if MFA configuration window is not shown when ReSet the MFA Configuration using More option Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC221
  Scenario: Check if the MFA Configured column status is NO when ReSet the MFA Configuration using More Option dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "test user" User
    And  User click "MFA Reset" link
		Then MFA Configured column should be shown "No" for users
			|test user|

  @TC223
  Scenario: Check if the MFA Configured  Column status is YES when the user click disable option Using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		Then MFA Configured column should be shown "Yes" for users
			|test user|

  @TC224
  Scenario: Check if the MFA Configured status is YES when the user click disable option Using MFA Dropdown

    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "test user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
		And  User click Edit on action column of "test user" User
		Then MFA Configured toggle state label should be Yes

  @TC227
  Scenario: check if the Repository level user login with MFA configuration after disable MFA from general settings

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown

  @TC228
  Scenario: Check if the Repository level user login with External TOTP when login second time

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Continue" button
    Then User should be navigate to the home page of repository

  @TC229
  Scenario: Check if the Repository Level user login with Recovery code

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
	  Then User should redirected to default dashboard page "Prolaborate - Start Here"

  @TC230
  Scenario: Check if able to Remove MFA configuration in  My Profile page when the user login with MFA configuration without Admin MFA Enforced

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Enable" state

  @TC231
  Scenario: check if the "MFA Configuration Removed!" Alert shown when click Remove MFA Configuration button

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Set up Now" link
    And  User scan the QR Code "testUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "testUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click RemoveMFA in Security Page
		Then PB Alert message "MFA Configuration Removed!" should be displayed

  @TC234
  Scenario: Check if the "Skip for now" link are shown in MFA OTP Authenticator window when the MFA Enforced toggle disabled user Login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    Then OTP Authenticator set up now window should be shown with Skip option

  @TC235
  Scenario: Check if the application is opened when click Skip option

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page

  @TC236
  Scenario: Check if the Recovery Code field is grayed out when MFA disabled user open security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
		And  Login as "testuser@mail.com"
		And  Set password to the user
		And  User click "Skip for now" link
		And  User click on Header Profile icon
		And  User click "My Profile" button
		And  User click "Security" link
		And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Multi-Factor Authentication block should be in disable state

  @TC237
  Scenario: Check if the MFA window in not shown when MFA disabled user login second time

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User disable the "MFA Enforced" toggle
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  Sign out the user
    And  Login as "testuser@mail.com"
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page

  @TC386
  Scenario: Check if the MFA OTP Authenticator window shown when the New SignUp user Login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
		And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown

  @TC387 @TC388 @TC389
  Scenario: Check MFA otp authenticator window

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then SetUp now button should be shown in OTP Authenticator window
    Then Set up now button should be clickable
    Then User should be navigated to set up otp authenticator window

  @TC390 @TC391
  Scenario: Validating QR Code and Manual Entry Code availability

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
		Then qrCode should be shown in set up authenticator window
		Then ManualEntryCode should be shown in set up authenticator window

  @TC392
  Scenario: check if able to copy the Manual Entry code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
		And  User click "CopyIcon" icon
    Then Manual entry code a copy must have been taken

  @TC393
  Scenario: Check if it's allow to access the Prolaborate after QR Code scanned successfully

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC395
  Scenario: Check if it's allow to access the Prolaborate after enter Manual entry code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  Get the manual entry key "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC396 @TC397 @TC398
  Scenario: Validating verify button and verify your device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    Then Verify button should be available in set up otp authenticator page
    And  User click "Verify" link
    Then User should be navigated to the OTP enter page
    Then OTP enter field should be available in verify your device page

  @TC399
  Scenario: Check if the "Enter 6 digit Verification code by your authenticator app tooltip shown when hovers over the Enter 6 digit code field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then Help icon tooltip text of "Enter 6 digit code *" field should be shown properly

  @TC400 @TC401
  Scenario: Check if the Verify & Back button available in Verify your device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then In verify your device page should be contain verify and back button
    And  User click "Back" link
    Then User should be navigated to set up otp authenticator window

  @TC403
  Scenario: check if the "Please Enter 6 Digit Verification Code." text are shown when click Verify button without enter code in Verify your Device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "emptyField"

  @TC404 @TC406 @TC407
  Scenario: Check if its allow to access prolaborate after enter the Valid MFA code and Check if the Click Here to login with MFA option shown in  MFA Configured successfully Window

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page should be appeared
    Then MFA configured successfully page must have click here link text
    And  User click "Click here" link
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC405
  Scenario: Check if its not  allow to access prolaborate after enter the InValid MFA code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "invalidOTP"

  @TC408
  Scenario: Check if it's not allow to access the Prolaborate without MFA configuration

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should not contains Skip option

  @TC409
  Scenario: Check if its not allow to enter above 6 digits in enter 6 digit code field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC410
  Scenario: Check if the Enter 6 digit code field is not allowed to enter ALPHABET letters

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC417 @TC418 @TC420 @TC422 @TC425 @TC426
  Scenario: Check if the External TOTP window is showing when the user Login second time

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then Authenticate MFA window should be shown
    Then Authenticate MFA window must have user name "Signup user"
    Then Authenticate MFA window must have external TOTP field
    And  User enter the OTP verification code "signUpUserSecretKey"
    Then Validate OTP field should shown properly entered OTP "mfaOTP"
    Then Authenticate MFA window must have continue button
    And  User click "Continue" button
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC421
  Scenario: Check if the "Use Your Authenticator App to Generate a 6 Digit TOTP" tooltip are shown when hovers over the External TOTP

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then Help icon tooltip text of "Enter TOTP *" field should be shown properly

  @TC423
  Scenario: Check if able to enter above 6 digits in Enter TOTP filed

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC424
  Scenario: check if able to enter AlphaBat characters in Enter TOTP Field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC427 @TC428 @TC430 @TC431 @TC432 @TC434
  Scenario: Validating Recovery code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "inviteUser"
    Then Authenticate MFA window must have recovery code link
    And  User click "Use Recovery Code" link
		Then User should be navigate to the "AuthenticateRecoveryMFA | Prolaborate" page
    Then Help icon tooltip text of "Recovery Code *" field should be shown properly
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
		Then User should be navigate to the "Repositories | Prolaborate" page
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    Then Error message should be shown for already used recovery code
    Then Error message should be shown for invalid recovery code

  @TC433
  Scenario: Check if its not allowed to access the prolaborate when enter invalid Recovery code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Use Recovery Code" link
		And  User enter "abcdefg" into "Recovery Code *"
    And  User click "Continue" button
    Then Error message should be shown for invalid recovery code

  @TC435
  Scenario: Check if the MFA enforced Column status and MFA Enforced toggle status is Yes when the Signup user login with MFA

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Enforced column should be shown "Yes" for users
				|Signup user|
		And  User click Edit on action column of "Signup user" User
		Then MFA Enforced toggle state label should be Yes

  @TC436
  Scenario: Check if the MFA Configured Column status and MFA Configured status is Yes when the Signup user login with MFA

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Configured column should be shown "Yes" for users
			|Signup user|
		And  User click Edit on action column of "Signup user" User
    Then MFA Configured toggle state label should be Yes

  @TC437 @TC438
  Scenario: Check if the MFA configuration is ReSet when the user click ReSet button and Configured column should be shown "No"

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "Signup user" in table
    And  User click "Reset" button
		Then MFA Configured column should be shown "No" for users
			|Signup user|
    And  Sign out the user
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown

  @TC439 @TC440
  Scenario: Check if the MFA configuration is ReSet when the user click ReSet button using More option

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "Signup user" User
    And  User click "MFA Reset" link
		Then MFA Configured column should be shown "No" for users
			|Signup user|
    And  Sign out the user
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown

  @TC441 @TC443
  Scenario: Check if the MFA Disabled for single user when click Disable option using MFA dropdown

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "Signup user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Disable"
    Then MFA Enforced column should be shown "No" for users
				|Signup user|
    And  User click More on action column of "Signup user" User
    And  User click "MFA Reset" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC444 @TC445
  Scenario: Validating MFA Enforced and Configured column status in Users page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then MFA Enforced column should be shown "Yes" for users
				|Signup user|
		Then MFA Configured column should be shown "Yes" for users
			|Signup user|

  @TC448
  Scenario: Check if it's allow to disable the MFA enforced toggle after the Sign up user login with MFA

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  User scan the QR Code "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Signup user" User
		And  User disable the "MFA Enforced" toggle
		And  User click "Save" button
#    And  User select checkbox of "Signup user"
#    And  User click MFA "Disable" in MFA dropdown
    Then MFA Enforced column should be shown "No" for users
				|Signup user|

  @TC449
  Scenario: Check if the Remove MFA Configure Option is not Clickable in security page after enable MFA from General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Disable" state

#Disable
  @TC451
  Scenario: Check if the MFA OTP Authenticator window shown when the New SignUp user Login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown

  @TC452 @TC453 @TC454
  Scenario: Check MFA otp authenticator window

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then SetUp now button should be shown in OTP Authenticator window
    Then Set up now button should be clickable
    Then User should be navigated to set up otp authenticator window

  @TC455 @TC456
  Scenario: Validating QR Code and Manual Entry Code availability

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
		Then qrCode should be shown in set up authenticator window
		Then ManualEntryCode should be shown in set up authenticator window

  @TC457
  Scenario: check if able to copy the Manual Entry code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
		And  User click "CopyIcon" icon
    Then Manual entry code a copy must have been taken

  @TC458
  Scenario: Check if it's allow to access the Prolaborate after QR Code scanned successfully

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC460
  Scenario: Check if it's allow to access the Prolaborate after enter Manual entry code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  Get the manual entry key "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page must have click here link text

  @TC461 @TC462 @TC463
  Scenario: Validating verify button and verify your device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    Then Verify button should be available in set up otp authenticator page
    And  User click "Verify" link
    Then User should be navigated to the OTP enter page
    Then OTP enter field should be available in verify your device page

  @TC464
  Scenario: Check if the "Enter 6 digit Verification code by your authenticator app tooltip shown when hovers over the Enter 6 digit code field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then Help icon tooltip text of "Enter 6 digit code *" field should be shown properly

  @TC465 @TC466
  Scenario: Check if the Verify & Back button available in Verify your device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    Then In verify your device page should be contain verify and back button
    And  User click "Back" link
    Then User should be navigated to set up otp authenticator window

  @TC468
  Scenario: check if the "Please Enter 6 Digit Verification Code." text are shown when click Verify button without enter code in Verify your Device page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User click "Verify" link
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "emptyField"

  @TC469 @TC471 @TC472
  Scenario: Check if its allow to access prolaborate after enter the Valid MFA code and Check if the Click Here to login with MFA option shown in  MFA Configured successfully Window

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    Then MFA configured successfully page should be appeared
    Then MFA configured successfully page must have click here link text
    And  User click "Click here" link
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC470
  Scenario: Check if its not  allow to access prolaborate after enter the InValid MFA code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "123456"
    And  User click "Verify" button
    Then OTP enter field validation message should be shown for "invalidOTP"

  @TC473
  Scenario: Check if its not allow to enter above 6 digits in enter 6 digit code field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC474
  Scenario: Check if the Enter 6 digit code field is not allowed to enter ALPHABET letters

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC481 @TC482 @TC484 @TC486 @TC489 @TC490
  Scenario: Check if the External TOTP window is showing when the user Login second time

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then Authenticate MFA window should be shown
    Then Authenticate MFA window must have user name "Signup user"
    Then Authenticate MFA window must have external TOTP field
    And  User enter the OTP verification code "signUpUserSecretKey"
    Then Validate OTP field should shown properly entered OTP "mfaOTP"
    Then Authenticate MFA window must have continue button
    And  User click "Continue" button
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC485
  Scenario: Check if the "Use Your Authenticator App to Generate a 6 Digit TOTP" tooltip are shown when hovers over the External TOTP

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then Help icon tooltip text of "Enter TOTP *" field should be shown properly

  @TC487
  Scenario: Check if able to enter above 6 digits in Enter TOTP filed

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    And  User enter the OTP "1234567"
    Then Validate OTP field should not allow more than six digits

  @TC488
  Scenario: check if able to enter AlphaBat characters in Enter TOTP Field

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "inviteUser"
    And  User enter the OTP "abcdef"
    Then Validate OTP field should not allow alphabetic characters

  @TC491 @TC492 @TC494 @TC495 @TC496 @TC498
  Scenario: Validating Recovery code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "inviteUser"
    Then Authenticate MFA window must have recovery code link
    And  User click "Use Recovery Code" link
		Then User should be navigate to the "AuthenticateRecoveryMFA | Prolaborate" page
    Then Help icon tooltip text of "Recovery Code *" field should be shown properly
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
		Then User should be navigate to the "Repositories | Prolaborate" page
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    Then Error message should be shown for already used recovery code
    Then Error message should be shown for invalid recovery code

  @TC497
  Scenario: Check if its not allowed to access the prolaborate when enter invalid Recovery code

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  Sign out the user
    And  Login as "inviteUser"
    And  User click "Use Recovery Code" link
		And  User enter "abcdefg" into "Recovery Code *"
    And  User click "Continue" button
    Then Error message should be shown for invalid recovery code

  @TC499 @TC500
  Scenario: Check if the MFA configuration is removed when the user login with MFA without Admin enforced

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "Signup user" in table
    And  User click "Reset" button
		Then MFA Configured column should be shown "No" for users
			|Signup user|
    And  Sign out the user
    And  Login as "inviteUser"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC501 @TC502
  Scenario: Check if the MFA Configured column status is NO when the user login with MFA without Admin enforced

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click More on action column of "Signup user" User
    And  User click "MFA Reset" link
		Then MFA Configured column should be shown "No" for users
			|Signup user|
    And  Sign out the user
    And  Login as "inviteUser"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC503
  Scenario: Check if able to enable the MFA for MFA Enforced disabled users

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User select checkbox of "Signup user" in table
		And  User open MFA dropdown
		And  User select from dropdown "Enable"
    Then MFA Enforced column should be shown "Yes" for users
				|Signup user|
		And  User click Edit on action column of "Signup user" User
		Then MFA Enforced toggle state label should be Yes

  @TC504
  Scenario: Check if the MFA enforced Column status and MFA Enforced toggle status is No when the Signup user login with MFA without Admin Enforced

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Enforced column should be shown "No" for users
				|Signup user|
		And  User click Edit on action column of "Signup user" User
		Then MFA Enforced toggle state label should be No

  @TC505
  Scenario: Check if the MFA Configured Column status and MFA Configured status is Yes when the Signup user login with MFA

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Configured column should be shown "Yes" for users
			|Signup user|
		And  User click Edit on action column of "Signup user" User
		Then MFA Configured toggle state label should be Yes

  @TC506 @TC507
  Scenario: Validating MFA Enforced and Configured column status in Users page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
#    And  User click "Set up Now" link
#    And  User scan the QR Code "SuperAdminSecretKey"
#    And  User click "Verify" link
#    And  User enter the OTP verification code "SuperAdminSecretKey"
#    And  User click "Verify" button
#    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    Then MFA Enforced column should be shown "No" for users
				|Signup user|
		Then MFA Configured column should be shown "Yes" for users
			|Signup user|
		And  User click Edit on action column of "Signup user" User
		Then MFA Enforced toggle state label should be No
		Then MFA Configured toggle state label should be Yes

  @TC510
  Scenario: Check if able click Remove MFA Configuration option in my profile page when the MFA disabled user login with MFA configuration

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    And  User click "Set up Now" link
    And  User scan the QR Code "signUpUserSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "signUpUserSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Enable" state

  @TC511 @TC512 @TC513
  Scenario: Check if the "Skip For Now" link are shown in MFA OTP Authenticator window when the SignUp  user Login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown with Skip option
    And  User click "Skip for now" link
    Then User should be navigate to the "Repositories | Prolaborate" page
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Multi-Factor Authentication block should be in disable state

  @TC514
  Scenario: Check if the MFA window in not shown when SignUp  user login second time

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  Sign out the user
		And  User click "Sign Up" link
    And Create User with details and click Create Account:
			| First Name | Signup                  |
			| Last Name  | user                    |
			| Email      | test@prolaborate.local  |
    And  Activate the invite user account
    And  User click "Click here to Login" link
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown with Skip option
    And  User click "Skip for now" link
    And  Sign out the user
    And  Login as "inviteUser"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC516 @TC517 @TC518 @TC519
  Scenario: Validating Security page

    And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Security option must be available in My profile page
    And  User click "Security" link
    Then User should be navigate to the "Security | Prolaborate" page
    Then Enter password field must be available in security page
    Then password field must be contain toggle eye icon

  @TC520
  Scenario: Check if the EYE Icon working Properly when click Eye Icon after enter Password

    When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    Then Validate password EYE Icon working properly

  @TC521 @TC522
  Scenario: Validating the Verify button in Security page

		When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    Then Verify button must be available in security page "TC521 Check if the Verify Button is available in Verify It's you window"
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then User should be navigate to the "ChangePassword | Prolaborate" page

  @TC523
  Scenario: Check if the "Invalid Login Attempt. 2 attempts remaining." Text appears when use Invalid password in Verify it's you page

		When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
		And  User enter "Welcome@12345" into "Prolaborate account password *"
    And  User click "Verify" button
    Then Validation message should be shown for invalid password "Invalid Login Attempt. 2 attempts remaining."

  @TC524 @TC525 @TC528
  Scenario: Validating ChangePassword page

		When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Change password section must be available in change password page "TC524 Check if the Change Password field is available in security page"
    Then Change password section should contains new password and confirm new password fields "TC525 Check if the New Password and Confirm New Password Field available in Security page"
    Then Note text must be available for password change "TC528 Check if the New Password Note are available under Change password field"

  @TC529 @TC537
  Scenario: Check if the Remove MFA Configuration/Configure MFA Option available In security Page for Admin user & Check if the Backup verification Codes Text are available in MFA Recovery Option Field

		When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration and Configure MFA Option available In security Page

  @TC530
  Scenario: Check if the Remove MFA Configuration option is not editable when the user enable the MFA toggle from General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Disable" state

  @TC532 @TC533
  Scenario: Check if The MFA Recovery Options field is grayed Out & Check if the Reset Multi-Factor Authentication Field is Grayed out

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Multi-Factor Authentication block should be in disable state

  @TC534
  Scenario: Check if the MFA configuration page is opened when Click Configure MFA option in security page after enable MFA in general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    Then OTP Authenticator set up now window should be shown

  @TC535
  Scenario: Check if the MFA configuration window is shown when the Admin user login after MFA enabled in general settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    Then OTP Authenticator set up now window should be shown

  @TC536
  Scenario: Check if "MFA Recovery Options will Help you Restore your account if you lose your Device" Tooltip are shown when hover over the MFA Recovery Options tooltip

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Help icon tooltip text of "MFA Recovery Options" field should be shown properly

  @TC538 @TC539 @TC540 @TC541 @TC542 @TC547
  Scenario: Validating Generate new codes button

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Generate new Codes Button must be available "TC538 Check if the Generate new Codes Button available in MFA recovery option field"
    And  User click "Generate new codes" button
    Then Backup verification codes window should be appeared "TC539 Check if the BackUp Verification Codes Window opened when click Generate New Codes Button"
    Then Backup verification codes window must be contain description, Recovery codes, Notes, download and copy button "TC540, @TC541, @TC542 and @TC547 Check if the description, Recovery codes, Download and Copy button are available"

  @TC543
  Scenario: Check if the Recovery codes are downloaded when click Download option

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  User click "Download" button
    Then Downloaded file "Prolaborate_MFA_Recovery_Codes.txt" should be available within 5 seconds

  @TC545
  Scenario: Check if the Recovery codes are copied when click copy option

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  User click "Copy" button
    Then Proper message should be shown for copied confirmation

  @TC548 @TC549
  Scenario: Validating close button in backup verification codes window

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    Then Backup verification codes window must be contain close button "TC548 Check if the Close Window Icon are shown in BackUp Verification codes window"
    And  User close "Backup Verification Codes" window
    Then Backup verification codes window should be disappear "TC549 Check if the Backup Verification Codes Window is closed when click close Icon"

  @TC550 @TC551
  Scenario: Validating Generate new codes feature

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    Then It should be shown you last time you generated new code "TC550 Check if the Last Active status Text are shown under generate New Codes option"
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  User click "Generate new codes" button
    Then New backup verification code should be shown "TC551 Check if the Previous Recovery codes are not shown in BackUp verification codes window when open generate new Codes window second time"

  @TC552 @TC553
  Scenario: Check if the OTP Authenticator page showing when click rest option in security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Multi-Factor Authentication section must be contain Reset button "TC552 Check if the ReSet Option is available in  Reset Multi-Factor Authentication Field"
    And  User click "Reset" button
    Then OTP Authenticator set up now window should be shown

  @TC556
  Scenario: Check if it's allowed to access the prolaborate when use previously downloaded Recovery code after ReSet the MFA configuration

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click "Generate new codes" button
    And  Get the backup verification code
    And  User close "Backup Verification Codes" window
    And  User click "Reset" button
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Use Recovery Code" link
    And  Enter MFA Authentication Recovery Code 1
    And  User click "Continue" button
    Then Error message should be shown for invalid recovery code

  @TC557
  Scenario: Check if the MFA configuration window shown when the user click Configure MFA option in security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    Then OTP Authenticator set up now window should be shown

  @TC558
  Scenario: Check if the user can login with MFA when the admin user enables the Configure MFA option for himself Login

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    Then Authenticate MFA window should be shown

  @TC559 @TC560
  Scenario: Check if the MFA configuration is removed when clicking the Remove MFA Configuration button after Configuring MFA for himself.

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Continue" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click RemoveMFA in Security Page
		Then PB Alert message "MFA Configuration Removed!" should be displayed
    And  Sign out the user
    And  Login as "Admin"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC561
  Scenario: Check if the MFA Enforced column status and MFA enforced toggle status is NO  when the User Login with MFA configuration using security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced column should be shown "No" for users
			|Super Admin|
		And  User click Edit on action column of "Super Admin" User
		Then MFA Enforced toggle state label should be No

  @TC562
  Scenario: Check if the MFA Configured column status and MFA Configured  status is YES  when the User Login with MFA configuration using security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Configured column should be shown "Yes" for users
			|Super Admin|
		And  User click Edit on action column of "Super Admin" User
		Then MFA Configured toggle state label should be Yes

  @TC563
  Scenario: Check if the MFA Enforced column status and MFA enforced toggle status is NO  when the User Login with MFA configuration using security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then MFA Enforced column should be shown "No" for users
			|Super Admin|
		And  User click Edit on action column of "Super Admin" User
		Then MFA Enforced toggle state label should be No

  @TC564
  Scenario: Check if the MFA Configured column status and MFA Configured  status is YES  when the User Login with MFA configuration using security page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then MFA Configured column should be shown "Yes" for users
			|Super Admin|
		And  User click Edit on action column of "Super Admin" User
		Then MFA Configured toggle state label should be Yes

  @TC565
  Scenario: Check if the MFA configuration is removed When Reset the Mfa in users Page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click More on action column of "Super Admin" User
    And  User click "MFA Reset" link
    And  Sign out the user
    And  Login as "Admin"
    Then User should be navigate to the "Repositories | Prolaborate" page

  @TC567
  Scenario: Check if the Configure MFA button is clickable when MFA enforced in UserManageMent

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Super Admin" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    Then OTP Authenticator set up now window should be shown

  @TC569
  Scenario: check if the MFA is Enforced you cannot Disable MFA toolTip  are shown in Security page when the User Hovers over the Remove MFA Configuration  Option after enable the MFA in userManagement page

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Super Admin" User
    And  User enable the "MFA Enforced" toggle
    And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Tooltip message should be shown when mouseover the remove MFA configuration button

  @TC572
  Scenario: check if the MFA is Enforced you cannot Disable MFA toolTip  are shown in Security page when the User Hovers over the Remove MFA Configuration  Option after enable the MFA in General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Tooltip message should be shown when mouseover the remove MFA configuration button

  @TC573 @TC574
  Scenario: Check if the "Go Back To My profile" option available in security page

    When User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Change password security page must be contains button for back to my profile
    And  User click "Go Back to My Profile" link
    Then User should be navigate to the "My Profile | Prolaborate" page

  @TC576 @TC577 @TC578 @TC579
  Scenario: Validating Security page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Security option must be available in My profile page
    And  User click "Security" link
    Then User should be navigate to the "Security | Prolaborate" page
    Then Enter password field must be available in security page
    Then password field must be contain toggle eye icon

  @TC580
  Scenario: Check if the EYE Icon working Properly when click Eye Icon after enter Password

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    Then Validate password EYE Icon working properly

  @TC581 @TC582
  Scenario: Validating the Verify button in Security page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    Then Verify button must be available in security page "TC581 Check if the Verify Button is available in Verify It's you window"
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then User should be navigate to the "ChangePassword | Prolaborate" page

  @TC583 @TC584 @TC588
  Scenario: Validating ChangePassword page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Change password section must be available in change password page "TC583 Check if the Change Password field is available in security page"
    Then Change password section should contains new password and confirm new password fields "TC584 Check if the New Password and Confirm New Password Field available in Security page"
    Then Note text must be available for password change "TC588 Check if the New Password Note are available under Change password field"

  @TC586
  Scenario: Check if the "Invalid Login Attempt. 2 attempts remaining." Text appears when use Invalid password in Verify it's you page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
		And  User enter "Welcome@123" into "Prolaborate account password *"
    And  User click "Verify" button
    Then Validation message should be shown for invalid password "Invalid Login Attempt. 2 attempts remaining."

  @TC589
  Scenario: Check if the Remove MFA Configuration/Configure MFA Option available In security Page for Non Admin user

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration and Configure MFA Option available In security Page

  @TC590
  Scenario: Check if the Remove MFA Configuration option is not editable when the user enable the MFA toggle from General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Remove MFA Configuration button should be in "Disable" state

  @TC618
  Scenario: Check if the MFA configuration window shown when the user click Configure MFA option in security page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    Then OTP Authenticator set up now window should be shown

  @TC619
  Scenario: Check if the user can login with MFA when the Non-admin user enables the Configure MFA option for himself Login

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    Then Authenticate MFA window should be shown

  @TC620 @TC621
  Scenario: Check if the MFA configuration is removed when the user click Remove MFA Configuration button

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Continue" button
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click RemoveMFA in Security Page
		Then PB Alert message "MFA Configuration Removed!" should be displayed
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    Then User should be navigate to the "Dashboard - test | Prolaborate" page

  @TC622
  Scenario: Check if the MFA Enforced column & Mfa Enforced toggle status is  NO when the User Login with MFA configuration For himself

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced column should be shown "No" for users
			|Registered User|
		And  User click Edit on action column of "Registered User" User
		Then MFA Enforced toggle state label should be No

  @TC623
  Scenario: Check if the MFA Configured column & Mfa MFA Configured status is YES when the User Login with MFA configuration For himself

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced column should be shown "No" for users
			|Registered User|
		And  User click Edit on action column of "Registered User" User
		Then MFA Enforced toggle state label should be No

  @TC624 @TC625
  Scenario: Check if the MFA Enforced column & Mfa Enforced toggle status is NO when the User Login with MFA configuration For himself

    When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click Edit on action column of "Administrators" Group
		And  Add user in group "Registered User"
		And  User click "Save" button
		And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    And  User click ConfigureMFA in Security Page
    And  User click "Set up Now" link
    And  Get the manual entry key "NonAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "NonAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
		And  User open "Test Repository" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then MFA Enforced column should be shown "No" for users
			|Registered User|
		Then MFA Configured column should be shown "Yes" for users
			|Registered User|
		And  User click Edit on action column of "Registered User" User
		Then MFA Enforced toggle state label should be No
		Then MFA Configured toggle state label should be Yes

  @TC626 @TC627
  Scenario: Check if the "Go Back To My profile" option available in security page

    When Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click on Header Profile icon
		And  User click "My Profile" button
    And  User click "Security" link
    And  User enter "Welcome@1234" into "Prolaborate account password *"
		And  User click "Verify" button
    Then Change password security page must be contains button for back to my profile
    And  User click "Go Back to My Profile" link
    Then User should be navigate to the "My Profile | Prolaborate" page

  @TC636
  Scenario: Check if the Invited user is able to login with MFA when Mfa enable in General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User select "Enterprise Architecture Model" from repository browser
		And  User click "Share" button
    And  Invite user via email
		And  Sign out the user
		And  Get the invite link from mail
    And  Fill the prolaborate registration
		And  User click on Header Profile icon
		And  User click "Login as user" button
    And  Login as "inviteUser"
    Then OTP Authenticator set up now window should be shown

  @TC637
  Scenario: Check if the Invited user is able to login without MFA when Mfa Disable  in General settings

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User disable the "Mandate MFA for all users" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
		And  User select "Enterprise Architecture Model" from repository browser
		And  User click "Share" button
		And  Invite user via email
		And  Sign out the user
		And  Get the invite link from mail
		And  Fill the prolaborate registration
		And  User click on Header Profile icon
		And  User click "Login as user" button
		And  Login as "inviteUser"
		Then OTP Authenticator set up now window should be shown with Skip option

  @TC638
  Scenario: Check if the MFA configuration window is not shown when the SAML  user login after MFA Enabled in General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
		And  Login as "SAML User"
    Then User should be navigate to the "Repositories | Prolaborate" page
    And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Security link should not be available

  @TC641 @TC644
  Scenario: Check if the MFA toggle not available for SAMl user in Users and User management page

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "kiran kumar" User
    Then Edit page should not contains MFA Enforced toggle button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "kiran kumar" User
    Then Edit page should not contains MFA Enforced toggle button

  @TC647 @TC648
  Scenario: Check if the MFA configuration window is not shown when the AD user login after MFA Enabled in General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "AD user"
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page
    And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Security link should not be available

  @TC650 @TC653
  Scenario: Check if the MFA toggle not available for AD user in Users and User management page

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Autotest user" User
    Then Edit page should not contains MFA Enforced toggle button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Autotest user" User
    Then Edit page should not contains MFA Enforced toggle button

  @TC656 @TC657
  Scenario: Check if the MFA configuration window is not shown when the AD groupuser login after MFA Enabled in General settings page

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "AD groupuser"
    Then User should be navigate to the "Dashboard - Prolaborate - Start Here | Prolaborate" page
    And  User click on Header Profile icon
		And  User click "My Profile" button
    Then Security link should not be available

  @TC659 @TC662
  Scenario: Check if the MFA toggle not available for AD group user in Users and User management page

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		And  User click Edit on action column of "Autotest groupuser" User
    Then Edit page should not contains MFA Enforced toggle button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click Edit on action column of "Autotest groupuser" User
		Then Edit page should not contains MFA Enforced toggle button

  @TC643 @TC652 @TC661
  Scenario: MFA Configured Not Applicable users

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    Then MFA Configured column should be shown Not Applicable for Active Directory and Identity Provider


  @TC646 @TC655 @TC664
  Scenario: MFA Configured Not Applicable users

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then MFA Configured column should be shown Not Applicable for Active Directory and Identity Provider

  @TC645 @TC654 @TC663
  Scenario: MFA Enforced Not Applicable users

    When User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
		Then MFA Enforced column should be shown Not Applicable for Active Directory and Identity Provider

#  @TC690
#  Scenario: Check if it's not allow to access the Application when click Prolaborate NAME
#
#    When User click on burger menu
#    And  User click on the "General Settings" option under Portal Settings
#    And  User enable the "Mandate MFA for all users" toggle
#		And  User click "Save" button
#    And  Sign out the user
#    And  Login as "Admin"
#		And  User click prolaborate header
#    Then OTP Authenticator set up now window should be shown

  @TC699
  Scenario: Check if the "Invalid Login Attempt. 2 attempts remaining." message are shown in external TOTP page when enter wrong OTP

    When User click on burger menu
    And  User click on the "General Settings" option under Portal Settings
    And  User enable the "Mandate MFA for all users" toggle
		And  User click "Save" button
    And  Sign out the user
    And  Login as "Admin"
    And  User click "Set up Now" link
    And  Get the manual entry key "SuperAdminSecretKey"
    And  User click "Verify" link
    And  User enter the OTP verification code "SuperAdminSecretKey"
    And  User click "Verify" button
		And  User click "Continue" button
    And  User click "Click here" link
    And  Sign out the user
    And  Login as "Admin"
    And  User enter the OTP "123456"
    And  User click "Continue" button
    Then Validation message should be shown for invalid password "Invalid Login Attempt. 2 attempts remaining."
