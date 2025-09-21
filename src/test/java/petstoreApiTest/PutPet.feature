Feature: Update Pet

  Background:
    * url 'https://petstore.swagger.io/v2'
    * header Content-Type = 'application/json'
    * header api_key = 'special_key'

  Scenario: Actualizar una mascota existente
    Given path 'pet'
    And request
      """
      {
        "id": 1010,
        "category": {
          "id": 1,
          "name": "Perros"
        },
        "name": "Fido",
        "photoUrls": [
          "https://example.com/fido.png"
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
    When method put
    Then status 200
    * def body = response
    * print 'Mascota actualizada', body