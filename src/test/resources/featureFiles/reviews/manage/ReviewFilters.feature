#Author: Kirankumar
Feature: Verifying Review Filters

	Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration

	@TC01 @TC02 @TC03 @TC04 @TC05 @TC06 @TC07
	Scenario: Validating Review listed based on Filter apply

		And  User click "Create Review" button
		And  User enter "ActiveReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "IncompleteReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "NotYetStartedReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "HoldReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "HoldReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  User click "Create Review" button
		And  User enter "ClosedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ClosedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  User click "Create Review" button
		And  User enter "ArchivedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should be listed

		And  User click "Filters (0)" button
		Then All Reviews option should be selected by default

		When User select "Include Archived Reviews" in the Reviews filter
		And  User click "Apply" button

		Then Review "ArchivedReview" should be listed
		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should be listed

		And  User click "Filters (0)" button
		When User unselect "Include Archived Reviews" in the Reviews filter
		When User select "Active" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should not be listed
		Then Review "NotYetStartedReview" should not be listed
		Then Review "HoldReview" should not be listed
		Then Review "ClosedReview" should not be listed

		And  User click "Filters (1)" button
		When User unselect "Active" in the Reviews filter
		When User select "Incomplete" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should not be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should not be listed
		Then Review "HoldReview" should not be listed
		Then Review "ClosedReview" should not be listed

		And  User click "Filters (1)" button
		When User unselect "Incomplete" in the Reviews filter
		When User select "Not yet started" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should not be listed
		Then Review "IncompleteReview" should not be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should not be listed
		Then Review "ClosedReview" should not be listed

		And  User click "Filters (1)" button
		When User unselect "Not yet started" in the Reviews filter
		When User select "Closed" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should not be listed
		Then Review "IncompleteReview" should not be listed
		Then Review "NotYetStartedReview" should not be listed
		Then Review "HoldReview" should not be listed
		Then Review "ClosedReview" should be listed

		And  User click "Filters (1)" button
		When User unselect "Closed" in the Reviews filter
		When User select "Hold" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should not be listed
		Then Review "IncompleteReview" should not be listed
		Then Review "NotYetStartedReview" should not be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should not be listed

	@TC08 @TC09
	Scenario: Validating filter options for Admin and NonAdmin users

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		Then User should see the following options in the Reviews filter
			| Active                   |
			| Incomplete               |
			| Not yet started          |
			| Closed                   |
			| Hold                     |
			| Include Archived Reviews |

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		Then User should see the following options in the Reviews filter
			| Active                   |
			| Incomplete               |
			| Not yet started          |
			| Closed                   |
			| Hold                     |
			| Include Archived Reviews |
			| All Reviews              |
			| My Reviews               |

	@TC10 @TC11
	Scenario: Check if the admin user can see all the reviews created in the repository

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed
		Then Review "Test" should be listed

		And  User click "Create Review" button
		And  User enter "MyReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Filters (0)" button
		When User select "My Reviews" in the Reviews filter
		And  User click "Apply" button
		Then Review "MyReview" should be listed
		Then Review "TestReview" should be listed
		Then Review "Test" should not be listed

	@TC12
	Scenario: Check if the non admin users are shown only the reviews in whcih they are contributors

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed
		Then Review "Test" should be listed

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed
		Then Review "Test" should not be listed

	@TC13 @TC14 @TC15 @TC16 @TC17 @TC18
	Scenario: Validating Review listed based on Filter apply

		And  User click "Create Review" button
		And  User enter "ActiveReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "IncompleteReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "NotYetStartedReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "HoldReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "HoldReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  User click "Create Review" button
		And  User enter "ClosedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ClosedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  User click "Create Review" button
		And  User enter "ArchivedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		And  User select "My Reviews" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should be listed

		And  User click "Filters (0)" button
		And  User select "My Reviews" in the Reviews filter
		And  User select "Active" in the Reviews filter
		And  User click "Apply" button
		Then Review "ActiveReview" should be listed

		And  User click "Filters (1)" button
		And  User select "My Reviews" in the Reviews filter
		And  User unselect "Active" in the Reviews filter
		And  User select "Incomplete" in the Reviews filter
		And  User click "Apply" button
		Then Review "IncompleteReview" should be listed

		And  User click "Filters (1)" button
		And  User select "My Reviews" in the Reviews filter
		And  User unselect "Incomplete" in the Reviews filter
		And  User select "Not yet started" in the Reviews filter
		And  User click "Apply" button
		Then Review "NotYetStartedReview" should be listed

		And  User click "Filters (1)" button
		And  User select "My Reviews" in the Reviews filter
		And  User unselect "Not yet started" in the Reviews filter
		And  User select "Closed" in the Reviews filter
		And  User click "Apply" button
		Then Review "ClosedReview" should be listed

		And  User click "Filters (1)" button
		And  User select "My Reviews" in the Reviews filter
		And  User unselect "Closed" in the Reviews filter
		And  User select "Hold" in the Reviews filter
		And  User click "Apply" button
		Then Review "HoldReview" should be listed

		And  User click "Filters (1)" button
		And  User select "My Reviews" in the Reviews filter
		And  User unselect "Hold" in the Reviews filter
		And  User select "Include Archived Reviews" in the Reviews filter
		And  User click "Apply" button
		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should be listed
		Then Review "ArchivedReview" should be listed

	@TC19 @TC20 @TC21 @TC22 @TC23
	Scenario: Validating Review listed based on Filter apply

		And  User click "Create Review" button
		And  User enter "ActiveReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "IncompleteReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "NotYetStartedReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "HoldReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "HoldReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  User click "Create Review" button
		And  User enter "ClosedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ClosedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  User click "Create Review" button
		And  User enter "ArchivedReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button
		And  User click "Change Status" button
		And  User selects the following review "ArchivedReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		And  User select "My Reviews" in the Reviews filter
		And  User select "Include Archived Reviews" in the Reviews filter
		And  User click "Apply" button

		Then Review "ActiveReview" should be listed
		Then Review "IncompleteReview" should be listed
		Then Review "NotYetStartedReview" should be listed
		Then Review "HoldReview" should be listed
		Then Review "ClosedReview" should be listed
		Then Review "ArchivedReview" should be listed

		And  User click "Filters (0)" button
		And  User select "Active" in the Reviews filter
		And  User click "Apply" button
		Then Review "ActiveReview" should be listed
		Then Review "ArchivedReview" should be listed

		And  User click "Filters (1)" button
		And  User unselect "Active" in the Reviews filter
		And  User select "Incomplete" in the Reviews filter
		And  User click "Apply" button
		Then Review "IncompleteReview" should be listed
		Then Review "ArchivedReview" should be listed

		And  User click "Filters (1)" button
		And  User unselect "Incomplete" in the Reviews filter
		And  User select "Not yet started" in the Reviews filter
		And  User click "Apply" button
		Then Review "NotYetStartedReview" should be listed
		Then Review "ArchivedReview" should be listed

		And  User click "Filters (1)" button
		And  User unselect "Not yet started" in the Reviews filter
		And  User select "Closed" in the Reviews filter
		And  User click "Apply" button
		Then Review "ClosedReview" should be listed
		Then Review "ArchivedReview" should be listed

		And  User click "Filters (1)" button
		And  User unselect "Closed" in the Reviews filter
		And  User select "Hold" in the Reviews filter
		And  User click "Apply" button
		Then Review "HoldReview" should be listed
		Then Review "ArchivedReview" should be listed
