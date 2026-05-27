*** Settings ***
Library       SeleniumLibrary
Resource      ../../resource/common_resource.robot
Resource      ../../resource/pages/Add_a_lab_test_to_cart.robot
Resource      ../../resource/pages/login_page.robot
Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

TC_F_005 - Book Lab Test And Add To Cart
    Click Sign In
    Enter Mobile Number
    Enter Password
    Click Login Button
    Click Lab Tests
    Choose Location
    Add Test To Cart
    Click Go To Cart
    Wait Until Page Contains    Cart
    Page Should Not Contain     Your cart is empty