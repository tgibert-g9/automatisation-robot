*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://www.marchespublics.gov.ma/index.php?page=entreprise.EntrepriseDemandeTelechargementDce&refConsultation=998513&orgAcronyme=q9t

${NOM_FIELD}           xpath=//input[contains(@id, '_nom')]
${PRENOM_FIELD}        xpath=//input[@title='Prénom']
${MAIL_FIELD}          xpath=//input[@title='Adresse électronique']
${VALIDATE_BTN}        xpath=//input[contains(@id, 'validateButton')]
${CHECKBOX_CGU}        xpath=//input[contains(@id, 'accepterConditions')]
${BTN_TELECHARGER}     xpath=//a[contains(@id, 'completeDownload')]

*** Test Cases ***
Remplir Formulaire Téléchargement

    Open Browser
    ...    ${URL}
    ...    chrome
    ...    options=add_argument("--headless=new");add_argument("--window-size=1920,1080");add_argument("--disable-gpu");add_argument("--no-sandbox")

    Wait Until Element Is Visible    ${NOM_FIELD}    20s
    Input Text    ${NOM_FIELD}    Test1

    Wait Until Element Is Visible    ${PRENOM_FIELD}    20s
    Input Text    ${PRENOM_FIELD}    Test2

    Wait Until Element Is Visible    ${MAIL_FIELD}    20s
    Input Text    ${MAIL_FIELD}    test@gmail.com

    Wait Until Element Is Visible    ${CHECKBOX_CGU}    20s
    Click Element    ${CHECKBOX_CGU}

    Sleep    2s

    Execute JavaScript
    ...    const el=document.getElementById("WACLauncher__Button"); if(el){el.remove();}

    Wait Until Element Is Visible    ${VALIDATE_BTN}    20s
    Wait Until Element Is Enabled    ${VALIDATE_BTN}    20s

    Click Button    ${VALIDATE_BTN}

    Wait Until Element Is Visible    ${BTN_TELECHARGER}    30s

    Click Element    ${BTN_TELECHARGER}

    Sleep    5s

    Close Browser