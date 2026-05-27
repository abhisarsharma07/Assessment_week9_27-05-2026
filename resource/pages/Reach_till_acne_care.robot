*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/regestration_page_loactors.robot
Resource    ../../locators/Add_medicine_locators.robot


*** Keywords ***

Click Login Dropdown
    [Documentation]    Click the profile/login dropdown triangle after login
    Wait Until Element Is Visible    ${Login_dropdown}    timeout=10s
    Click Element                    ${Login_dropdown}
    Sleep    2s

Click My Medicine Order
    [Documentation]    Click My Medicine Order from the dropdown menu
    Wait Until Element Is Visible    ${My_Medicine_order}    timeout=10s
    Click Element                    ${My_Medicine_order}
    Sleep    3s

Click Order Medicine
    [Documentation]    Click the Order Medicine link from navigation
    Wait Until Element Is Visible    ${order_medicine}    timeout=10s
    Click Element                    ${order_medicine}
    Sleep    3s

Click Skin Section
    [Documentation]    Click on the Skin category section
    Wait Until Element Is Visible    ${skin_section}    timeout=10s
    Click Element                    ${skin_section}
    Sleep    3s

Click Acne Care
    [Documentation]    Click on the Acne Care subcategory
#    Wait Until Element Is Visible    ${acne_care}
    Go To    https://www.practo.com/health-products/acne-care
    Sleep    3s
