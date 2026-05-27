*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/Add_lab_test_locator.robot

*** Keywords ***
Choose Location
    [Documentation]    Click the location field, type Delhi and select from suggestions
    Wait Until Element Is Enabled    ${Choose_place}    timeout=10s
    Click Element    ${Choose_place}
    Sleep    3s
Click Lab Tests
    [Documentation]    Click the Lab Tests card from Practo homepage
    Wait Until Element Is Visible    ${Lab_test_card}    timeout=15s
    Click Element                    ${Lab_test_card}
    Sleep    5s

Add Test To Cart
    [Documentation]    Click Add to Cart on the second lab test listing
    Wait Until Element Is Visible    ${Add_to_cart_button}    timeout=15s
    Click Element                    ${Add_to_cart_button}
    Sleep    3s

Click Go To Cart
    [Documentation]    Click the Go to Cart button after adding the test
    Wait Until Element Is Visible    ${Go_to_Cart_button}
    Click Element                    ${Go_to_Cart_button}
    Sleep    5s