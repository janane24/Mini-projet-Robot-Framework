***Settings***
Library  SeleniumLibrary
Resource  //fichier.txt 
Test Setup  Ouvrir Naviguateur 
Test Teardown  Fermer Naviguateur avec Capture ecran

***Variables***
${page_inscription}     //h1[text()="Register Account"]
${firstname}     john
${lastname}     Smith
${email}    testmail@yopmail.com
${tel}   060102030405
${password}     pass@123

**Test Cases***
Inscription d'un Nouveau Compte
    [Documentation]     ce test verifier l'inscription d'un nv utilisateur
    [Tags]      RBF001

    Given L'utilisateur est sur la page d'inscription

    When il remplit tous les champs du formulaire

    And il clique sur le bouton ""continuer""

    Then le compte de l'utilisateur est créé avec succès



***Keywords***

Ouvrir Naviguateur

    SeleniumLibrary.Open Browser  url=https://tutorialsninja.com/demo/index.php?route=account/register      browser=Chrome
    SeleniumLibrary.Maximize Browser Window  

L'utilisateur est sur la page d'inscription
    SeleniumLibrary.Page Should Contain Element  locator=${page_inscription}

il remplit tous les champs du formulaire
    SeleniumLibrary.Input Text  locator=//input[@name='firstname']    text=${firstname}
    Sleep  3s
    SeleniumLibrary.Input Text  locator=//input[@name='lastname']    text=${lastname}
    SeleniumLibrary.Input Text  locator=//input[@name='email']    text=${email}
    SeleniumLibrary.Input Text  locator=//input[@name='telephone']    text=${tel}
    SeleniumLibrary.Input Text  locator=//input[@name='password']    text=${password}
    SeleniumLibrary.Input Text  locator=//input[@name='confirm']    text=${password}
    Sleep  3s


il clique sur le bouton ""continuer""
    SeleniumLibrary.Click Element  locator=//input[@name="newsletter" and @value=1]   modifier=False
    Sleep  3s
    SeleniumLibrary.Select Checkbox      locator=//input[@name="agree"] 
    Sleep  3s
    SeleniumLibrary.Click Element  locator=//input[@type="submit"]  modifier=False

le compte de l'utilisateur est créé avec succès

    ${url_pagelogin}  SeleniumLibrary.Get Location
    Log  ${url_pagelogin}
    BuiltIn.Should Contain  container=${url_pagelogin}  item=account/success

Fermer Naviguateur avec Capture ecran
    SeleniumLibrary.Capture Page Screenshot  filename=image_dashboard.png
    SeleniumLibrary.Close Browser
    
