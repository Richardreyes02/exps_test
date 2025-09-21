Feature: Create a Pet
  Background:
    * url 'https://petstore.swagger.io/v2'
    * header Content-Type = 'application/json'
    * header api_key = 'special_key'
  Scenario: Crear una mascota exitosamente
    Given path 'pet'
    And request
      """
      {
        "id": 1010,
        "category": {
          "id": 1,
          "name": "Perros"
        },
        "name": "Firulais",
        "photoUrls": [
          "https://example.com/pet.png"
        ],
        "tags": [
          {
            "id": 1,
            "name": "lindo"
          }
        ],
        "status": "available"
      }
      """
    When method post
    Then status 200
    And match response.name == "Firulais"
    And match response.category.name == "Perros"
    And match response.status == "available"
    * def petId = response.id
    * print 'Pet creado con id:', petId
