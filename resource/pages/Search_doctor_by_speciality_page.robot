*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/search_doctor_by_speciality_locator.robot

*** Keywords ***

Select City
    [Documentation]    Click the city field, type Delhi and select from suggestions
    Wait Until Element Is Visible    ${City_Search}    timeout=10s
    Click Element                    ${City_Search}
    Input Text                       ${City_Search}    Kolkata
    Sleep    5s
    Click Element                    ${City_Suggestion}
    Sleep    1s

Enter Speciality
    [Documentation]    Click the search bar, type Dermatologist and press Enter
    Wait Until Element Is Visible    ${Search_Bar}    timeout=10s
    Click Element                    ${Search_Bar}
    Input Text                       ${Search_Bar}    Dermatologist
    Sleep    2s
    Press Keys                       ${Search_Bar}    RETURN
    Sleep    5s
