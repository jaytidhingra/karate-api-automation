Feature: Login

  @all
  Scenario: register a user | positive
    Given url apis.goal_tracker.baseUrl
    And path apis.goal_tracker.register

    * def timestamp = java.lang.System.currentTimeMillis()
    * def email = 'jyoti' + timestamp + '@gmail.com'
    * print email

#    Added a embedded expression
    And def payload =
    """
    {    "name": "Jyoti","email":"#(email)","password":"jyoti111" }
    """
    And request payload
    When method post
    Then status 201
    And  match response.user.name == "Jyoti"

  @all
  Scenario:  Login | positive

    Given url "https://goal-tracker-api.onrender.com/api/v1/auth/login"
    And def payLoad =
    """
    { "email":"jyoti112@gmail.com",  "password":"jyoti111"}
    """
    And request payLoad
    When method post
    Then status 200
    And match response.msg ==   "Successfully logged in"