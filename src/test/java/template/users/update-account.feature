Feature: Automation Exercise - Update Account

  Background:
    * url baseUrl
    * def uniqueEmail = 'test_' + new Date().getTime() + '@mail.com'

  @regression @users
  Scenario: Update user account successfully
    Given path 'createAccount'
    And def createPayload = read('classpath:data/users/create-user-request.json')
    And set createPayload.email = uniqueEmail
    And form fields createPayload
    When method post
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    Given path 'updateAccount'
    And def updatePayload = read('classpath:data/users/update-user-request.json')
    And set updatePayload.email = uniqueEmail
    And form fields updatePayload
    When method put
    Then status 200
    And match response == read('classpath:schemas/users/user-response.schema.json')
    And match response.responseCode == 200
    And match response.message == 'User updated!'

  @negative @users
  Scenario: Update non-existent user account
    Given path 'updateAccount'
    And def updatePayload = read('classpath:data/users/update-user-request.json')
    And set updatePayload.email = 'missing_' + uniqueEmail
    And form fields updatePayload
    When method put
    Then status 200
    And match response.responseCode == 404
    And match response.message contains 'not found'

  @negative @users
  Scenario: Update user without mandatory credentials
    Given path 'updateAccount'
    And def updatePayload = read('classpath:data/users/update-user-request.json')
    And remove updatePayload.email
    And form fields updatePayload
    When method put
    Then status 200
    And match response.responseCode == 400
    And match response.message contains 'missing'