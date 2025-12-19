Feature: JSONPlaceholder API - CRUD de Posts

  Background:
    * url baseUrl

  @smoke
  Scenario: GET - Listar posts
    Given path '/posts'
    When method GET
    Then status 200
    And match response == '#[]'

  @regression
  Scenario: POST - Crear un post
    * def createPostRequest =
  """
  {
    "title": "QA Automation Karate",
    "body": "Testing REST APIs with Karate DSL",
    "userId": 1
  }
  """
    Given path '/posts'
    And request createPostRequest
    When method POST
    Then status 201
    And match response.title == createPostRequest.title
    And match response.userId == createPostRequest.userId

  @regression
  Scenario: PUT - Actualizar un post
    * def updatePostRequest =
  """
  {
    "id": 1,
    "title": "Post actualizado",
    "body": "Contenido actualizado",
    "userId": 1
  }
  """
    Given path '/posts/1'
    And request updatePostRequest
    When method PUT
    Then status 200
    And match response.title == 'Post actualizado'

  @regression
  Scenario: DELETE - Eliminar un post
    Given path '/posts/1'
    When method DELETE
    Then status 200
