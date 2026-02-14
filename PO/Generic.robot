*** Settings ***

Documentation    This file is used to declare reusable Variables and Keywords
Library          SeleniumLibrary


*** Variables ***

${user_name}           rahulshettyacademy
${invalid_password}    1234788988
${valid_password}      Learning@830$3mK2
${url}                 https://rahulshettyacademy.com/loginpagePractise/
*** Keywords ***

Open the browser with the Mortgage payment url
    Create Webdriver    Edge
    Go To    ${url}
    Maximize Browser Window

Close Browser Session
    Close Browser

Wait until Element locator is visible in the page
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}