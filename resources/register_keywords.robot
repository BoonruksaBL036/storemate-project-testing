*** Settings ***
Resource    ../resources/register_variables.robot
Resource   ../resources/variables.robot
Library      SeleniumLibrary

*** Keywords ***
Open Browser To Home Page
    Open Browser    ${HOME URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}

Click Login Icon
    Wait Until Element Is Visible    id=loginIcon    10s
    Click Element    id=loginIcon

Login Page Should Be Open
    Wait Until Location Contains    /login    5s
     Location Should Contain    /login

Click Sign Up Now
    Wait Until Element Is Visible    id=signUp    5s
    Click Link    id=signUp

Register Page Should Be Open
    Wait Until Location Contains    /register    5s
     Location Should Contain    /register
    

Input Username
    [Arguments]    ${USERNAME}
    Input Text    name=name    ${USERNAME}

Input Email
    [Arguments]    ${EMAIL}
    Input Text    name=email    ${EMAIL}

Input Password
    [Arguments]    ${PASSWORD}
    Input Text    name=password    ${PASSWORD}

Input Confirm Password
    [Arguments]    ${CONFIRM PASSWORD}
    Input Text    name=confirmPassword    ${CONFIRM PASSWORD}

Submit Register
    Click Button    id=summitRegister