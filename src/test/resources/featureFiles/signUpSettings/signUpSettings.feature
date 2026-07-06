#Author: shaik.mujahid@prolaborate.com
#Project designed by  : Shaik Mujahid
#project purpose : Prolaborate Automation Testing
  #  Feature lines updated on - 11DEC2025 - By Kirankumar
@SignUpSettings
Feature: Validating SignUp Setting Scenarios
	
  Background:
		Given Login as "Admin"

  @TC01 @TC02
  Scenario: Validating Sign Up Settings Enable/Disable Switch Button

    When User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
    And  User Disable Sign Up Settings
    Then Validate Sign Up Settings Button should be Disable "TC01 Check if the SignUp Setting module is Enabled Or Not"
		Then PB Alert message "Signup Settings disabled!" should be displayed
    And  User Enable Sign Up Settings
    Then Validate Sign Up Settings Button should be Enable "TC02 Check if the user set  SignUp setting  – Click on Disable option and Verify the pb alert message and color shown properly or not"

  @TC03 @TC05
  Scenario: TC03 Check if the 'Sign Up Setting' header Text Font style and font size is similar to the Settings Tittle or Not
		
    When User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
    Then It shown header font size is similar but font style of all the settings page is different

  @TC04
  Scenario: TC04 Check if the 'Sign Up Setting' related notes properly visible to the User or Not

    When User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
    Then It shown related setting notes "Enabling Sign Up saves you from the manual effort of adding users. You can just pass on the Prolaborate link and users will be able to sign up on their own. Learn More"

  @TC06 @TC07 @TC08 @TC09
  Scenario: Validate Access Control Profile select section

    When User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
    Then Validate Access Control Profile select section should be Displayed "Validate Access Control Profile select section"

  @TC11
  Scenario: TC11 Check if the user can able to click the 'Learn more' link and verify it should be redirect to related documents or not
		
    When User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
    And  User click "Learn More" button
		Then Validate proper page should be redirected when click Sign up Settings page Learn More "TC11 Check if the user can able to click the 'Learn more' link and verify it should be redirect to related documents or not"

  @TC12
  Scenario: TC12 Check if 'Sign Up Setting' Breadcrumbs work properly or Not
    When User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User click "Portal Settings" in breadcrumbs
		Then Validate portal settings overview page should be appeared "TC12 Check if 'Sign Up Setting' Breadcrumbs work properly or Not"

  @TC13
  Scenario: TC13 Check if the user can able to edit and click on Save button and verify the Success Message and profile data updated or not
		
    When User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "Default"
		And  User click "Save" button
		And  User click on burger menu
    And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		And  User select from dropdown "Demo_ACP"
    And  User click "Save" button
		Then PB Alert message "Signup Settings updated successfully!" should be displayed
		Then Validate assigned profile should displayed in select profile dropdown field of sign up settings "Demo_ACP" "TC13 Check if the user can able to edit and click on Save button and verify profile data updated or not"

  @TC14 @TC15
  Scenario: Validating Discard window in Sign Up settings page

		When User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "Default"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User click "Cancel" button
		Then Validate Discard window should be appeared
		Then Validate proper confirmation message should displayed in discard window in Signup settings "TC15 check if confirmation popup window able to view the confirmation text properly shown go back and discard button visible to the user"

  @TC16
  Scenario: TC16 Check if the user can able to edit and unable to Save button and Reload to verify the data is updated or Default (exist) data shown

		When User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "Default"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User performs browser action Refresh
		Then Validate assigned profile should displayed in select profile dropdown field of sign up settings "TestACP" "TC16 Check if the user can able to edit and unable to Save button and Reload to verify the data is updated or Default (exist) data shown"

  @TC17 @TC18
  Scenario: Validating Sign Up button in login page and user able to sign up

		When Sign out the user
    And  User click "Sign Up" button
		And  Create User with details and click Create Account
		And  Activate the invite user account
		And  User click "Click here to Login" link
		And  Login as "inviteUser"
		Then OTP Authenticator set up now window should be shown

  @TC20
  Scenario: TC20 Check if the Profile name is wrapped into the List box when the name length is more than the List Box length

		When User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "A paragraph is a series of sentences that are organized and coherent, and are all related to a single topic. Almost every piece of writing you do that is longer than a few sentences should be organized into paragraphs." into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "Default"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		Then Validate if ACP name exceed maximum length it should warped "TC20 Check if the Profile name is wrapped into the List box when the name length is more than the List Box length"

  @TC21 @TC22
  Scenario: Validating select Profile Dropdown in Sign up Settings page

		When User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "Default"
		And  User click "Save" button
		And  Note All the ACP
		And  User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		Then Validate select profile dropdown in sign up settings should be listed properly "TC22 Check if the Drop list of Profiles from the Select profile drop down has properly visible to user or not and verify to get text"
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click Delete on action column of "Demo_ACP" ACP
		And  User click on "Delete" in model window
		And  Note All the ACP
		And  User click on burger menu
		And  User click on the "Sign Up Settings" option under Portal Settings
		And  User open Select Profile dropdown
		Then Validate select profile dropdown in sign up settings should be listed properly "TC21 Check if the deleted Profile in the Global Repository Configuration is not visible in the List Box in Sign Up settings"

    