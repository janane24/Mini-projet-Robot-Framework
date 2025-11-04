****Settings***
Library     SeleniumLibrary
Test Setup  Ouvrir Naviguateur 
Test Teardown  Fermer Naviguateur avec Capture ecran

****Variables***
${page_login}       //h2[text()="Returning Customer"]

****Test Cases****
se connecter avec un mdp invalide

    Given L'utilisateur est sur la page de login
    When il entre un email et un password invalide
    And clique sur le bouton ""Login""
    Then un message d'erreur ""Warning: No match"" s'affiche
    And l'utilisateur n'est pas connecté

****Keywords****
Ouvrir Naviguateur
    SeleniumLibrary.Open Browser  url=https://tutorialsninja.com/demo/index.php?route=account/login      browser=Chrome
    SeleniumLibrary.Maximize Browser Window 

L'utilisateur est sur la page de login
    SeleniumLibrary.Page Should Contain Element     locator=${page_login}
    
il entre un email et un password invalide
    SeleniumLibrary.Input Text  locator=//input[@id="input-email"]  text="kdhdb@mail.com"
    SeleniumLibrary.Input Password  locator=//input[@id="input-password"]  password=yyyy
    Sleep  3s

clique sur le bouton ""Login""
    SeleniumLibrary.Click Element  locator=//input[@type="submit"]     modifier=False

un message d'erreur ""Warning: No match"" s'affiche
    SeleniumLibrary.Page Should Contain    text=Warning: No match for E-Mail Address and/or Password.

l'utilisateur n'est pas connecté
    ${url_pagelogin}  SeleniumLibrary.Get Location
    Log  ${url_pagelogin}
    BuiltIn.Should Contain  container=${url_pagelogin}  item=account/login

Fermer Naviguateur avec Capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image_dashboard.png
    SeleniumLibrary.Close Browser