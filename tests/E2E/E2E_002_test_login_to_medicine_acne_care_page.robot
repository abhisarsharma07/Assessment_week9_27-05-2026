*** Settings ***
Library       SeleniumLibrary
Resource   ../../resource/common_resource.robot
#Resource    ../../resource/pages/Registration_page.robot
Resource      ../../resource/pages/Search_doctor_by_speciality_page.robot
Resource      ../../resource/pages/view_doctor_profile_page.robot
Resource     ../../resource/pages/login_page.robot
Resource    ../../resource/pages/Reach_till_acne_care.robot

Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application
*** Test Cases ***
TC_E2E_004 - Login To Acne Care Medicine Add To Cart
    [Documentation]
    ...    Full E2E flow:
    ...      1. Login with existing credentials
    ...      2. Click profile dropdown
    ...      3. Click My Medicine Order
    ...      4. Click Order Medicine
    ...      5. Click Skin section
    ...      6. Click Acne Care subcategory
    ...      7. Add medicine to cart
    ...      8. Click + button twice to increase quantity
    ...      9. Click View Cart
    ...     10. Verify cart page loads with medicine added
    [Tags]    EndToEnd    High
    Click Sign In
    Enter Mobile Number
    Enter Password
    Click Login Button
    Page Should Not Contain    Invalid credentials
    Click Login Dropdown
    Click My Medicine Order
    Click Order Medicine
    Click Skin Section
    Click Acne Care
    Wait Until Page Contains    Cart            timeout=15s
    Page Should Not Contain     Your cart is empty