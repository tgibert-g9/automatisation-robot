*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://www.marchespublics.gov.ma/index.php?page=entreprise.EntrepriseDemandeTelechargementDce&refConsultation=998513&orgAcronyme=q9t

${NOM_FIELD}           xpath=//input[contains(@id, '_nom')]
${PRENOM_FIELD}        xpath=//input[@title='Prénom']
${LOGIN_BUTTON}        xpath=//input[contains(@id,'authentificationButton')]
${MAIL_FIELD}          xpath=//input[@title='Adresse électronique']
${VALIDATE_BTN}        xpath=//input[contains(@id, 'validateButton')]
${CHECKBOX_CGU}        xpath=//input[contains(@id, 'accepterConditions')]
${BTN_TELECHARGER}     xpath=//a[contains(@id, 'completeDownload')]

*** Test Cases ***
Remplir Formulaire Téléchargement
    Open Browser    ${URL}    chrome
    Maximize Browser Window

    Wait Until Element Is Visible    ${NOM_FIELD}    timeout=15s

    Input Text    ${NOM_FIELD}    Test1
    Sleep    5s

    Input Text    ${PRENOM_FIELD}    Test2
    Sleep    5s

    Input Text    ${MAIL_FIELD}    Test@gmail.com
    Sleep    5s

    Wait Until Element Is Visible    ${CHECKBOX_CGU}    timeout=5s
    Select Checkbox    ${CHECKBOX_CGU}

    Checkbox Should Be Selected    ${CHECKBOX_CGU}
    Sleep    5s

    Wait Until Element Is Enabled    ${VALIDATE_BTN}    timeout=10s
    Click Element    ${VALIDATE_BTN}

    Sleep    5s

    Wait Until Element Is Visible    ${BTN_TELECHARGER}    timeout=30s
    Click Element    ${BTN_TELECHARGER}

    Sleep    5s