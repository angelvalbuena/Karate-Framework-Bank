
Feature: Login

Scenario:
  * configure headers = {}
  Given url baseUrl + '/auth/login'
  And headers { Content-Type: 'application/json', Accept: 'application/json' }
  And request { username: 'emilys', password: 'emilyspass' }
  When method POST
  * print 'RESPONSE >>>', response
  Then status 200
  * def token = response.accessToken