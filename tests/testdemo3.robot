*** Settings ***

Documentation        validate login form
Library              SeleniumLibrary
Library              Collections
Test Setup           Open the browser with the Mortgage payment url
Test Teardown        Close Browser Session
Resource             ../PO/Generic.robot
Resource             ../PO/LandingPage.robot

*** Test Cases ***

Validate Login form filling
    LandingPage.Fill the login form and select user option

