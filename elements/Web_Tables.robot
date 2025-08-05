*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem

*** Variables ***
${BROWSER}    Chrome
${URL}        https://demoqa.com/webtables

*** Test Cases ***
AgregarRegistrosDesdeLista
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    ${registros}    Create List
    ...    John Doe john.doe@example.com 30 50000 IT
    ...    Alice Smith alice.smith@example.com 25 60000 HR
    ...    Bob Johnson bob.johnson@example.com 35 70000 Finance
    ...    Emma Brown emma.brown@example.com 28 55000 Sales
    FOR    ${registro}    IN    @{registros}
        Click Element    xpath://button[@id='addNewRecordButton']
        Wait Until Element Is Visible    id:firstName    timeout=10s
        ${datos}    Evaluate    "${registro}".split()
        Input Text    id:firstName    ${datos}[0]
        Input Text    id:lastName    ${datos}[1]
        Input Text    id:userEmail    ${datos}[2]
        Input Text    id:age    ${datos}[3]
        Input Text    id:salary    ${datos}[4]
        Input Text    id:department    ${datos}[5]
        Click Element    id:submit
        Wait Until Element Is Visible    xpath://div[@class='action-buttons']//span[@title='Delete']    timeout=10s
        Run Keyword If    '${registro}' == '${registros[0]}'    Click Element    xpath://div[@class='action-buttons']//span[@title='Delete']
    END
    Input Text    id:searchBox    John
    Sleep    10s
    Close Browser