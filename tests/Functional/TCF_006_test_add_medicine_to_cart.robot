*** Settings ***
Library       SeleniumLibrary
Resource   ../../resource/common_resource.robot
#Resource    ../../resource/pages/Registration_page.robot
Resource      ../../resource/pages/Search_doctor_by_speciality_page.robot
Resource      ../../resource/pages/view_doctor_profile_page.robot
Resource     ../../resource/pages/login_page.robot
Resource     ../../resource/pages/Add_medicines_to_cart.robot
Suite Setup      Load Environment
Test Setup       Open Application
Test Teardown    Close Application

*** Test Cases ***

TC_F_006 - Add Medicine To Cart After Login
    [Documentation]
    ...    Steps:
    ...      1. Login with existing credentials
    ...      2. Click profile dropdown
    ...      3. Click My Medicine Order
    ...      4. Click Order Medicine
    ...      5. Click Skin section
    ...      6. Click Acne Care subcategory
    ...      7. Add medicine to cart
    ...      8. Click + button twice to increase quantity to 3
    ...      9. Click View Cart
    ...     10. Verify cart page loads with medicine added
    Click Sign In
    Enter Mobile Number
    Enter Password
    Click Login Button
    Page Should Not Contain    Invalid credentials
    Click Login Dropdown
    Click My Medicine Order
    Click Order Medicine
    Click Skin Section
