*** Settings ***

Documentation    All the objects and Keywords related to Landing Page
Library          SeleniumLibrary
Resource        Generic.robot


*** Variables ***

${username_field}    id:username
${password_field}    id:password
${User_Radio_Button}    xpath://input[@value='user']
${Change_To_User_Popup}    css:.modal-body
${Okay_Button}    id:okayBtn
${Dropdown_Menu}    css:.form-control
${Terms_Checkbox}    id:terms
${sign_in_button}    id:signInBtn
${Error_Message_Login}    css:.alert-danger

*** Keywords ***

Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text        ${username_field}    ${username}
    Input Password    ${password_field}    ${password}
    Click Button      ${sign_in_button}
    
Fill the login form and select user option
    Input Text        ${username_field}   ${user_name}
    Input Password    ${password_field}    ${valid_password} 
    Click Element     ${User_Radio_Button}
    Wait Until Element Is Visible    ${Change_To_User_Popup}
    Click Element     ${Okay_Button}
    Click Element     ${Okay_Button}
    Wait Until Element Is Not Visible    ${Change_To_User_Popup}
    Select From List By Value    ${Dropdown_Menu}     teach
    Select Checkbox    ${Terms_Checkbox}
    Checkbox Should Be Selected    ${Terms_Checkbox}
    Click Button      ${sign_in_button}

Verify the error message is correct
    ${result} =     Get Text    ${Error_Message_Login}
    Should Be Equal As Strings    ${result}    Incorrect username/password.

Wait until the Element is visible in the page
    Wait until Element locator is visible in the page    ${Error_Message_Login}