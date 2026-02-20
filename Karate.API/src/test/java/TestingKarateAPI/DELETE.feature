Feature: Sample DELETE API

Background:
* url 'https://fakerestapi.azurewebsites.net'
* headers Accept = 'application/json'
* def expectedOutput = read('classpath:data/responseBody1.json')

@DELETE
#DELETE API demo
Scenario::Simple DELETE API request
Given path '/api/v1/Books/3'
When method DELETE
Then status 200
And print response

