*** Settings ***
Library          SeleniumLibrary
Library          OperatingSystem
Library          String

*** Variables ***
# Liste de tes liens
@{URLS}          https://www.marchespublics.gov.ma/index.php?page=entreprise.EntrepriseDemandeTelechargementDce&refConsultation=998513&orgAcronyme=q9t

${NOM_FIELD}        xpath=//input[contains(@id, '_nom')]
${PRENOM_FIELD}     xpath=//input[@title='Prénom']
${MAIL_FIELD}       xpath=//input[@title='Adresse électronique']
${VALIDATE_BTN}     xpath=//input[contains(@id, 'validateButton')]
${CHECKBOX_CGU}     xpath=//input[contains(@id, 'accepterConditions')]
${BTN_TELECHARGER}  xpath=//a[contains(@id, 'completeDownload')]

*** Test Cases ***
Telecharger Plusieurs DCE
    ${USER_HOME}    Get Environment Variable    USERPROFILE
    ${FINAL_PATH}   Set Variable    ${USER_HOME}${/}Documents${/}dce
    Create Directory    ${FINAL_PATH}

    Run Keyword And Ignore Error    Remove Files    ${FINAL_PATH}${/}*.crdownload

    ${prefs}    Create Dictionary    
    ...    download.default_directory=${FINAL_PATH}    
    ...    download.prompt_for_download=${FALSE}
    ...    safebrowsing.enabled=${FALSE}

    Open Browser    about:blank    chrome    
    ...    options=add_argument("--headless=new"); add_argument("--window-size=1920,1080"); add_experimental_option("prefs", ${prefs})

    FOR    ${LIEN}    IN    @{URLS}
    
        ${REF}    Fetch From Right    ${LIEN}    refConsultation=
        ${REF}    Fetch From Left     ${REF}     &
        
        Go To    ${LIEN}
        
    
        Processus Telechargement    ${REF}    ${FINAL_PATH}
    END

    [Teardown]    Close Browser

*** Keywords ***
Processus Telechargement
    [Arguments]    ${REF}    ${PATH}
    
    Wait Until Element Is Visible    ${NOM_FIELD}    20s
    Input Text    ${NOM_FIELD}    Test1
    Input Text    ${PRENOM_FIELD}    Test2
    Input Text    ${MAIL_FIELD}    test@gmail.com
    Click Element    ${CHECKBOX_CGU}
    
    Sleep    2s
    Execute JavaScript    const el=document.getElementById("WACLauncher__Button"); if(el){el.remove();}

    Wait Until Element Is Visible    ${VALIDATE_BTN}    20s
    Click Button    ${VALIDATE_BTN}

    Wait Until Element Is Visible    ${BTN_TELECHARGER}    30s
    Click Element    ${BTN_TELECHARGER}

    Sleep    30s
    
    
    ${files}    List Directory    ${PATH}
    Log To Console    Contenu du dossier après téléchargement : ${files}
    Log To Console    DCE ${REF} traité avec succès.