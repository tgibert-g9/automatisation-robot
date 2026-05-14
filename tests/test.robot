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
    ...    options=add_argument("--headless=new");add_argument("--disable-gpu");add_argument("--no-sandbox")

    Maximize Browser Window

    Wait Until Element Is Visible    ${NOM_FIELD}    timeout=20s
    Input Text    ${NOM_FIELD}    Test1

    Wait Until Element Is Visible    ${PRENOM_FIELD}    timeout=20s
    Input Text    ${PRENOM_FIELD}    Test2

    Wait Until Element Is Visible    ${MAIL_FIELD}    timeout=20s
    Input Text    ${MAIL_FIELD}    Test@gmail.com

    Wait Until Element Is Visible    ${CHECKBOX_CGU}    timeout=20s
    Select Checkbox    ${CHECKBOX_CGU}

    Execute JavaScript    document.getElementById("WACLauncher__Button").style.display="none";

    Wait Until Element Is Enabled    ${VALIDATE_BTN}    timeout=20s
    Click Element    ${VALIDATE_BTN}

    Wait Until Element Is Visible    ${BTN_TELECHARGER}    timeout=30s
    Click Element    ${BTN_TELECHARGER}

    Close Browser