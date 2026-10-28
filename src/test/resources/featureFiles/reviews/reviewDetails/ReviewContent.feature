#Author: Kirankumar
Feature: Verifying Review Content Scenarios

	Background:
		Given Login as "Admin"
		When  User open "Test Repository" Repository in Repositories page
		And   User click on burger menu
		And   User click on the "Reviews" option under Repository Configuration

	@TC01
	Scenario: Check if all review content appears when the diagrams are added in the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "All Review Contents" tab should be displayed in Review Details
		Then All Review Contents tab should be selected by default
		Then "Diagrams" tab should be displayed in Review Details
		Then All diagrams added to the review should be displayed
		Then Each diagram should display its name and diagram type
			| diagramNames | diagramTypes     |
			| Diagram1     | Logical Diagram  |
			| Diagram2     | Activity Diagram |
			| Diagram3     | Activity Diagram |
		Then Diagrams count should match the actual number of diagrams added to the review
		Then "Items" tab should be displayed in Review Details
		Then Items count should match the actual number of items included in the review
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
			| Diagram2     |
			| Diagram3     |
		Then Displayed items should belong to the selected review
			| itemNames       |
			| element1        |
			| element2        |
			| element3        |
			| element4        |
			| ElementPackage  |
			| Package Diagram |
			| DiagramPackage  |
			| Diagram3        |
			| Diagram2        |
			| Diagram1        |

	@TC02
	Scenario: Check if all review content tab not shown when the diagrams are not added in review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "All Review Contents" tab should not be displayed in Review Details

	@TC03 @TC04
	Scenario: Validating count of Diagram and items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Diagrams count should match in tab label "3"
		Then Items count should match in tab label "10"

	@TC06
	Scenario: Check if the chart appears with legends Completed and InProgress when the review is active

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "2 Days From Now"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		Then Review Completion Status card should contain progress and Completed legend labels
		Then Approval Completion Status card should contain progress and Completed legend labels

	@TC07 @TC08 @TC09 @TC10 @TC12
	Scenario: Check if the chart appears with legends Completed and InProgress when the review is active

		And  User click on burger menu
		And  User click on the "Users" option under Repository Configuration
		And  User click "Add User" button
		And  User enter the user credentials userNo 1
		And  User click "Save" button

		And  User click "Add User" button
		And  User enter the user credentials userNo 2
		And  User click "Save" button

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User add contributor "test user1"
		And  User add contributor "test user2"
		And  User select role "Approver" for contributor "test user1"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then InProgress count should be "1" in Review Completion Status Chart
		Then Completed count should be "1" in Review Completion Status Chart

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "TestReview"
		And  User click "Mark All as Approved" button

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then InProgress count should be "1" in Approval Completion Status Chart
		Then Completed count should be "1" in Approval Completion Status Chart

		Then Completed legend hover should highlight its chart segment in Review Completion Status card
		Then In Progress legend hover should highlight its chart segment in Review Completion Status card

		And  In progress chart section click in Review Completion Status
		Then Contributors should be shown in modal dialog with header "Review Reviewers - InProgress"
			| test user2 |

		And  User click "Admin User" button
		Then User should be navigate to the "My Profile | Prolaborate" page

	@TC13
	Scenario: Check if all the items are Approved when click on Mark all as Approved

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then All review items should not be marked as approved or reviewed
		And  User click "Mark All as Approved" button
		Then All review items should be marked as approved or reviewed
		And  User clicks on review action dropdown
		And  User click "Not Approved/Rejected" button
		Then All review items should not be marked as approved or reviewed

	@TC23
	Scenario: Check if the Approver can't Approver/Reject the artifacts when the review is closed

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC24
	Scenario: Check if the Approver can't Approve/Reject the artifacts when the review is On-Hold

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC25
	Scenario: Check if the Approver can't Approve/Reject the artifacts when the review is Not-Yet started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC26
	Scenario: Check if the Approver can't review the artifacts when the review is Archived

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		And  User select from dropdown "Include Archived Reviews"
		And  User click "Apply" button
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC27
	Scenario: Check if all the level artifacts get Approved/Rejected when the parent package is Approved/Rejected

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  Approve artifact "ElementPackage"
		And  User expand review item "ElementPackage"
		And  User expand review item "element2"
		Then All review items should be marked as approved or reviewed
		And  Reject artifact "ElementPackage"
		Then All review items should be rejected

	@TC30
	Scenario: Check if the diagrams marked as Approved/Rejected from item tab are visible in diagram info view with same status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  Approve artifact "Diagram1"
		And  User click review item "Diagram1" in "All Review Contents" tab
		Then Approve action should be displayed successfully in Item Info page

	@TC31
	Scenario: Check if the diagrams marked as Approved from the diagram info view is visible in items tab with the same status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click review item "Diagram1" in "All Review Contents" tab
		And  User click "Approve" button
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review item "Diagram1" should be Approved

	@TC32
	Scenario: Check if all the items are rejected  when click on Mark all as rejected

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Mark All as Rejected" button
		Then All review items should be rejected

	@TC33
	Scenario: Check if the reviewer role is changed to Approver, the actions also updated in th review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button
		Then PB Alert message "You have reviewed all items successfully" should be displayed

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Update Review" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "Mark All as Approved" button should be visible

	@TC34 @TC35 @TC36 @TC38
	Scenario: Validating Review Diagrams Author Filter

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "Charts1"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		And  User click "Diagrams" tab in Review Details
		And  User open Review Diagrams Author dropdown
		Then Dropdown should shown "Suresh J,Test Test,HP"
		And  User select from dropdown "Test Test"
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
		And  User select from dropdown "HP"
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
			| Package1     |
		And  User clear Review Diagrams Author dropdown
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
			| Diagram2     |
			| Diagram3     |
			| Package1     |

	@TC39 @TC40 @TC42
	Scenario: Validating Review Diagrams Types Filter

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "Charts1"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		And  User click "Diagrams" tab in Review Details
		And  User open Review Diagrams Types dropdown
		Then Dropdown should shown "UML::Activity,Prolaborate::Prolaborate,UML::Logical"
		And  User select from dropdown "UML::Logical"
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
		And  User select from dropdown "Prolaborate::Prolaborate"
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
			| Package1     |
		And  User clear Review Diagrams Types dropdown
		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram1     |
			| Diagram2     |
			| Diagram3     |
			| Package1     |

	@TC43 @TC44
	Scenario: Validating combination of Author and Type filter

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "Charts1"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		And  User click "Diagrams" tab in Review Details

		And  User open Review Diagrams Author dropdown
		And  User select from dropdown "Test Test"
		And  User select from dropdown "Suresh J"

		And  User open Review Diagrams Types dropdown
		And  User select from dropdown "UML::Activity"

		Then Displayed diagrams should belong to the selected review
			| diagramNames |
			| Diagram2     |
			| Diagram3     |

		And  User clear Review Diagrams Types dropdown
		And  User select from dropdown "Prolaborate::Prolaborate"
		Then Review Details page should display no data message "No matches found! Please try searching again."

	@TC45
	Scenario: Check if the Diagrams Tab visible only when the diagrams are added in review

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Create Review" button
		And  User enter "TestReview2" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Open review "TestReview1"
		Then "Diagrams" tab should be displayed in Review Details

		And  User click top menu "Reviews"
		And  Open review "TestReview2"
		Then "Diagrams" tab should not be displayed in Review Details

	@TC47 @TC48
	Scenario: Validating Diagram Type and Author

		And  User click "Create Review" button
		And  User enter "TestReview1" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Diagrams" tab in Review Details
		Then Each diagram should display its name and diagram type
			| diagramNames | diagramTypes     |
			| Diagram1     | Logical Diagram  |
			| Diagram2     | Activity Diagram |
			| Diagram3     | Activity Diagram |
		Then Each diagram should display its Author
			| diagramNames | diagramAuthor |
			| Diagram1     | Test Test     |
			| Diagram2     | Suresh J      |
			| Diagram3     | Suresh J      |

	@TC50 @TC51 @TC52
	Scenario: Validating Diagram navigating to diagram view page

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Diagrams" tab in Review Details
		And  User click "Open Diagram" on the "Diagram1" Diagram toolbar in Review Diagrams Tab
		Then User should be navigate to the "Artifacts - Diagram1 | Prolaborate" page

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Diagrams" tab in Review Details
		And  User click review item "Diagram1" in "Diagrams" tab
		Then "Approve" button should be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Diagrams" tab in Review Details
		And  User click review item "Diagram1" in "Diagrams" tab
		Then "Review" button should be visible

	@TC54
	Scenario: Check if the user can navigate to the diagram page from diagram info view

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Diagrams" tab in Review Details
		And  User click review item "Diagram1" in "Diagrams" tab
		Then User should be navigate to the "Artifacts - Diagram1 | Prolaborate" page

	@TC60 @TC61 @TC62
	Scenario: Check if the LoadMore option disappears once all the diagrams are loaded

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  Select artifact in repository browser "Hyperlinks"
		And  Select artifact in repository browser "Application Domains"
		And  Select artifact in repository browser "Charts1"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Diagrams" tab in Review Details
		Then Load More option should be disappeared once all loaded
		Then Diagrams count should match the actual number of diagrams added to the review

	@TC63 @TC64 @TC65 @TC66 @TC67 @TC68 @TC75
	Scenario: Validating Filter By Status Dropdown On Item tab on Contributor

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "Items" tab should be displayed in Review Details
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram1"
		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram1  |
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| Diagram2       |
			| Diagram3       |
			| DiagramPackage |

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "Items" tab should be displayed in Review Details
		And  User click "Items" tab in Review Details
		And  Approve artifact "Diagram1"
		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram1  |
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| Diagram2       |
			| Diagram3       |
			| DiagramPackage |

	@TC69 @TC70 @TC71 @TC72 @TC73 @TC74 @TC77 @TC78 @TC79
	Scenario: Validating Review Items Types Filter

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		Then Displayed items should belong to the selected review
			| itemNames       |
			| element1        |
			| element2        |
			| element3        |
			| element4        |
			| ElementPackage  |
			| Package Diagram |
			| DiagramPackage  |
			| Diagram3        |
			| Diagram2        |
			| Diagram1        |
		And  User open Review Items Stereotype dropdown
		Then Dropdown should shown "UML::Activity,UML::Logical,BPMN::Activity,BPMN1.1::Activity,BPMN2.0::Activity,BPMN::BusinessProcess,BPMN1.1::BusinessProcess,BPMN2.0::BusinessProcess,ArchiMate3::ArchiMate_ApplicationComponent,UML::UMLDiagram,UML::Package"
		And  User select from dropdown "UML::Logical"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram1  |
		And  User clear Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element3  |
		And  User clear Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| ElementPackage |
			| DiagramPackage |

	@TC80 @TC81 @TC82
	Scenario: Validating Navigating to info page from Items tab

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click review item "Diagram1" in "Items" tab

		Then User should be navigate to the "Artifacts - Diagram1 | Prolaborate" page

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click review item "Diagram1" in "Items" tab
		Then "Approve" button should be visible

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click review item "Diagram1" in "Items" tab
		Then "Review" button should be visible

	@TC89 @TC90
	Scenario: Validating Open to Attributes Tab from Items tab

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details

		And  User click review item "element1" in "Items" tab
		Then Properties panel should be open "element1"

		And  User click review item "DiagramPackage" in "Items" tab
		Then Properties panel should be open "DiagramPackage"

	@TC91 @TC92 @TC93
	Scenario: Validating items Description in Items tab

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details

		Then Each items should display its descriptions
			| itemNames       | itemDescription      |
			| Diagram1        | Diagram1 Notes       |
			| Diagram2        | Diagram2 Notes       |
			| Diagram3        | Diagram3 Notes       |
			| element1        | element1 Notes       |
			| element2        | element2 Notes       |
			| element3        | element3 Notes       |
			| element4        | element4 Notes       |
			| ElementPackage  |                      |
			| Package Diagram |                      |
			| DiagramPackage  | DiagramPackage Notes |

	@TC94 @TC95 @TC96 @TC97
	Scenario: Validating items long Description in Items tab

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Charts5"
		And  Select artifact in repository browser "Module1"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		Then Items should display its descriptions
			| itemNames | itemDescription                                                                                                                                                                                                                        |
			| Module1   | Accuracy query microservice cache sprint debug dependency firewall prediction the microservice shard functional exception. Abstraction repository token logging fullstack merge authentication. Firewall from webhook the shard sprint |
		And  User click Show More option for item "Module1"
		Then Items should display its descriptions
			| itemNames | itemDescription                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
			| Module1   | Accuracy query microservice cache sprint debug dependency firewall prediction the microservice shard functional exception. Abstraction repository token logging fullstack merge authentication. Firewall from webhook the shard sprint module middleware dependency GraphQL memory neural-network. Of debug of recursion authentication. Session stack heap latency streaming thread monitoring interpreter database interpreter iteration gradient object-oriented. |
		And  User click Show Less option for item "Module1"
		Then Items should display its descriptions
			| itemNames | itemDescription                                                                                                                                                                                                                        |
			| Module1   | Accuracy query microservice cache sprint debug dependency firewall prediction the microservice shard functional exception. Abstraction repository token logging fullstack merge authentication. Firewall from webhook the shard sprint |

	@TC98 @TC99 @TC100 @TC102 @TC103
	Scenario: Validating Items tab Tree and List view

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details

		Then Tree view should be selected by default
		Then Following packages should display their child items in tree view
			| packageName    | expectedChildren                                    |
			| DiagramPackage | Diagram2;Diagram3;Diagram1                          |
			| ElementPackage | element2;element3;element1;element4;Package Diagram |

		When User click list view option in Review Items tab
		Then Displayed items should belong to the selected review
			| itemNames      |
			| element1       |
			| element2       |
			| element3       |
			| element4       |
			| ElementPackage |
			| DiagramPackage |
			| Diagram3       |
			| Diagram2       |
			| Diagram1       |
		Then Load More option should be disappeared once all loaded
		Then Displayed items should belong to the selected review
			| itemNames       |
			| element1        |
			| element2        |
			| element3        |
			| element4        |
			| ElementPackage  |
			| DiagramPackage  |
			| Diagram3        |
			| Diagram2        |
			| Diagram1        |
			| Package Diagram |

	@TC104 @TC105
	Scenario: Validating Items tab discussions option

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		Then Discussions create page should be displayed

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		Then User should see discussion "Test Discussion of Diagram1" for item "Diagram1"

	@TC107 @TC108
	Scenario: Check if all the items are reviewed when click on Mark all as Reviewed

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then All review items should not be marked as approved or reviewed
		And  User click "Mark All as Reviewed" button
		Then All review items should be marked as approved or reviewed
		And  User clicks on review action dropdown
		And  User click "Mark All as Not Reviewed" button
		Then All review items should not be marked as approved or reviewed

	@TC109
	Scenario: Check if the reviewer can't review the artifacts when the review is closed

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC110
	Scenario: Check if the reviewer can't review the artifacts when the review is On-Hold

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC111
	Scenario: Check if the reviewer can't review the artifacts when the review is Not-Yet started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC112
	Scenario: Check if the reviewer can't review the artifacts when the review is Archived

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  User click "Filters (0)" button
		And  User select from dropdown "Include Archived Reviews"
		And  User click "Apply" button
		And  Open review "TestReview"
		Then Review action dropdown button should not be visible

	@TC114 @TC115
	Scenario: Check if all the level artifacts get reviewed when the parent package is reviewed

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User Checked select all levels
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  Review artifact "ElementPackage"
		And  User expand review item "ElementPackage"
		And  User expand review item "element2"
		Then All review items should be marked as approved or reviewed
		And  User click "Mark All as Reviewed" button
		Then All review items should be marked as approved or reviewed
		And  NotReview artifact "ElementPackage"
		Then All review items should not be marked as approved or reviewed

	@TC116
	Scenario: Check if the diagrams marked as reviewed from item tab are visible in diagram info view with same status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram1"
		And  User click review item "Diagram1" in "Items" tab
		Then Review action should be displayed successfully in Item Info page

	@TC117
	Scenario: Check if the diagrams marked as reviewed from the diagram info view is visible in items tab with the same status

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click review item "Diagram1" in "Items" tab
		And  User click "Review" button
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		Then Review item "Diagram1" should be Reviewed

	@TC118
	Scenario: Check if the Approver role is changed to reviewer, the actions also updated in the  review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Mark All as Approved" button
		Then PB Alert message "You have approved all items successfully" should be displayed

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Admin User"
		And  User click "Update Review" button

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then "Mark All as Reviewed" button should be visible

	@TC120
	Scenario: Check if the No Result message is shown in the widget when there is no discussion created on Review item

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Status of Review Discussions chart should shown No Discussion message

	@TC121 @TC122 @TC123
	Scenario: Validating Open Discussions

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Stats" tab in Review Details
		Then Status of Review Discussions chart should appeared
		Then Open Discussions count should be "1" in Status of Review Discussions chart
		And  Open chart section click in Status of Review Discussions
		Then User should see discussion "Test Discussion of Diagram1" for item "Diagram1"

	@TC124 @TC125
	Scenario: Validating Close Discussions

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Open"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Close"
		And  User close the discussion "Test Discussion of Diagram1 Close" for item "Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Stats" tab in Review Details
		Then Open Discussions count should be "1" in Status of Review Discussions chart
		Then Closed Discussions count should be "1" in Status of Review Discussions chart
		And  Open chart section click in Status of Review Discussions
		Then User should see discussion "Test Discussion of Diagram1 Open" for item "Diagram1"
		And  Close chart section click in Status of Review Discussions
		Then User should see discussion "Test Discussion of Diagram1 Close" for item "Diagram1"

	@TC127
	Scenario: Validating Open and Close chart section highlighting

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Open"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Close"
		And  User close the discussion "Test Discussion of Diagram1 Close" for item "Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Stats" tab in Review Details

		Then Open legend hover should highlight its chart segment in Status of Review Discussions
		Then Closed legend hover should highlight its chart segment in Status of Review Discussions

	@TC128 @TC129 @TC130 @TC131 @TC132 @TC133
	Scenario: Validating Low, High, Medium Priority Discussions

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Low"
		And  User create Medium priority discussion with text "Test Discussion of Diagram1 Medium"
		And  User create High priority discussion with text "Test Discussion of Diagram1 High"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Stats" tab in Review Details
		Then Low Discussions count should be "1" in Priority of Review Discussions
		Then Medium Discussions count should be "1" in Priority of Review Discussions
		Then High Discussions count should be "1" in Priority of Review Discussions

		Then Low legend hover should highlight its chart segment in Priority of Review Discussions
		Then High legend hover should highlight its chart segment in Priority of Review Discussions
		Then Medium legend hover should highlight its chart segment in Priority of Review Discussions

		And  Low Priority chart section click in Priority Review Discussions
		Then User should see discussion "Test Discussion of Diagram1 Low" for item "Diagram1"
		And  Medium Priority chart section click in Priority Review Discussions
		Then User should see discussion "Test Discussion of Diagram1 Medium" for item "Diagram1"
		And  High Priority chart section click in Priority Review Discussions
		Then User should see discussion "Test Discussion of Diagram1 High" for item "Diagram1"

	@TC134 @TC135
	Scenario: Validating combination of Approved and Package filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "Diagram1"
		And  Approve artifact "DiagramPackage"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| DiagramPackage |

	@TC136 @TC137
	Scenario: Validating combination of Not Approved and Package filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Approve artifact "DiagramPackage"

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| ElementPackage |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "ElementPackage"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC138 @TC139
	Scenario: Validating combination of Rejected and Package filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Reject artifact "Diagram1"
		And  Reject artifact "DiagramPackage"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| DiagramPackage |

	@TC140 @TC141
	Scenario: Validating combination of Approved and Element filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "element3"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element3  |

	@TC142 @TC143
	Scenario: Validating combination of Approved and Diagram filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "Diagram2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Approved"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram2  |

	@TC144 @TC145
	Scenario: Validating combination of Rejected and Element filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Reject artifact "element3"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element3  |

	@TC146 @TC147
	Scenario: Validating combination of Rejected and Diagram filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Reject artifact "Diagram2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Rejected"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram2  |

	@TC148 @TC149
	Scenario: Validating combination of Not Approved and Element filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element2  |
			| element3  |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "element3"
		And  Approve artifact "element2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC150 @TC151
	Scenario: Validating combination of Not Approved and Diagram filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  Approve artifact "Diagram2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram3  |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Approve artifact "Diagram3"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Approved/Rejected"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC152 @TC153
	Scenario: Validating combination of Reviewed and Package filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram1"
		And  Review artifact "DiagramPackage"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| DiagramPackage |

	@TC154 @TC155
	Scenario: Validating combination of Reviewed and Element filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "element3"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element3  |

	@TC156 @TC157
	Scenario: Validating combination of Reviewed and Diagram filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram2  |

	@TC158 @TC159
	Scenario: Validating combination of Not Reviewed and Element filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames |
			| element2  |
			| element3  |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "element3"
		And  Review artifact "element2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "BPMN::Activity"
		And  User select from dropdown "BPMN2.0::BusinessProcess"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC160 @TC161
	Scenario: Validating combination of Not Reviewed and Diagram filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details

		And  Review artifact "Diagram2"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames |
			| Diagram3  |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram3"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Activity"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC162 @TC163
	Scenario: Validating combination of Not Reviewed and Package filter in Items Section

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Review artifact "DiagramPackage"

		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Displayed items should belong to the selected review
			| itemNames      |
			| ElementPackage |

		And  User performs browser action Refresh
		And  User click "Items" tab in Review Details
		And  Review artifact "ElementPackage"
		And  User open Review Items Stereotype dropdown
		And  User select from dropdown "UML::Package"
		And  User open Review Items Status dropdown
		And  User select from dropdown "Not Yet Reviewed"
		Then Review Details page should display no data message "No match found! Please try searching again"

	@TC164
	Scenario: Check if the no of days to start count is shown correctly when the review start date is not reached

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "1 Day To Start"

	@TC165
	Scenario: Check if the No of days to start count is shown correctly when the approver process starts separately

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "2 Days From Now"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Approver" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "2 Days To Start"

	@TC166 @TC171 @TC173
	Scenario: Check if the No of days left count is shown correctly when the review is started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "2 Days left"
		And  User click top menu "Reviews"

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Closed" button

		And  Open review "TestReview"
		Then Review Days count should not be displayed

		And  User click top menu "Reviews"

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as Archived" button

		And  User click "Filters (0)" button
		And  User select from dropdown "Include Archived Reviews"
		And  User click "Apply" button

		And  Open review "TestReview"
		Then Review Days count should not be displayed

	@TC174
	Scenario: Check if the days count is not shown for the On Hold review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "2 Days left"
		And  User click top menu "Reviews"

		And  User click "Change Status" button
		And  User selects the following review "TestReview"
		And  User click "Change Status" button
		And  User click "Set as On Hold" button

		And  Open review "TestReview"
		Then Review Days count should not be displayed

	@TC178 @TC180
	Scenario: Check if the no days left count is shown correct to the reviewer on review end day

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "1 Day left"

	@TC179
	Scenario: Check if the no days left count is shown correctly to the Approver on end day

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "Today"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Approver" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then Review Days count should be displayed "1 Day left"

	@TC181
	Scenario: Check if the days left count for contributor with Reviewer and Moderator role is shown based on the Review end date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Days count should be displayed "2 Days left"

	@TC182
	Scenario: Check if the days left count for contributor with Approver and Moderator role is shown based on the Approve end date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "Today"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Days count should be displayed "3 Days left"

	@TC183
	Scenario: Check if the No of days to start count for contributor with Approver and Moderator role is shown based on the Approve start date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "1 Days From Now"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Days count should be displayed "1 Day To Start"

	@TC184
	Scenario: Check if the Moderator has edit option to the review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User mark contributor "Admin User" as Moderator
		And  User mark contributor "Registered User" as Moderator
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User clicks on review action dropdown
		Then Dropdown should contain "Edit Review"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User clicks on review action dropdown
		Then Dropdown should contain "Edit Review"

	@TC185 @TC186 @TC187 @TC188 @TC189
	Scenario: Status of Review Items in Stats For Moderator

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Review artifact "DiagramPackage"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Approve artifact "DiagramPackage"
		And  Reject artifact "ElementPackage"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 1           | 1        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 1        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  NotReview artifact "DiagramPackage"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Reject artifact "DiagramPackage"
		And  Approve artifact "ElementPackage"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 1        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 1        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

	@TC191
	Scenario: Check if the moderator can create discussion on review items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click list view option in Review Items tab
		And  User click Discussion icon for item "Diagram1"
		Then Discussions create page should be displayed
		And  User create Low priority discussion with text "Test Discussion of Diagram1"
		Then User should see discussion "Test Discussion of Diagram1" for item "Diagram1"

	@TC192 @TC190
	Scenario: Check if the moderator is shown both Reviewer and Approver timeline

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "2 Days From Now"
		And  Select a ApprovalEnd Date "3 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User select role "Reviewer" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		Then Review Completion Status widget should displayed
		Then Approval Completion Status widget should displayed

	@TC193 @TC194
	Scenario: Check if the invite Approver option appears to the Approver when the Invite Contributors option is enabled

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Approver" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Approvers" button
		Then Invite Approver dialog should be displayed

	@TC197
	Scenario: Check if the invite Approver shows proper message when the mailer is not enabled

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Approver" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And   User click on burger menu
		And   User click on the "Mailer Configuration" option under Portal Settings
		And  User Disable MailerConfiguration
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Approvers" button
		Then PB Alert message "To invite a user to the Review and get feedback, please configure Mailer" should be displayed

	@TC200 @TC202 @TC203
	Scenario: Validating email notification sent to the invited Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Approvers" button
		And  Invite user via email
		Then Email notification should be received for "test@prolaborate.local" with the following details:
			| Subject | You are invited to review "TestReview" |
		And  Sign out the user
		And  Get the invite link from mail
		Then User should see "Prolaborate Registration" Modal dialog window
		Then "Skip" button should be visible

	@TC204
	Scenario: Check if the Approver can invite multiple approvers at a time

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Approvers" button
		And  User enter invite email "testuser1@mail.com"
		And  User do keyboard action "ENTER"
		And  User enter invite email "testuser2@mail.com"
		And  User do keyboard action "ENTER"
		And  User click "Invite & Add as Approver" button
		Then Email notification should be received for "testuser1@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |
		Then Email notification should be received for "testuser2@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |

	@TC208 @TC209 @TC210 @TC211
	Scenario: Validating Timeline Date label in Review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "1 Days From Now"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		Then User validates review date ranges for Moderator view
			| Type     | Start Date      | End Date        |
			| Approver | 1 Days From Now | 2 Days From Now |
			| Reviewer | Today           | Today           |

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then User validates review date ranges for Reviewer view
			| Type   | Start Date | End Date |
			| Review | Today      | Today    |

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then User validates review date ranges for Reviewer view
			| Type   | Start Date      | End Date        |
			| Review | 1 Days From Now | 2 Days From Now |

	@TC212 @TC213 @TC214 @TC215 @TC216 @TC217 @TC218 @TC219 @TC220 @TC221
	Scenario: Validating Reviewer Summary

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Review artifact "Diagram1"
		And  Review artifact "Diagram2"
		And  User click "Summary" button
		Then User validates Summary popup with following details
			| Tab      | Days Left   | Status      | Completion | Progress | Reviewed | Not Yet Reviewed | Open | Closed | My Discussions |
			| Reviewer | 2 Days left | In Progress | 50.00%     | 50.00    | 2/4      | 2/4              | 1/1  | 0/1    | 0/1            |
		And  User click "Summary" button
		And  NotReview artifact "Diagram2"
		And  User click "Summary" button
		Then User validates Summary popup with following details
			| Tab      | Days Left   | Status      | Completion | Progress | Reviewed | Not Yet Reviewed | Open | Closed | My Discussions |
			| Reviewer | 2 Days left | In Progress | 25.00%     | 25.00    | 1/4      | 3/4              | 1/1  | 0/1    | 0/1            |
		And  User click "Summary" button
		And  User click "Mark All as Reviewed" button
		And  User click "Summary" button
		Then User validates Summary popup with following details
			| Tab      | Days Left   | Status    | Completion | Progress | Reviewed | Not Yet Reviewed | Open | Closed | My Discussions |
			| Reviewer | 2 Days left | Completed | 100%       | 100.00   | 4/4      | 0/4              | 1/1  | 0/1    | 0/1            |
		And  User click "Summary" button
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 My"
		And  User create High priority discussion with text "Test Discussion of Diagram1 My High"
		And  User click "Summary" button
		Then User validates Summary popup with following details
			| Tab      | Days Left   | Status    | Completion | Progress | Reviewed | Not Yet Reviewed | Open | Closed | My Discussions |
			| Reviewer | 2 Days left | Completed | 100%       | 100.00   | 4/4      | 0/4              | 3/3  | 0/3    | 2/3            |
		And  User click "Summary" button
		And  User close the discussion "Test Discussion of Diagram1 My High" for item "Diagram1"
		And  User click "Summary" button
		Then User validates Summary popup with following details
			| Tab      | Days Left   | Status    | Completion | Progress | Reviewed | Not Yet Reviewed | Open | Closed | My Discussions |
			| Reviewer | 2 Days left | Completed | 100%       | 100.00   | 4/4      | 0/4              | 2/3  | 1/3    | 2/3            |

	@TC222 @TC223 @TC224 @TC225 @TC226 @TC227
	Scenario: Validating Approver Summary

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click "Summary" button
		Then User validates Approver Summary popup with following details
			| Tab      | Days Left   | Status      | Completion | Progress | Approved       | Rejected       | Not Yet Approved/Rejected       | Open       | Closed       | My Discussions       |
			| Approver | 2 Days left | In Progress | 0%         | 0.00     | Approved (0/4) | Rejected (0/4) | Not Yet Approved/Rejected (4/4) | Open (0/0) | Closed (0/0) | My Discussions (0/0) |
		And  User click "Summary" button
		And  Approve artifact "Diagram1"
		And  Approve artifact "Diagram2"
		And  User click "Summary" button
		Then User validates Approver Summary popup with following details
			| Tab      | Days Left   | Status      | Completion | Progress | Approved       | Rejected       | Not Yet Approved/Rejected       | Open       | Closed       | My Discussions       |
			| Approver | 2 Days left | In Progress | 50.00%     | 50.00    | Approved (2/4) | Rejected (0/4) | Not Yet Approved/Rejected (2/4) | Open (0/0) | Closed (0/0) | My Discussions (0/0) |
		And  User click "Summary" button
		And  Reject artifact "Diagram1"
		And  User click "Summary" button
		Then User validates Approver Summary popup with following details
			| Tab      | Days Left   | Status      | Completion | Progress | Approved       | Rejected       | Not Yet Approved/Rejected       | Open       | Closed       | My Discussions       |
			| Approver | 2 Days left | In Progress | 50.00%     | 50.00    | Approved (1/4) | Rejected (1/4) | Not Yet Approved/Rejected (2/4) | Open (0/0) | Closed (0/0) | My Discussions (0/0) |

	@TC228 @TC236
	Scenario: Check if the status of the Review is Active when the review is started

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Status should be displayed "Active"

	@TC229
	Scenario: Check if the status of the review is Not Yet Started when the start date is in future

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Status should be displayed "Not Yet Started"

	@TC230
	Scenario: Check if the status of the review is Incomplete when the items are not added in review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Tomorrow"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		Then PB Alert message "You cannot open an Incomplete review. Please edit and add items for review in Step 2 to open the review." should be displayed

	@TC231
	Scenario: Check if the status of the review is incomplete when the items are not added and review start date is in current date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a From Date "Today"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		And  Open review "TestReview"
		Then PB Alert message "You cannot open an Incomplete review. Please edit and add items for review in Step 2 to open the review." should be displayed

	@TC239
	Scenario: Check if the review status  is active when the Approval process starts between review start date and end date

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "2 Days From Now"
		And  User enable the "Review and Approval process start on different dates" toggle
		And  Select a ApprovalStart Date "1 Days From Now"
		And  Select a ApprovalEnd Date "2 Days From Now"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then Review Status should be displayed "Active"

	@TC240
	Scenario: Check if the Incomplete review is not visible to the contributor with Reviewer role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should not be listed

	@TC241
	Scenario: Check if the Incomplete review is not visible to the contributor with Approver role alone

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should not be listed

	@TC242 @TC243
	Scenario: Check if the Incomplete review is visible to the contributor with Moderator role

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Today"
		And  User click "Next" button
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User select role "None" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		Then Review "TestReview" should be listed

	@TC244 @TC245 @TC246
	Scenario: Validating Status of Review Items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion1 of Diagram1"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion2 of Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 2                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

		When User clicks "Open Discussions" column value for item "Diagram1" in Status of Review Items table
		Then User should see discussion "Test Discussion1 of Diagram1" for item "Diagram1"
		Then User should see discussion "Test Discussion2 of Diagram1" for item "Diagram1"

	@TC247 @TC248 @TC249
	Scenario: Validating Status of Review Items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Open"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Close"
		And  User close the discussion "Test Discussion of Diagram1 Close" for item "Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 1                | 1                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

		When User clicks "Closed Discussions" column value for item "Diagram1" in Status of Review Items table
		Then User should see discussion "Test Discussion of Diagram1 Close" for item "Diagram1"

	@TC250 @TC251 @TC252 @TC253 @TC254 @TC255 @TC256 @TC257 @TC258
	Scenario: Status of Review Items in Stats

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Review artifact "DiagramPackage"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Approve artifact "DiagramPackage"
		And  Reject artifact "ElementPackage"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 1           | 1        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 1        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

		When User clicks "Review Done" column value for item "DiagramPackage" in Status of Review Items table
		Then Contributors should be shown in modal dialog with header "DiagramPackage - Review Done"
			| Registered User |
		And  User click "Close" in model window

		When User clicks "Approved" column value for item "DiagramPackage" in Status of Review Items table
		Then Approved Contributors list should be shown in modal dialog window for "DiagramPackage" item
			| Admin User |
		And  User click "Close" in model window

		When User clicks "Rejected" column value for item "ElementPackage" in Status of Review Items table
		Then Rejected Contributors list should be shown in modal dialog window for "ElementPackage" item
			| Admin User |
		And  User click "Close" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  NotReview artifact "DiagramPackage"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  Reject artifact "DiagramPackage"
		And  Approve artifact "ElementPackage"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 1        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 1        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

	@TC259
	Scenario: Check if the report get updated when the item is removed from review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram1        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

		And  User click top menu "Reviews"
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User remove item from review "Diagram1"
		And  User click "Next" button
		And  User click "Update Review" button

		And  Open review "TestReview"
		And  User click "Status of Review Items" button

		Then User validates Status of "Review Items" table in Review Stats page
			| Name            | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Diagram2        | 0                | 0                  | 0           | 0        | 0        |
			| Diagram3        | 0                | 0                  | 0           | 0        | 0        |
			| DiagramPackage  | 0                | 0                  | 0           | 0        | 0        |
			| element1        | 0                | 0                  | 0           | 0        | 0        |
			| element2        | 0                | 0                  | 0           | 0        | 0        |
			| element3        | 0                | 0                  | 0           | 0        | 0        |
			| element4        | 0                | 0                  | 0           | 0        | 0        |
			| ElementPackage  | 0                | 0                  | 0           | 0        | 0        |
			| Package Diagram | 0                | 0                  | 0           | 0        | 0        |

	@TC260
	Scenario: Check if the we are redirected to overview page when click on Review Done/Approved/Rejected items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Open review "TestReview"
		And  User click "Status of Review Items" button
		When User clicks "Name" column value for item "Diagram1" in Status of Review Items table
		Then User should be navigate to the "Artifacts - Diagram1 | Prolaborate" page

	@TC261 @TC262 @TC263 @TC266 @TC267 @TC273 @TC274 @TC279 @TC280 @TC281
	Scenario: Validating Status of Contributors table

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Approver | In Progress | 0                | 0                  | 0           | 0        | 0        |
			| Registered User | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |

		And  User click top menu "Reviews"
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User select role "Approver" for contributor "Registered User"
		And  User select role "Reviewer" for contributor "Admin User"
		And  User click "Update Review" button

		And  Open review "TestReview"
		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |
			| Registered User | Approver | In Progress | 0                | 0                  | 0           | 0        | 0        |

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  Approve artifact "Diagram1"
		And  Approve artifact "Diagram2"
		And  Reject artifact "element1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Reviewer | Completed   | 0                | 0                  | 10          | 0        | 0        |
			| Registered User | Approver | In Progress | 0                | 0                  | 0           | 2        | 1        |

		When User clicks "Review Done" column value for item "Admin User" in Status of Contributors table
		Then Items should be shown in modal dialog with header "Review Items - Review Done"
			| Diagram1        |
			| Diagram2        |
			| Diagram3        |
			| DiagramPackage  |
			| element1        |
			| element2        |
			| element3        |
			| element4        |
			| ElementPackage  |
			| Package Diagram |
		And  User click "Close" in model window

		When User clicks "Approved" column value for item "Registered User" in Status of Contributors table
		Then Items should be shown in modal dialog with header "Review Items - Approved"
			| Diagram1 |
			| Diagram2 |
		And  User click "Close" in model window

		When User clicks "Rejected" column value for item "Registered User" in Status of Contributors table
		Then Items should be shown in modal dialog with header "Review Items - Rejected"
			| element1 |
		And  User click "Close" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  NotReview artifact "Diagram1"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  NotApprove artifact "Diagram1"
		And  NotReject artifact "element1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Reviewer | In Progress | 0                | 0                  | 9           | 0        | 0        |
			| Registered User | Approver | In Progress | 0                | 0                  | 0           | 1        | 0        |

	@TC269 @TC270 @TC271 @TC272 @TC273
	Scenario: Validating Status of Review Items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 adminuser"

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 registereduser"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"

		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Reviewer | In Progress | 1                | 0                  | 0           | 0        | 0        |
			| Registered User | Reviewer | In Progress | 1                | 0                  | 0           | 0        | 0        |
		When User clicks "Open Discussions" column value for item "Registered User" in Status of Contributors table
		Then User should see discussion "Test Discussion of Diagram1 registereduser" for item "Diagram1"

		And  Sign out the user
		And  Login as "adminuser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User close the discussion "Test Discussion of Diagram1 adminuser" for item "Diagram1"

		And  Sign out the user
		And  Login as "Admin"
		And  User open repository
		And  User click top menu "Reviews"
		And  Open review "TestReview"

		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Reviewer | In Progress | 0                | 1                  | 0           | 0        | 0        |
			| Registered User | Reviewer | In Progress | 1                | 0                  | 0           | 0        | 0        |
		When User clicks "Closed Discussions" column value for item "Admin User" in Status of Contributors table
		Then User should see discussion "Test Discussion of Diagram1 adminuser" for item "Diagram1"

	@TC282
	Scenario: Check if the report get updated when the contributor is removed from review

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Admin User      | Approver | In Progress | 0                | 0                  | 0           | 0        | 0        |
			| Registered User | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |

		And  User click top menu "Reviews"
		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User remove contributor from review "Admin User"
		And  User click "Update Review" button

		And  Open review "TestReview"
		Then User validates Status of "Contributors" table in Review Stats page
			| Name            | Role     | Status      | Open Discussions | Closed Discussions | Review Done | Approved | Rejected |
			| Registered User | Reviewer | In Progress | 0                | 0                  | 0           | 0        | 0        |

	@TC283 @TC286 @TC304 @TC305
	Scenario: Validating email notification sent to the invited Reviewer

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Email notification should be received for "registereduser@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |

		And  Mailpit inbox is cleared

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Reviewers" button
		And  Invite user via email
		Then Email notification should be received for "test@prolaborate.local" with the following details:
			| Subject | You are invited to review "TestReview" |
		And  Get the invite link from mail
		Then User should see "Prolaborate Registration" Modal dialog window
		Then "Skip" button should be visible

	@TC284 @TC287
	Scenario: Validating email notification sent to the invited Approver

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User select role "Approver" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Email notification should be received for "registereduser@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Approvers" button
		And  Invite user via email
		Then Email notification should be received for "test@prolaborate.local" with the following details:
			| Subject | You are invited to review "TestReview" |

	@TC285
	Scenario: Check if the user receives notification when added as moderator

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User mark contributor "Registered User" as Moderator
		And  User select role "None" for contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Email notification should be received for "registereduser@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |

	@TC288
	Scenario: Check if the contributor receives notification when the role is changed

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Mailpit inbox is cleared

		And  User open actions for review "TestReview"
		And  User click "Edit" button
		And  User click "Next" button
		And  User click "Next" button
		And  User mark contributor "Admin User" as Moderator
		And  User click "Update Review" button

		Then Email notification should be received for "adminuser@mail.com" with the following details:
			| Subject | Your role has been changed in the review "TestReview" |

	@TC289
	Scenario: Check if the moderator receives notification when the reviewer completes the review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  Mailpit inbox is cleared

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "TestReview"
		And  User click "Mark All as Reviewed" button

		Then Email notification should be received for "admin@prolaborate.com" with the following details:
			| Subject | Admin User has completed the Review "TestReview" |

	@TC290
	Scenario: Check if the moderator receives notification when the Approver completes the review

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Admin User"
		And  User select role "Approver" for contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "adminuser@mail.com"

		And  Mailpit inbox is cleared

		And  User click on burger menu
		And  User click on the "Reviews" option under Repository Configuration
		And  Open review "TestReview"
		And  User click "Mark All as Approved" button

		Then Email notification should be received for "admin@prolaborate.com" with the following details:
			| Subject | Admin User has completed the Review "TestReview" |

	@TC291
	Scenario: Check if the review contributors receives notification when any other contributor creates discussion on review items

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  User expand the "Enterprise Architecture Model"
		And  User expand the "Hyperlinks"
		And  Select artifact in repository browser "DiagramPackage"
		And  Select artifact in repository browser "ElementPackage"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User add contributor "Admin User"
		And  User click "Add New Review" button
		And  User click "Open Review" in model window

		And  Mailpit inbox is cleared
		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"
		And  Open review "TestReview"
		And  User click "Items" tab in Review Details
		And  User click Discussion icon for item "Diagram1"
		And  User create Low priority discussion with text "Test Discussion of Diagram1 Close"

		Then Email notification should be received for "admin@prolaborate.com" with the following details:
			| Subject | New Discussion on "Diagram1" |
		Then Email notification should be received for "adminuser@mail.com" with the following details:
			| Subject | New Discussion on "Diagram1" |

	@TC292
	Scenario: Check if the Reviewer can navigate to the review from  notification

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Email notification should be received for "registereduser@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |
		And  Get the invite link from mail
		Then User should be navigate to the "TestReview | Prolaborate" page
		Then Review details page header should be "TestReview"

	@TC293
	Scenario: Check if the Approver can navigate to the review from notification

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window
		Then Email notification should be received for "registereduser@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |
		And  Get the invite link from mail
		Then User should be navigate to the "TestReview | Prolaborate" page
		Then Review details page header should be "TestReview"

	@TC294
	Scenario: Validating email notification sent to the invited Reviewer

		And  Mailpit inbox is cleared
		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		Then Email notification should not be received for "registereduser@mail.com"

	@TC295 @TC296
	Scenario: Check if the invite Reviewer option appears to the Reviewer when the Invite Contributors option is enabled

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Reviewers" button
		Then Invite Approver dialog should be displayed

	@TC299
	Scenario: Check if the invite Reviewer shows proper message when the mailer is not enabled

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User select role "Reviewer" for contributor "Super Admin"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And   User click on burger menu
		And   User click on the "Mailer Configuration" option under Portal Settings
		And  User Disable MailerConfiguration
		And  User click on burger menu
		And  User click on the "Repositories" option under Portal Settings
		And  User open "Test Repository" Repository in Repositories page
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Reviewers" button
		Then PB Alert message "To invite a user to the Review and get feedback, please configure Mailer" should be displayed

	@TC306
	Scenario: Check if the Reviewer can invite multiple reviewers at a time

		And  User click "Create Review" button
		And  User enter "TestReview" into "Review Name *"
		And  Select a To Date "Tomorrow"
		And  User enable the "Notifications" toggle
		And  User click "Next" button
		And  Select artifact in repository browser "Enterprise Architecture Model"
		And  User click "Next" button
		And  User add contributor "Registered User"
		And  User click "Add New Review" button
		And  User click "Open Reviews List" in model window

		And  Sign out the user
		And  Login as "registereduser@mail.com"
		And  User click top menu "Reviews"

		And  Open review "TestReview"
		And  User clicks on review action dropdown
		And  User click "Invite Reviewers" button
		And  User enter invite email "testuser1@mail.com"
		And  User do keyboard action "ENTER"
		And  User enter invite email "testuser2@mail.com"
		And  User do keyboard action "ENTER"
		And  User click "Invite & Add as Reviewer" button
		Then Email notification should be received for "testuser1@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |
		Then Email notification should be received for "testuser2@mail.com" with the following details:
			| Subject | You are invited to review "TestReview" |