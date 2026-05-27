*** Settings ***
Library       SeleniumLibrary
Resource   ../../resource/common_resource.robot
#Resource    ../../resource/pages/Registration_page.robot
Resource      ../../resource/pages/Search_doctor_by_speciality_page.robot
Resource      ../../resource/pages/view_doctor_profile_page.robot
Resource     ../../resource/pages/login_page.robot

Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***
TC_E2E_002 - Existing User Login To Doctor Search And Profile View
    [Documentation]
    ...    Full E2E flow:
    ...      1. Login with existing credentials
    ...      2. Select city as Delhi
    ...      3. Search for Orthopedician
    ...      4. Click on a doctor profile card
    ...      5. Verify doctor profile page loads
    Click Sign In
    Enter Mobile Number
    Enter Password
    Click Login Button
    Page Should Not Contain    Invalid credentials
    Select City
    Search Orthopedician
    Wait Until Page Contains    Orthopedician    timeout=15s
    Click Doctor Profile Card
    Wait Until Page Contains    Experience       timeout=15s
    Page Should Not Contain     Page Not Found