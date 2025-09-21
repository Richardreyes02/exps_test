Feature: Get a pet

  Background:
    * url 'https://petstore.swagger.io/v2'

  Scenario: Obtener mascota por su id
    Given path 'pet', 202
    When method get
    Then status 200
    * def body = response
    * print 'Pet', body
