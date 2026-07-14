#Author: kirankumar
@Add_Existing_Users
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"
		
  @TC01 @TC02
  Scenario: To Check whether all Repository have Add Existing User option
		
    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    Then Add Existing User Tab option should be available near Add User Tab "TC01 Check whether Add Existing User option is available for Repository"
    And  User click "Add Existing Users" button
    Then Add Existing Users page should be shown "TC02 Check whether Add Existing User Tab is Displayed when clicked on Add Existing User"
		
  @TC03 @TC04 @TC05 @TC06 @TC07 @TC11 @TC12 @TC21 @TC27 @TC36
  Scenario: Validating search option

    When User open repository
    And  User click on burger menu
    And  User click on the "User and License Management" option under Portal Settings
    And  User click "Add User" button
    And  User enter the user credentials userNo 1
    And  User click "Save" button
    And  User click "Add User" button
    And  User enter the user credentials userNo 2
		And  User enable the "Make Super Admin" toggle
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
		Then Search option should be shown "TC03 Check whether Search option is available"
    Then Validating search results shown properly based on username "TC04 Check whether Search shows results based on User Name"
    Then Validating search results shown properly based on mail "TC05 Check whether Search shows results based on Email"
    Then Validating search results shown properly based on type "TC06 Check whether Search shows results based on Type of User"
    Then Validating search results shown based on search content contains "TC07 Check whether it shows results based on search content contains"
    Then Validate username is not clickable
    Then Validate column search results is shown properly based on search (column 2) (searchContent 1) "TC21 Check whether Search Option based on User Name  Below  User Name Column should display results as per search"
    Then Validate column search results is shown properly based on search (column 3) (searchContent 2) "TC27 Check whether Search Option based on Email  Below  Email Column should display results as per search"
    Then Validate type column search results is shown properly based on search (searchContent "Prolaborate Admin") "TC36 Check whether Search Option based on Type of User  Below  Type of User Column should display results as per search"

  @TC08 @TC09 @TC10 @TC75 @TC76 @TC77 @TC78
  Scenario: Checking Pagination in add existing user list page

    When User open repository
    And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal (i = 30)
    And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Pagination option should be shown "TC08 check if pagination options is shown properly"
    Then Validate the user can able to change pagination value "TC09 check if user can change the number of user value in pagination dropdown"
    Then Validate the user limit is reached 20 then balance user is shown in next page "TC10 Check whether it shown list based on chose pagination value"
    Then Validate Next and previous should be shown "TC75 Check whether Next/previous  Page Option is Available"
    Then Validate next and previous button redirect to respective page "TC76 Check whether Next/previous Page directs respective page when clicked"
    Then Validate FirstPage FinalPage Option is shown "TC77 Check whether First Page/Final Page Option is Available"
    Then Validate FirstPage FinalPage directs respective page when clicked "TC78 Check whether First Page/Final Page directs respective page when clicked"

  @TC18 @TC19 @TC20 @TC24 @TC25 @TC26 @TC33 @TC34 @TC35
  Scenario: checking Sorting in add existing user list page

    When User open repository
    And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
    And  Adding multiple number of users in portal for checking sort option (i = 3)
      | A | B | C | D |
    And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
		Then The following Users table headers should be sortable
			| User Name     |
			| Email         |
			| Type          |
    And  User click column header "User Name"
    Then Validate list should be ascending order in User Name column in Add Existing Users page "TC19 Check whether Sorting Option displays as per ascending order when clicked"
      | A | B | C | D |

		And  User click column header "User Name"
    Then Validate list should be descending order in User Name column in Add Existing Users page "TC20 Check whether Sorting Option displays as per descending order when clicked"
      | D | C | B | A |

		And  User click column header "Email"
		Then Validate list should be ascending order in Email column in Add Existing Users page "TC25 Check whether Sorting Option displays as per ascending order when clicked"
      | A | B | C | D |

		And  User click column header "Email"
    Then Validate list should be descending order in Email column in Add Existing Users page "TC26 Check whether Sorting Option displays as per descending order when clicked"
      | D | C | B | A |

		And  User click column header "Type"
		Then Validate list should be ascending order in Type column in Add Existing Users page "TC34 Check whether Sorting Option displays as per ascending order when clicked"
      | A | B | C | D |

		And  User click column header "Type"
    Then Validate list should be descending order in Type column in Add Existing Users page "TC35 Check whether Sorting Option displays as per ascending order when clicked"
      | D | C | B | A |

  @TC13 @TC14 @TC15 @TC16 @TC17
  Scenario: Checking another repository users shown in add existing user list page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "SAML Single Sign On" option under Portal Settings
		And  User open select profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click "Add User" button
    And  User click "Add Active Directory User" button
		And  Select the active directory domain
		And  Select AD user
		And  User click "Add Users" button
		And  User click "Users" in breadcrumbs
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group
    And  User click "Add Groups" button
    And  Sign out the user
		And  Login as "SAML User"
		And  Sign out the user
		And  Login as "Admin"
		And  User open "Test Repository2" Repository in Repositories page
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
		Then Add Existing Users page table should contain added user "test user"
		Then Add Existing Users page table should contain added user "Autotest user"
		Then Add Existing Users page table should contain added user "AutotestGroup"
		Then Add Existing Users page table should contain added user "kiran kumar"

  @TC44 @TC45 @TC46 @TC47 @TC48 @TC49 @TC50 @TC51
  Scenario: checking checkbox in add existing user list page

    When User open repository
    And  User click on burger menu
		And  User click on the "User and License Management" option under Portal Settings
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button
		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Repositories" option under Portal Settings
    And  User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Validate select all checkbox should be shown "TC44 Check whether  select all CheckBox is available in add existing user list page"
    Then Validate individual checkbox should be shown for users "TC45 Check whether individual CheckBox is available for users in the list"
    Then All user should be selected and unselected by using table header checkbox
		And  User performs browser action Refresh
    Then Validate user should be able to select individual user "TC48 Check whether users are selected when check box is selected"
		And  User performs browser action Refresh
		Then Validate user should be able to unselect individual user "TC49 Check whether users are unselected when check box is unselected"
		And  User performs browser action Refresh
		Then Validate selected user count option should be shown "TC50 Check whether No of selected user option is available"
    Then Validate selected user count should be properly shown "TC51 Check whether No of selected users are displayed properly when selected"

  @TC55 @TC62
  Scenario: Checking user group membership in add existing user list page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup1" into "Name *"
		And  Give Repository "Test Repository" access to group
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  User click "Create User Group" button
		And  User enter "testUserGroup3" into "Name *"
		And  Give Repository "Test Repository2" access to group
		And  User click "Save" button
		And  Note all associated Repositories
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
    And  User click "Add Existing Users" button
    Then Add Existing User page should contain User Group Membership dropdown "TC55 Check whether User Group Membership Dropdown box is available"
		Then User Group Membership dropdown should list the groups which is associated with repository "Test Repository"

  @TC63 @TC64 @TC66 @TC67 @TC68
  Scenario: Adding user to Repository from Add Existing Users Page

		When User click on burger menu
		And  User click on the "User Group Management" option under Portal Settings
		And  User click "Create User Group" button
		And  User enter "testUserGroup" into "Name *"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Access Control Profiles" option under Portal Settings
		And  User click "Create Profile" button
		And  User enter "Demo_ACP" into "Profile Name *"
		And  User open User Groups * dropdown
		And  User select from dropdown "testUserGroup"
		And  User open User Groups * dropdown
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "SAML Single Sign On" option under Portal Settings
		And  User open select profile dropdown
		And  User select from dropdown "Demo_ACP"
		And  User click "Save" button
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open repository
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials
		And  User click "Save" button
		And  User click "Add User" button
		And  User click "Add Active Directory User" button
		And  Select the active directory domain
		And  Select AD user
		And  User click "Add Users" button
		And  User click "Users" in breadcrumbs
		And  User click "Active Directory Groups" button
		And  User click "Add Group" button
		And  Select the active directory domain
		And  Select AD group
		And  User click "Add Groups" button
		And  Sign out the user
		And  Login as "SAML User"
		And  Sign out the user
		And  Login as "Admin"
		And  User open "Test Repository2" Repository in Repositories page
		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User click "Add Existing Users" button
    Then Validate add users button should be shown "TC63 Check whether Add User button is available"

		And  User select checkbox of "test user" in table
		And  User click "Add Users" button
		Then Users page table should contain added user "test user"

		And  User click "Add User" button
		And  User click "Add Existing Users" button
		And  User select checkbox of "Autotest user" in table
		And  User click "Add Users" button
		Then Users page table should contain added user "Autotest user"

		And  User click "Add User" button
		And  User click "Add Existing Users" button
		And  User select checkbox of "kiran kumar" in table
		And  User click "Add Users" button
		Then Users page table should contain added user "kiran kumar"

		And  User click "Add User" button
		And  User click "Add Existing Users" button
		And  User select checkbox of "AutotestGroup" in table
		And  User click "Add Users" button
		And  User click "Active Directory Groups" button
		Then Active Directory Groups page table should contain added user "AutotestGroup"