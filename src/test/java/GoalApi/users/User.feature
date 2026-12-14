Feature: Login

  Scenario: positive

    Given url "https://goal-tracker-api.onrender.com/api/v1/auth/login"
    And def payLoad =
    """ { "email":"jyoti112@gmail.com",  "password":"jyoti111"}
    """
    And request payLoad
    When method post
    Then match response.msg ==   "Successfully logged in"



