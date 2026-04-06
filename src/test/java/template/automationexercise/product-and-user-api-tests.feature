Feature: Automation Exercise - Public Products and User API Tests

  Background:
    * url baseUrl
    * def uniqueEmail = 'test_' + new Date().getTime() + '@mail.com'

  @smoke @products
  Scenario: Get products list successfully
    Given path 'productsList'
    When method get
    Then status 200
    And match response.responseCode == 200
    And match response.products != null
    And match each response.products == read('classpath:schemas/products/product.schema.json')

  @negative @products
  Scenario: POST to products list is not allowed
    Given path 'productsList'
    When method post
    Then status 200
    And match response.responseCode == 405
    And match response.message contains 'not supported'

  @negative @products
  Scenario: Invalid products route returns not found
    Given path 'productsLists'
    When method get
    Then status 404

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