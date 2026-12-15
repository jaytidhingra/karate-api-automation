@ignore
Feature: Get Bearer Token from Okta

  Scenario: Get access token for OAuth2 client credentials

    # Accept tokenUrl, clientId, clientSecret, and scopes from the caller.
    * def tokenUrl = __arg.tokenUrl
    * def clientId = __arg.clientId
    * def clientSecret = __arg.clientSecret
    * def scopes = __arg.scopes

    Given url tokenUrl
    And form field grant_type = 'client_credentials'
    And form field scope = scopes
    * def encoded = call read('classpath:common/auth/basic-auth.js') { username: '#(clientId)', password: '#(clientSecret)' }
    And header Authorization = 'Basic ' + encoded
    When method post
    Then status 200
    * def accessToken = response.access_token