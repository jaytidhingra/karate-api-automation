Feature: Goal API

  @all
  Scenario: Positive -User can create goal  successfully with optional fields
    Given url "https://goal-tracker-api.onrender.com/api/v1/goals"
    And header Authorization = "Bearer " + "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1lIjoidmliaG9yIHNoYXJtYSIsInVzZXJJZCI6IjZiMWNiZDU3MzNjMDZkZjNhM2YzMTk4NSIsImVtYWlsIjoidmliaG9yMUBnbWFpbC5jb20iLCJpYXQiOjE3OTczMDU1ODcsImV4cCI6MTc5OTg5NzU4N30.wVxYaEXl6g1lgYMw24p3pKOkoDwtc6oda9sdc9xqJ30"
    * def payload =
    """
    {
      "title": "Enroll on Udemy API Course",
      "description": "Enroll on the course and create a progress chart to track progress.",
      "priority": "high",
      "status": "to-do"
    }
    """
    And request payload
    When method POST
    Then status 201
    And match response.goal.title == "Enroll on Udemy API Course"


  @all
  Scenario: Positive -User can create goal successfully without optional fields
    Given url "https://goal-tracker-api.onrender.com/api/v1/goals"
    And header Authorization = "Bearer " + "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1lIjoidmliaG9yIHNoYXJtYSIsInVzZXJJZCI6IjZiMWNiZDU3MzNjMDZkZjNhM2YzMTk4NSIsImVtYWlsIjoidmliaG9yMUBnbWFpbC5jb20iLCJpYXQiOjE3OTczMDU1ODcsImV4cCI6MTc5OTg5NzU4N30.wVxYaEXl6g1lgYMw24p3pKOkoDwtc6oda9sdc9xqJ30"
    * def payload =
    """
    {
      "title": "Enroll on Udemy API Course1",
      "description": "Enroll on the course and create a progress chart to track progress.",

    }
    """
    And request payload
    When method POST
    Then status 201
    And match response.goal.title == "Enroll on Udemy API Course1"

  @all
  Scenario:  Negative -User sends a Bad request with missing required field - title
    Given url "https://goal-tracker-api.onrender.com/api/v1/goals"
    And header Authorization = "Bearer " + "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1lIjoidmliaG9yIHNoYXJtYSIsInVzZXJJZCI6IjZiMWNiZDU3MzNjMDZkZjNhM2YzMTk4NSIsImVtYWlsIjoidmliaG9yMUBnbWFpbC5jb20iLCJpYXQiOjE3OTczMDU1ODcsImV4cCI6MTc5OTg5NzU4N30.wVxYaEXl6g1lgYMw24p3pKOkoDwtc6oda9sdc9xqJ30"
    * def payload =
    """
    {
      "description": "Enroll on the course and create a progress chart to track progress.",
      "priority": "high",
      "status": "to-do"
    }
    """
    And request payload
    When method POST
    Then status 400
    And match response.msg == "Please add a title"

  @all
  Scenario:  Negative -User sends a Bad request with missing required field - description
    Given url "https://goal-tracker-api.onrender.com/api/v1/goals"
    And header Authorization = "Bearer " + "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1lIjoidmliaG9yIHNoYXJtYSIsInVzZXJJZCI6IjZiMWNiZDU3MzNjMDZkZjNhM2YzMTk4NSIsImVtYWlsIjoidmliaG9yMUBnbWFpbC5jb20iLCJpYXQiOjE3OTczMDU1ODcsImV4cCI6MTc5OTg5NzU4N30.wVxYaEXl6g1lgYMw24p3pKOkoDwtc6oda9sdc9xqJ30"
    * def payload =
    """
    {
      "title": "Enroll on Udemy API Course1",
      "priority": "high",
      "status": "to-do"
    }
    """
    And request payload
    When method POST
    Then status 400
    And match response.msg == "Please add a description"