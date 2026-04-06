Feature: Automation Exercise - Delete Account

  Background:
    * url baseUrl
    * def uniqueEmail = 'test_' + new Date().getTime() + '@mail.com'

  @regression @users
  Scenario: Delete user account successfully
    Given path 'createAccount'
    And def createPayload = read('classpath:data/users/create-user-request.json')
    And set createPayload.email = uniqueEmail
    And form fields createPayload
    When method post
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    Given path 'deleteAccount'
    And form field email = uniqueEmail
    And form field password = createPayload.password
    When method delete
    Then status 200
    And match response == read('classpath:schemas/users/user-response.schema.json')
    And match response.responseCode == 200
    And match response.message == 'Account deleted!'

  @negative @users
  Scenario: Delete account with invalid credentials
    Given path 'createAccount'
    And def createPayload = read('classpath:data/users/create-user-request.json')
    And set createPayload.email = uniqueEmail
    And form fields createPayload
    When method post
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    Given path 'deleteAccount'
    And form field email = uniqueEmail
    And form field password = 'wrong-password'
    When method delete
    Then status 200
    And match response.responseCode == 404
    And match response.message == '#regex (?i).*(not found|incorrect|bad request|missing).*'

  @negative @users
  Scenario: Delete non-existent user account
    Given path 'deleteAccount'
    And form field email = 'missing_' + uniqueEmail
    And form field password = 'Wrong@1234'
    When method delete
    Then status 200
    And match response.responseCode == 404
    And match response.message contains 'not found'