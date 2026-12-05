@mod @mod_threesixo
Feature: Make a 360-degree feedback activity available and release its reports
  In order to control when participants can give and see feedback
  As a facilitator
  I need to be able to make the activity available and release the feedback reports

  Background:
    Given the following "courses" exist:
      | fullname | shortname | format |
      | Course 1 | C1        | topics |
    And the following "users" exist:
      | username | firstname | lastname | email                 |
      | teacher1 | Teacher   | 1        | teacher1@example.com  |
      | student1 | Student   | 1        | student1@example.com  |
      | student2 | Student   | 2        | student2@example.com  |
    And the following "course enrolments" exist:
      | user      | course  | role            |
      | teacher1  | C1      | editingteacher  |
      | student1  | C1      | student         |
      | student2  | C1      | student         |

  Scenario: A teacher makes the activity available from the activity page
    Given the following "activities" exist:
      | activity  | name          | intro            | course | idnumber | participantrolename | status |
      | threesixo | Team feedback | Test description | C1     | review1  | student             | 0      |
    And I am on the "review1" activity page logged in as "student1"
    And I should see "The 360° feedback activity is not yet ready. Please try again later."
    When I am on the "review1" activity page logged in as "teacher1"
    And I follow "Make available"
    Then I should see "The 360° feedback activity is now ready for use by the participants!"
    And "Make available" "link" should not exist
    And I am on the "review1" activity page logged in as "student1"
    And I should not see "The 360° feedback activity is not yet ready. Please try again later."
    And I should see "Student 2"

  Scenario: A teacher makes the activity available from the page for editing its items
    Given the following "activities" exist:
      | activity  | name          | intro            | course | idnumber | participantrolename | status |
      | threesixo | Team feedback | Test description | C1     | review1  | student             | 0      |
    And I am on the "review1" activity page logged in as "teacher1"
    And I follow "Edit 360° feedback items"
    When I follow "Make available"
    Then I should see "The 360° feedback activity is now ready for use by the participants!"
    And "Make available" "link" should not exist

  Scenario: A teacher releases the reports to the participants and closes them again
    Given the following "activities" exist:
      | activity  | name          | intro            | course | idnumber | participantrolename | releasing |
      | threesixo | Team feedback | Test description | C1     | review1  | student             | 2         |
    And I am on the "review1" activity page logged in as "student1"
    And "View feedback report" "link" should not exist
    When I am on the "review1" activity page logged in as "teacher1"
    And I press "Release reports to participants"
    Then "Close reports to participants" "button" should exist
    And I am on the "review1" activity page logged in as "student1"
    And "View feedback report" "link" should exist
    And I am on the "review1" activity page logged in as "teacher1"
    And I press "Close reports to participants"
    And "Release reports to participants" "button" should exist
    And I am on the "review1" activity page logged in as "student1"
    And "View feedback report" "link" should not exist
