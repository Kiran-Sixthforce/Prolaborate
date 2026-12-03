#Author: Saravanan

Feature: Review List widget Scenarios

  Background:
    Given Login as "Admin"

  @TC01
  Scenario: TC01 Check if the active review is listed in the widget

    When User open repository
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Note the reviews list
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  Enter the widget title "Widget1"
    And  User click on "Actions" widget
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    Then Reviews list widget should shown all reviews

  @TC02
  Scenario: TC02 Check if the widget shows reviews only when the logged in user is part of that active review

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  User click "Save" button
    And  User click on burger menu
    And  User click on the "Reviews" option under Repository Configuration
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  User create one review with added user
    And  Note the reviews list
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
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
    And  User click "Reviews" button in the Actions widget
    Then Widgets should shown the reviews who is part of the review "TestReview"

  @TC12
  Scenario: TC12 Check if the Reviewer is shown number of days left when review end date is not reached

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  Select User Group Membership "Administrators"
    And  Select Default Dashboard "Prolaborate - Start Here"
    And  User click "Save" button
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User add contributor "test user"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Open review "TestReview"
    And  Note the reviews start and end date
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Reviews" button in the Actions widget
    Then Review "TestReview" should be shown proper number of days left in widget

  @TC13
  Scenario: TC13 Check if the Approver is shown number of days to start when the Approval is not yet started

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click "Add User" button
    And  User enter the user credentials
    And  Select User Group Membership "Administrators"
    And  Select Default Dashboard "Prolaborate - Start Here"
    And  User click "Save" button
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User add contributor "test user"
    And  User select role "Approver" for contributor "test user"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Open review "TestReview"
    And  Note the reviews start and end date
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User enter "testDashboard" into "Name *"
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User click "Save" button
    And  Sign out the user
    And  Login as "testuser@mail.com"
    And  Set password to the user
    And  User click "Skip for now" link
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User open "testDashboard" from the "Dashboards" table
    And  User click "Reviews" button in the Actions widget
    Then Review "TestReview" should be shown proper number of days left in widget

  @TC14
  Scenario: TC14 Check if the open discussion count alone shown in the widget

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Open review "TestReview"
    And  User click "Discuss (0)" button
    And  User create Low priority discussion with text "Test Discussion1 of TestReview"
    And  User create Low priority discussion with text "Test Discussion2 of TestReview"
    And  User close the discussion "Test Discussion2 of TestReview" for item "TestReview"

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    Then Open discussion count should be shown in review list widget for the review "TestReview"

  @TC15
  Scenario: TC15 Check if the review progress bar shows the 0% when no items are Approved/reviewed

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User select role "Approver" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "0" for the review "TestReview"

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "0" for the review "TestReview"


  @TC16
  Scenario: TC16 Check if the Review progress bar shows 100% when all items are reviewed/Approved

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User select role "Approver" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Open review "TestReview"
    And  User click "Mark All as Approved" button

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "100" for the review "TestReview"

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Reviews" button in the Actions widget
    And  User open review "TestReview" in the Actions widget
    And  User click "Mark All as Reviewed" button
    And  User click "Test Repository" in breadcrumbs
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "100" for the review "TestReview"

  @TC17
  Scenario: TC17 Check if the progress bar shows exact percentage when few items alone reviewed/Approved

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Charts1"
    And  User click "Next" button
    And  User add contributor "Registered User"
    And  User select role "Approver" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  Open review "TestReview"
    And  Approve artifact "Module1"
    And  Approve artifact "Package1"

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "40" for the review "TestReview"

    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
    And  User click Edit on action column of "Registered User" User
    And  Select Default Dashboard "testDashboard"
    And  User click "Save" button

    And  Sign out the user
    And  Login as "registereduser@mail.com"
    And  User click "Reviews" button in the Actions widget
    And  User open review "TestReview" in the Actions widget
    And  Review artifact "ProlTask1"
    And  User click "Test Repository" in breadcrumbs
    And  User click "Reviews" button in the Actions widget
    Then Review progress bar should show "20" for the review "TestReview"

  @TC18 @TC19
  Scenario: TC18 Check if the user can navigate to the review from this widget TC19 Check if the moderator of review shown the status of the Reviewer and Contributor

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "2 Days From Now"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Charts1"
    And  User click "Next" button
    And  User add contributor "Admin User"
    And  User add contributor "Registered User"
    And  User select role "Approver" for contributor "Registered User"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    And  User open review "TestReview" in the Actions widget
    Then User should be navigate to the "TestReview | Prolaborate" page
    Then User validates Status of "Contributors" table in Review Stats page
      | Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
      | Admin User      | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |
      | Registered User | Approver | In Progress | 0                | 0                  | 0           | 0        | 0        |

  @TC20
  Scenario: TC20 Check if the Reviewer-moderator of review is shown expected status

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User select role "Reviewer" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button
    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    And  User open review "TestReview" in the Actions widget
    And  User click "Stats" tab in Review Details
    Then User validates Status of "Contributors" table in Review Stats page
      | Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
      | Super Admin     | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |

  @TC21
  Scenario: TC21 Check if the Approver-moderator of review is shown expected status

    When User open repository
    And  User click top menu "Reviews"
    And  User click "Create Review" button
    And  User enter "TestReview" into "Review Name *"
    And  Select a To Date "Tomorrow"
    And  User click "Next" button
    And  User expand the "Enterprise Architecture Model"
    And  Select artifact in repository browser "Local test package"
    And  User click "Next" button
    And  User select role "Approver" for contributor "Super Admin"
    And  User click "Add New Review" button
    And  User click "Open Reviews List" button

    And  User click on burger menu
    And  User click on the "Dashboards" option under Repository Configuration
    And  User click "Create Dashboard" button
    And  User click "Create New" button
    And  User click "Add Widget" icon
    And  User click "Add New" button
    And  User click on "Actions" widget
    And  User enter "testDashboard" into "Name *"
    And  User click "Save" button
    And  User click "Reviews" button in the Actions widget
    And  User open review "TestReview" in the Actions widget
    And  User click "Stats" tab in Review Details
    Then User validates Status of "Contributors" table in Review Stats page
      | Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
      | Super Admin     | Approver | In Progress | 0                | 0                  | 0           | 0        | 0        |


