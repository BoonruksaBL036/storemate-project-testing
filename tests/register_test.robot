*** Settings ***
Resource    ../resources/register_keywords.robot

*** Test Cases ***
User Can Register
    Open Browser To Home Page
    Click Login Icon
    Login Page Should Be Open
    Click Sign Up Now
    Register Page Should Be Open
    Input Username    ${USERNAME}
    Input Email       ${EMAIL}
    Input Password    ${PASSWORD}
    Input Confirm Password    ${CONFIRM PASSWORD}
    Submit Register