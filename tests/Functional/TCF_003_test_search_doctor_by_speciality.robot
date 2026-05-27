*** Settings ***
Library       SeleniumLibrary
Resource      ../../resource/common_resource.robot
Resource      ../../resource/pages/Search_doctor_by_speciality_page.robot
Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

TC_F_003 - Search Doctor By Speciality
    [Documentation]
    ...    Verify that a user (logged in or out) can select a city,
    ...    enter a speciality and see matching doctor results.
    Select City
    Enter Speciality
    Wait Until Page Contains    Dermatologist    timeout=15s
    Page Should Not Contain     No results found
