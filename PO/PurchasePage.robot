*** Settings ***

Documentation    All the objects and Keywords related to Purchase Page
Library          SeleniumLibrary
Library          Collections
Resource        Generic.robot


*** Variables ***

${country_textbox}    id:country
${purchase_button}    css:.btn-success
${success_message}    css:.alert-success
${Terms_And_Conditions}    css:.checkbox label


*** Keywords ***

Enter country name and Click terms and conditions
    [Arguments]        ${country_name}
    Input Text    ${country_textbox}    ${country_name}
    Sleep    5
    Wait until Element locator is visible in the page    xpath://a[text()='${country_name}']
    Click Element    xpath://a[text()='${country_name}']
    Sleep    5
    Click Element    ${Terms_And_Conditions}

Click Purchase button and verify the success message 
    Click Element    ${purchase_button}
    ${message}    Get Text    ${success_message}
    Should Contain    ${message}    Success! Thank you! Your order will be delivered in next few weeks