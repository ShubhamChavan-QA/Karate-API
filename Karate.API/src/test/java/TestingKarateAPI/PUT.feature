Feature: Sample PUT API

Background:
* url 'https://fakerestapi.azurewebsites.net'
* headers Accept = 'application/json'
* def expectedOutput = read('classpath:data/responseBody1.json')

@PUT
#PUT API demo
Scenario::Simple PUT API request
Given path '/api/v1/Books/3'
And request {"id":1,"title":"Rocky","description":"NewBook","pageCount":4,"excerpt":"Samplebook","publishDate":"2026-02-18T07:00:09.074Z"}
When method PUT
Then status 200
And print response
And match $ == {"id":1,"title":"Rocky","description":"NewBook","pageCount":4,"excerpt":"Samplebook","publishDate":"2026-02-18T07:00:09.074Z"}
