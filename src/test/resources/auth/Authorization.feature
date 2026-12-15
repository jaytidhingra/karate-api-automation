@ignore
Feature: user authorization

  Scenario: generate access token
    Given url "https://goal-tracker-api.onrender.com/api/v1/auth/login"
    * def payLoad =
    """
    {
    "email":"jyoti11225@gmail.com",
    "password":"jyoti111"
    }
    """

    And request payLoad
    When method post
    Then status 200
    * def token = response.token