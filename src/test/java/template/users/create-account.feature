Feature: Automation Exercise - Create Account

  Background:
    * url baseUrl
    * def uniqueEmail = 'test_' + new Date().getTime() + '@mail.com'

  @smoke @users
  Scenario: Create user account successfully
    Given path 'createAccount'
    And def payload = read('classpath:data/users/create-user-request.json')
    And set payload.email = uniqueEmail
    And form fields payload
    When method post
    Then status 200
    And match response == read('classpath:schemas/users/user-response.schema.json')
    And match response.responseCode == 201
    And match response.message == 'User created!'

  @negative @users
  Scenario: Create user with already registered email
    Given path 'createAccount'
    And def payload = read('classpath:data/users/create-user-request.json')
    And set payload.email = uniqueEmail
    And form fields payload
    When method post
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    Given path 'createAccount'
    And form fields payload
    When method post
    Then status 200
    And match response.responseCode == 400
    And match response.message == 'Email already exists!'

  @negative @users
  Scenario: Create user without required fields
    Given path 'createAccount'
    And def payload = read('classpath:data/users/create-user-request.json')
    And remove payload.name
    And form fields payload
    When method post
    Then status 200
    And match response.responseCode == 400
    And match response.message contains 'missing'