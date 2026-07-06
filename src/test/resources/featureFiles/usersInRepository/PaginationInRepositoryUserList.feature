#Author: kirankumar
Feature: Users in Repository TestCase

  Background:
    Given Login as "Admin"


  @Pagination_in_repository_user_list
  Scenario: checking Pagination in repository user list page

    When User open repository
    And  User click on burger menu
    And  User click on the "Users" option under Repository Configuration
		Then Pagination option should be shown "TC01 check if pagination options is shown properly"
    Then The pagination should be by default "10" "TC02 check if pagination number of user in a table limit is upto 10 by default"
    Then Validate the user can able to change pagination value "TC03 check if user can change the number of user value in pagination dropdown"
		And  Adding multiple number of users in portal (i = 100)
    Then Validate the user limit is reached 10 then balance user is shown in next page "TC04 check if user limit reached to 10,then balance users move to next page and shown as two page"
    Then Validate if user select pagination option 20,user list shown based on pagination "TC05 check if user select value 10 to 20 ,then number of user shown upto 20 if available"
    Then Validate if user select pagination option 100,user list shown based on pagination "TC06 check if user increase select value upto 100 maximum and 10 decrease value  to 10 minimum"
		Then Validate Next and previous should be shown "TC07 check if user switch from one page to another page you want ,by simply click on next or page number you shown"
		Then Validate next and previous button redirect to respective page "TC07 check if user switch from one page to another page you want ,by simply click on next or page number you shown"
