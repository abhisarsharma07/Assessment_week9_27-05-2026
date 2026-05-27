*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/regestration_page_loactors.robot

*** Keywords ***
Click Sign In
    [Documentation]    Click the Sign In button using JavaScript and allow page redirect
    # Use Page Should Contain Element to ensure it exists (even if not visible)
    Page Should Contain Element    ${SIGN_IN_BUTTON}
    # Use JavaScript click since the visible button may not be directly clickable
    Execute JavaScript    var buttons = document.querySelectorAll('a[class*="nav-login"]'); if(buttons.length > 1) buttons[1].click(); else if(buttons.length > 0) buttons[0].click();
    Sleep    10s
    Wait Until Page Contains    Register    timeout=10s

Click Register Tab
    [Documentation]    Click the Register option/tab in the sign-in page
    Wait Until Element Is Visible    ${REGISTER_TAB}    timeout=10s
    Click Element    ${REGISTER_TAB}
    Sleep    10s

Fill Register Form
    [Documentation]    Fill registration form with provided details
    # Full Name
    Wait Until Element Is Visible    ${FULL_NAME}    timeout=10s
    Input Text    ${FULL_NAME}    Abhisar Sharma
    Sleep    1s

    # Country code selection - select the dropdown and set value to IN (+91)
    Wait Until Element Is Visible    ${COUNTRY_CODE}    timeout=10s
    Select From List By Value    ${COUNTRY_CODE}    ${COUNTRY_CODE_INDIA}
    Sleep    1s

    # Mobile number
    Wait Until Element Is Visible    ${MOBILE_NUMBER}    timeout=10s
    Input Text    ${MOBILE_NUMBER}    8949657244
    Sleep    1s

    # Password
    Wait Until Element Is Visible    ${PASSWORD}    timeout=10s
    Input Text    ${PASSWORD}    Abhi@jee1234
    Sleep    1s

Submit Registration
    [Documentation]    Click the Send OTP button to submit the registration
    # The button text is "Send OTP"
    Wait Until Element Is Visible    xpath=//button[contains(text(), 'Send OTP')]    timeout=10s
    Click Button    xpath=//button[contains(text(), 'Send OTP')]
    Sleep    5s
Wait For Manual OTP Entry and Login
    [Documentation]
    ...    OTP screen is now open in the browser.
    ...    Robot waits here — enter the OTP manually in the browser,
    ...    then Robot will click the Login button automatically.
    Wait Until Element Is Visible    ${OTP_INPUT}    timeout=15s
    Sleep   15s
    Log    OTP screen is ready — please enter the OTP manually in the browser.
    Wait Until Element Is Enabled    ${OTP_LOGIN_BUTTON}    timeout=120s
    Click Button    ${OTP_LOGIN_BUTTON}
    Sleep    5s


