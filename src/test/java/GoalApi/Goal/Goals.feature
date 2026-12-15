Feature: Goal API

  Background:
    * def utils = karate.read('classpath:helpers/utilities.js')
    * def removeMarkedKeys = utils().removeMarkedKeys


  @all @smoke
  Scenario: Positive -User can create goal  successfully with optional fields
    Given url apis.goal_tracker.baseUrl
    And path  apis.goal_tracker.goals
    And header Authorization = "Bearer " + "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJuYW1lIjoidmliaG9yIHNoYXJtYSIsInVzZXJJZCI6IjZiMWNiZDU3MzNjMDZkZjNhM2YzMTk4NSIsImVtYWlsIjoidmliaG9yMUBnbWFpbC5jb20iLCJpYXQiOjE3OTczMDU1ODcsImV4cCI6MTc5OTg5NzU4N30.wVxYaEXl6g1lgYMw24p3pKOkoDwtc6oda9sdc9xqJ30"
    * def payload = read('classpath:payloads/goals/goalPayloadHardcoded.json')
    And request payload
    When method POST
    Then status 201
    And match response.goal.title == "title"


  @all @smoke
  Scenario Outline: Positive -User can create goal  successfully with optional fields-multiple user creation csv data driven |<scenarioDescription>|
    Given url apis.goal_tracker.baseUrl
    And path  apis.goal_tracker.goals
    * def authToken = call read('classpath:auth/Authorization.feature')
    * print authToken.token
    And header Authorization = "Bearer " + authToken.token
    * def payload = read('classpath:payloads/goals/goalPayload.json')
    And request payload
    When method POST
    Then status <httpStatus>
    And match response.goal.title == "<title>"
    Examples:
      |  read('classpath:test-data/' + karate.env + '/goals/goalsData.csv')   |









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