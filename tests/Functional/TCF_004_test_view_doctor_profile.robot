*** Settings ***
Library       SeleniumLibrary
Resource      ../../resource/common_resource.robot
Resource      ../../resource/pages/view_doctor_profile_page.robot
Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

TC_F_004 - View Doctor Profile
    [Documentation]     View Doctor Profile
    Search Orthopedician
    Click Doctor Profile Card
    Wait Until Page Contains    Experience    timeout=15s
    Page Should Not Contain     Page Not Found