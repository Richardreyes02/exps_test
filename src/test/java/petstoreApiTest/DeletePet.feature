  Feature: Delete a pet

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header api_key = 'special_key'
    * header Content-Type = 'application/json'

  Scenario: Eliminar una mascota
    Given path 'pet', 201
    When method delete
    Then status 200
    * def petId = response.message
    * print 'Mascota eliminada exitosamente', petId
