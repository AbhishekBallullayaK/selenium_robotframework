*** Settings ***

Documentation    validate login form
Library    SeleniumLibrary
Test Teardown    Close Browser

*** Variables ***
${Error_Message_Login}    css:.alert-danger

*** Test Cases ***

Validate Unsuccessful login
    Open the browser with the Mortgage payment url
    Fill the login form
    Wait until it checks and displays error message
    Verify the error message is correct

*** Keywords ***

Open the browser with the Mortgage payment url
    Create Webdriver    Edge
    Go To    https://rahulshettyacademy.com/loginpagePractise/

Fill the login form
    Input Text        id:username    rahulshettyacademy
    Input Password    id:password    1234788988
    Click Button      id:signInBtn

Wait until it checks and displays error message
    Wait Until Element Is Visible    ${Error_Message_Login}

Verify the error message is correct
    ${result} =     Get Text    ${Error_Message_Login}
    Should Be Equal As Strings    ${result}    Incorrect username/password.
