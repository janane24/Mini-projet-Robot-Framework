****Settings****
Library  SeleniumLibrary
Test Setup  Ouvrir Naviguateur 
Test Teardown  Fermer Naviguateur avec Capture ecran


****Variables****

${page_accueil}     //div[@id='content']
${productname}      iMAC


***Test Cases****
Verifier la naviguation à la page "Search" depuis la page d'accueil
    [Documentation]     ce test verifier search
    [Tags]      RBF004

    Given L'utilisateur est sur la page d'accueil

    When il clique sur l'icône de recherche

    Then l'utilisateur est redirigé vers la page ""Search""

    And l'url de le page contient le nom ""/Search""

****Keywords****

Ouvrir Naviguateur 
    SeleniumLibrary.Open Browser  url=https://tutorialsninja.com/demo  browser=Chrome
    SeleniumLibrary.Maximize Browser Window  

L'utilisateur est sur la page d'accueil
    SeleniumLibrary.Page Should Contain Element  locator=${page_accueil}

il clique sur l'icône de recherche
    SeleniumLibrary.Click Button  locator=//button[@class='btn btn-default btn-lg']

l'utilisateur est redirigé vers la page ""Search""
    SeleniumLibrary.Input Text  locator=//input[@id='input-search']  text=${productname}
    SeleniumLibrary.Click Element       locator=//input[@id='button-search']  

l'url de le page contient le nom ""/Search""
    ${search}       SeleniumLibrary.Get Location  
    Log     ${search}
    BuiltIn.Should Contain  container=${search}   item=/search

Fermer Naviguateur avec Capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image_dashboard.png
    SeleniumLibrary.Close Browser  