Feature: Acceso Home Banking

  @Critical
  Scenario: Acceder a Home/Index

    Given url bankBaseUrl + '/Home/Index'
    And header Accept = 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8'
    And header Accept-Language = 'es-ES,es;q=0.9'
    And header Cache-Control = 'max-age=0'
    And header Connection = 'keep-alive'
    And header Upgrade-Insecure-Requests = '1'
    And header User-Agent = 'Mozilla/5.0'
    When method GET
    Then status 401