*** Settings ***
Library     SeleniumLibrary
Resource    ../locators/regestration_page_loactors.robot

*** Keywords ***

Load Environment
    [Documentation]    Initialise browser settings and set implicit wait
    Set Selenium Speed      0.5s
    Set Selenium Timeout    30s

Open Application
    [Documentation]    Open Practo in Chrome, maximise and verify homepage loaded
    Open Browser    ${URL}    chrome
    Maximize Browser Window
    Wait Until Page Contains Element    ${SIGN_IN_BUTTON}    timeout=15s

Close Application
    [Documentation]    Close the browser and end the session
    Close Browser
