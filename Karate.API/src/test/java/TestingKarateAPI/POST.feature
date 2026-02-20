Feature: POST API Test

Background:
* url 'https://fakerestapi.azurewebsites.net'
* headers Accept = 'application/json'
* def expectedOutput = read('classpath:data/responseBody1.json')


@POST
#Simple POST API
Scenario: Simple POST API
Given url 'https://fakerestapi.azurewebsites.net/api/v1/Books'
And request {"id": 0, "title": "Shubham", "description": "Book", "pageCount": 3, "excerpt": "Sample", "publishDate": "2026-02-18T07:00:09.074Z"}
When method POST
Then status 200
And print response
	
@POST
#Simple POST request with Background
Scenario: Simple POST request with Background
Given path '/api/v1/Books'
And request {"id": 0, "title": "Shubham", "description": "Book", "pageCount": 3, "excerpt": "Sample", "publishDate": "2026-02-18T07:00:09.074Z"}
When method POST
Then status 200
And print response

@POST
#Simple POST request with Assertions
Scenario: Simple POST request with Assertions
Given path '/api/v1/Books'
And request {"id": 0, "title": "Shubham", "description": "Book", "pageCount": 3, "excerpt": "Sample", "publishDate": "2026-02-18T07:00:09.074Z"}
When method POST
Then status 200
And print response
And match response == {"id": 0, "title": "Shubham","description": "Book","pageCount": 3,"excerpt": "Sample","publishDate": "#ignore"}

@POST
#Simple POST request with read response from file
Scenario: Simple POST request with read response from file
Given path '/api/v1/Books'
And request {"id": 0, "title": "Shubham", "description": "Book", "pageCount": 3, "excerpt": "Sample", "publishDate": "2026-02-18T07:00:09.074Z"}
When method POST
Then status 200
And print response
And match response == expectedOutput
And print response

@POST
#Simple POST request with read request body from file
Scenario: Simple POST request with read request body from file
Given path '/api/v1/Books'
And def requestBody1 = read('classpath:data/requestBody1.json')
And request requestBody1
When method POST
Then status 200
And print response
And match response == expectedOutput
And match $ == expectedOutput
And print response

@POST
#Simple POST request with read request body from file from diff path
Scenario: POST request with read request body from file from diff path
Given path '/api/v1/Books'
And def projectPath = karate.properties['user.dir']
And print projectPath
And def filePath = projectPath + '/src/main/resources/data/requestBody1.json'
And def requestBody1 = filePath
And request requestBody1
When method POST
Then status 200
And print response
And match response == expectedOutput
And match $ == expectedOutput
And print response

@POST
#Simple POST request with read request body from file with change payloadata (this will fail at expected)
Scenario: Simple POST request with read request body from file with change payloadata
Given path '/api/v1/Books'
And def requestBody1 = read('classpath:data/requestBody1.json')
And set requestBody1.title = 'Deepak'
And request requestBody1
When method POST
Then status 200
And print response
And match response == expectedOutput
And match $ == expectedOutput
And print response