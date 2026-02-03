*** Settings ***
Resource    ../resources/register_variables.robot
Resource   ../resources/variables.robot
Library      SeleniumLibrary

*** Keywords ***
Input Login Email
    [Arguments]    ${EMAIL}
    Input Text    name=email    ${EMAIL}

Input Login Password
    [Arguments]    ${PASSWORD}
    Input Text    name=password    ${PASSWORD}

Submit Login
    Click Button    id=loginButton

Home Page Should Be Open
    Wait Until Location Contains    ${SERVER}    5s