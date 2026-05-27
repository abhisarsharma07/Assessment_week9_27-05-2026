*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/view_doctor_profile_locator.robot

*** Keywords ***

Search Orthopedician
    [Documentation]    Type Orthopedician in search bar and press Enter
    Wait Until Element Is Visible    ${Search_Bar}    timeout=10s
    Click Element                    ${Search_Bar}
    Input Text                       ${Search_Bar}    Orthopedician
    Sleep    2s
    Press Keys                       ${Search_Bar}    RETURN
    Sleep    5s

Click Doctor Profile Card
    [Documentation]    Click the second doctor card from search results
    Wait Until Element Is Visible    ${Doctor_Card}    timeout=15s
    Click Element                    ${Doctor_Card}
    Wait Until Page Contains    Experience    timeout=15s
    Page Should Not Contain     Page Not Found
    Sleep    5s