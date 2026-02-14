*** Settings ***

Documentation        validate login form
Library              SeleniumLibrary
Library              Collections
Library              String
Test Setup           Open the browser with the Mortgage payment url
Test Teardown        Close Browser Session
Resource             ../PO/Generic.robot

*** Test Cases ***

Validate Parent and child window switching Functionality
    Click on the link of child window
    Verify switched to child window
    Grab the email id in child window
    Verify switched back to parent window and enter email id



*** Keywords ***

Click on the link of child window
    Click Element    css:.blinkingText
    Sleep    5

Verify switched to child window
    Switch Window    NEW
    Title Should Be    RS Academy

Grab the email id in child window
    ${text}=    Get Text    css:.red
    @{words}=    Split String    ${text}    at
    ${text_1}=    Get From List    ${words}    1
    @{words_1}=    Split String    ${text_1}
    ${email}=    Get From List    ${words_1}    0
    Set Global Variable    ${email}

Verify switched back to parent window and enter email id
    Switch Window    MAIN
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    Input Text        id:username    ${email}
    Sleep    5
