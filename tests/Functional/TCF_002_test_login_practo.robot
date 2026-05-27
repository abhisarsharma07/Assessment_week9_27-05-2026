*** Settings ***
Library    SeleniumLibrary
Resource    ../../resource/common_resource.robot
Resource    ../../resource/pages/login_page.robot

Suite Setup      Load Environment      #← runs once before all tests
Test Setup       Open Application      #← runs before each test case
Test Teardown    Close Application     #← runs after each test case

*** Test Cases ***
TCF_002 Practo Login Test
    [Documentation]    Navigate to Practo, go to Sign In and login with registered credentials
    Click Sign In
    Enter Mobile Number
    Enter Password
    Click Login Button
