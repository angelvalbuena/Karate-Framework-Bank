
Feature: Accounts

Background:
  * print 'TOKEN >>>', authToken
  * header Authorization = 'Bearer ' + authToken

 @Critical
Scenario: Get account info
   Given url baseUrl + '/auth/me'
   When method GET
   Then status 200
   And match response.username == 'emilys'
