***Settings***
Library  SeleniumLibrary
Test Setup  Ouvrir Naviguateur 
Test Teardown  Fermer Naviguateur avec Capture ecran

***Variables***
${page_login}     //h2[text()="Returning Customer"]
${firstname}     john
${lastname}     Smith
${email}    testmail@yopmail.com
${tel}   060102030405
${password}     pass@123

***Test Cases***
Se connecter avec des identifiants valide
    [Documentation]     ce test verifier la connexion
    [Tags]      RBF002
    
    Given L'utilisateur est sur la page de login

    When il entre un email et un password valide

    And clique sur le bouton ""Login""

    Then l'utilisateur est bien connecté




***Keywords***

Ouvrir Naviguateur
    SeleniumLibrary.Open Browser  url=https://tutorialsninja.com/demo/index.php?route=account/login      browser=Chrome
    SeleniumLibrary.Maximize Browser Window  




L'utilisateur est sur la page de login
    SeleniumLibrary.Page Should Contain Element     locator=${page_login}

When il entre un email et un password valide
    SeleniumLibrary.Input Text  locator=//input[@id="input-email"]  text=${email}
    SeleniumLibrary.Input Password  locator=//input[@id="input-password"]  password=${password}
    Sleep  3s

clique sur le bouton ""Login""
    SeleniumLibrary.Click Element  locator=//input[@type="submit"]     modifier=False

l'utilisateur est bien connecté
    ${url_pagelogin}  SeleniumLibrary.Get Location
    Log  ${url_pagelogin}
    BuiltIn.Should Contain  container=${url_pagelogin}  item=account/account
    

Fermer Naviguateur avec Capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image_dashboard.png
    SeleniumLibrary.Close Browser