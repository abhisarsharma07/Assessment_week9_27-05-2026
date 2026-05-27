*** Settings ***
Library    SeleniumLibrary
Resource    ../../locators/login_page_locators.robot

*** Keywords ***
Click Sign In
    [Documentation]    Click the Sign In button using JavaScript and allow page redirect
    # Use Page Should Contain Element to ensure it exists (even if not visible)
    Page Should Contain Element    ${SIGN_IN_BUTTON}
    # Use JavaScript click since the visible button may not be directly clickable
    Execute JavaScript    var buttons = document.querySelectorAll('a[class*="nav-login"]'); if(buttons.length > 1) buttons[1].click(); else if(buttons.length > 0) buttons[0].click();
    Sleep    10s
    Wait Until Page Contains    Register    timeout=10s
Enter Mobile Number
    [Documentation]    Type the registered mobile number into the username field
    Wait Until Element Is Visible    ${Mob_Num_Field}    timeout=10s
    Input Text    ${Mob_Num_Field}    8949657244
    Sleep    1s

Enter Password
    [Documentation]    Type the password into the password field
    Wait Until Element Is Visible    ${Password_Field}    timeout=10s
    Input Text    ${Password_Field}    Abhi@jee1234
    Sleep    1s

Click Login Button
    [Documentation]    Click the Login button to submit credentials
    Wait Until Element Is Visible    ${Login_btn}    timeout=10s
    Click Button    ${Login_btn}
    Sleep    5s
