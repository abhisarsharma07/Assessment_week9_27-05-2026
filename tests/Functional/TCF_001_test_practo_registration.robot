*** Settings ***
Library    SeleniumLibrary
Resource   ../../resource/common_resource.robot
Resource   ../../resource/pages/Registration_page.robot

Suite Setup      Load Environment      #← runs once before all tests
Test Setup       Open Application      #← runs before each test case
Test Teardown    Close Application     #← runs after each test case

*** Test Cases ***
TCF_001 Practo Registration Test
    [Documentation]    Navigate to Practo, go to Sign In -> Register and fill the registration details
    Click Sign In
    Click Register Tab
    Fill Register Form
    Submit Registration
    Wait For Manual OTP Entry and Login





