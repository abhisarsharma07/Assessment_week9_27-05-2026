*** Variables ***
# Base URL
${URL}    https://www.practo.com/

# Top navigation Sign In button (accurate selector from inspection)
${SIGN_IN_BUTTON}    xpath=//a[contains(@class, 'nav-login')]

# Register tab inside the Sign-in modal
${REGISTER_TAB}    xpath=//a[text()='Register']

# Registration form fields (verified selectors)
${FULL_NAME}    xpath=//input[@name='name']
${MOBILE_NUMBER}    xpath=//input[@name='mobile']
${COUNTRY_CODE}    xpath=//select[@class='countryCode']
${PASSWORD}    xpath=//input[@name='password']
${CREATE_ACCOUNT_BUTTON}    xpath=//button[@type='submit'] | xpath=//button[contains(@value, 'signup')]
# Otp input
${OTP_INPUT}          xpath=//input[@name='mobile_token']
${OTP_LOGIN_BUTTON}   xpath=//button[@id='patientregisterOTP']
# Country code value for India
${COUNTRY_CODE_INDIA}    IN

