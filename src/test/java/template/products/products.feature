Feature: Automation Exercise - Products

  Background:
    * url baseUrl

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