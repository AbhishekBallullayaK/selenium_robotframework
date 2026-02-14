*** Settings ***

Documentation        validate login form
Library              SeleniumLibrary
Library              Collections
Test Setup           Open the browser with the Mortgage payment url
Test Teardown        Close Browser Session
Resource             ../PO/Generic.robot
Resource             ../PO/LandingPage.robot
Resource             ../PO/ShopPage.robot

*** Variables ***

${Item_To_Select}         Blackberry

*** Test Cases ***

Validate Unsuccessful login
    LandingPage.Fill the login form    ${user_name}    ${invalid_password}
    LandingPage.Wait until the Element is visible in the page
    LandingPage.Verify the error message is correct
    
Validate Items displayed in the shopping page
    LandingPage.Fill The Login Form    ${user_name}    ${valid_password}
    ShopPage.Wait until the Element is visible in the page
    ShopPage.Verify the Item text in shopping page
    ShopPage.Select Item    ${Item_To_Select}
    Sleep    5