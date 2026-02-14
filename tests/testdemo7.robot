*** Settings ***

Documentation        validate login form
Library              SeleniumLibrary
Library              Collections
Library              ../customLibraries/Shop.py
Test Setup           Open the browser with the Mortgage payment url
Test Teardown        Close Browser Session
Resource             ../PO/Generic.robot
Resource             ../PO/LandingPage.robot
Resource             ../PO/ShopPage.robot
Resource             ../PO/CheckoutPage.robot
Resource             ../PO/PurchasePage.robot

*** Variables ***


#${Item_To_Select}         Blackberry
@{product_list}    Samsung Note 8    Blackberry    Nokia Edge
${country_name}    India

*** Test Cases ***

#Validate Unsuccessful login
#    LandingPage.Fill the login form    ${user_name}    ${invalid_password}
#    LandingPage.Wait until the Element is visible in the page
#    LandingPage.Verify the error message is correct
    
Validate Items displayed in the shopping page
    LandingPage.Fill The Login Form    ${user_name}    ${valid_password}
    ShopPage.Wait until the Element is visible in the page
    ShopPage.Verify the Item text in shopping page
#    Select Item    ${Item_To_Select}
    Add Item To Cart And Checkout    ${product_list}
    Sleep    10
    CheckoutPage.Verify items added in checkout page    @{product_list}
    PurchasePage.Enter country name and Click terms and conditions    ${country_name}
    PurchasePage.Click Purchase button and verify the success message
