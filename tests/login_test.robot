*** Settings ***
Resource    ../resources/register_keywords.robot
Resource    ../resources/login_keywords.robot

*** Test Cases ***
User Can Login
    Open Browser To Home Page
    Click Login Icon
    Login Page Should Be Open
    Input Login Email   ${EMAIL}
    Input Login Password    ${PASSWORD}
    Submit Login
    Home Page Should Be Open