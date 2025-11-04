*** Settings ***
Library  SeleniumLibrary
Resource  //fichier.txt
Test Setup  Ouvrir Naviguateur 
Test Teardown  Fermer Naviguateur avec Capture ecran


*** Variables ***

${Xpath.bouton_signin}  //a[@id="log-in"]
${Xpath.checkbox}  //input[@type="checkbox"]

${username}  Amine
${password}  Amine135

@{list_username}  Amine  Mohamed  Salma  Khadija

&{dictionnaire}
${Xpath.total_balance}  //div[@class='balance-value']/child::span[1]


*** Test Cases ***

Authentifciation utilisateur
    [Documentation]  Ce cas de test vérifie la connexion d'utilisateur 
    [Tags]  TXRAY-001
    GIVEN L'utilisateur est sur la page de connexion

    WHEN Il saisit un nom d'utilisateur et un mot de passe valides

    AND il clique sur le checkbox "remember me" et le bouton signin
    
    THEN Il est redirigé vers la page d'accueil
    



Verification de la balance 
    [Documentation]  ce test vérifie le montant de la balance de l'utilisateur X
    [Tags]  TXRAY002
    GIVEN l'utilisateur est sur la page Dashboard

    WHEN il récupére la valeur "Total_Balance"

    THEN La valeur est égale a 350

*** Keywords ***

Ouvrir Naviguateur 
    SeleniumLibrary.Open Browser  url=https://demo.applitools.com/  browser=Chrome
    SeleniumLibrary.Maximize Browser Window


L'utilisateur est sur la page de connexion
    SeleniumLibrary.Page Should Contain Element  locator=${Xpath.bouton_signin}

Il saisit un nom d'utilisateur et un mot de passe valides
    SeleniumLibrary.Input Text  locator=//input[@id='username']  text=${username}
    Sleep  3s
    SeleniumLibrary.Input Text  locator=//input[@placeholder='Enter your password']  text=${password}

il clique sur le checkbox "remember me" et le bouton signin
    SeleniumLibrary.Click Element  locator=${Xpath.checkbox}  modifier=False
    Sleep  3s
    SeleniumLibrary.Click Element  locator=${Xpath.bouton_signin}  modifier=False

Il est redirigé vers la page d'accueil
    ${url_pagelogin}  SeleniumLibrary.Get Location
    Log  ${url_pagelogin}
    BuiltIn.Should Contain  container=${url_pagelogin}  item=app.html
  

Fermer Naviguateur avec Capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image_dashboard.png
    SeleniumLibrary.Close Browser
    
l'utilisateur est sur la page Dashboard
    Login  user_name=khadija  password=1234

Login
    [Arguments]  ${user_name}   ${password}
    SeleniumLibrary.Page Should Contain Element  locator=${Xpath.bouton_signin}
    SeleniumLibrary.Input Text  locator=//input[@id='username']  text=${user_name}
    Sleep  3s
    SeleniumLibrary.Input Text  locator=//input[@placeholder='Enter your password']  text=${password}
    SeleniumLibrary.Click Element  locator=${Xpath.checkbox}  modifier=False
    Sleep  3s
    SeleniumLibrary.Click Element  locator=${Xpath.bouton_signin}  modifier=False
    ${url_pagelogin}  SeleniumLibrary.Get Location
    Log  ${url_pagelogin}
    BuiltIn.Should Contain  container=${url_pagelogin}  item=app.html

il récupére la valeur "Total_Balance"
    ${total_balance}  SeleniumLibrary.Get Text  locator=${Xpath.total_balance} 
    Log  message=${total_balance}
    Set Global Variable  ${input_total_balance}  ${total_balance}

La valeur est égale a 350
    BuiltIn.Should Be Equal  first=${input_total_balance}  second=$350  