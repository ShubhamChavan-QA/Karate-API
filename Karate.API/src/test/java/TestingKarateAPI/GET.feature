Feature: GET API 

Background:
* url 'https://api.restful-api.dev'
* headers Accept = 'application/json'

@GET
# Simple GET request
Scenario: GET API request
Given url 'https://api.restful-api.dev/objects'
When method GET
Then status 200
And print response
And print responseStatus
And print responseHeaders
And print responseCookies

# Simple GET Background
Scenario: GET API with Background
Given path '/objects'
When method GET
Then status 200
And print response
And print responseStatus
And print responseHeaders
And print responseCookies

# Simple GET with path and params
Scenario: GET API with path and param
Given path '/objects'
And param page = 3
When method GET
Then status 200
And print response
And print responseStatus
And print responseHeaders
And print responseCookies

# Simple GET with path and params with assertions
Scenario: GET API with path and param with assertions
Given path '/objects'
And param page = 3
When method GET
Then status 200
And print response
And print responseStatus
And print responseHeaders
And print responseCookies
And match response[2].id != null
And match response[2].data.color == 'Cloudy White'
And match $[2].id == '3'
And match response[2].name == 'Apple iPhone 12 Pro Max'