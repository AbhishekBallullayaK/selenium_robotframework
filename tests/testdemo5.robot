*** Settings ***

Documentation        validate login form
Library              SeleniumLibrary
Library              Collections
Test Setup           Open the browser with the Mortgage payment url
Test Teardown        Close Browser Session
Resource             ../PO/Generic.robot
Test Template        Validate Unsuccessful login

*** Variables ***
${Error_Message_Login}    css:.alert-danger
${Checkout_Button}        xpath://a[contains(text(), 'Checkout')]
${Items_Titles}           css:.card-title
${Item_To_Select}         Blackberry

*** Test Cases ***    username            password
Invalid Username      abhi                Learning@830$3mK2    
Invalid Password      rahulshettyacademy  1234455899
Special character     abhi#*()            123#%90***


    
#Validate Items displayed in the shopping page
#    Fill The Login Form    ${user_name}    ${valid_password}
#    Wait until the Element is visible in the page    ${Checkout_Button}
#    Verify the Item text in shopping page
#    Select Item    ${Item_To_Select}


*** Keywords ***
Validate Unsuccessful login
    [Arguments]    ${username}    ${password}
    Fill the login form    ${username}    ${password}
    Wait until the Element is visible in the page    ${Error_Message_Login}
    Verify the error message is correct

Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button      id:signInBtn

Wait until the Element is visible in the page
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}

Verify the error message is correct
    ${result} =     Get Text    ${Error_Message_Login}
    Should Be Equal As Strings    ${result}    Incorrect username/password.

#Verify the Item text in shopping page
#    @{expected_items} =    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
#    ${elements} =    Get Webelements    ${Items_Titles}
#    @{actual_items} =    Create List
#    FOR    ${element}    IN    @{elements}
#        Log    ${element.text}
#        Append To List    ${actual_items}    ${element.text}
#    END
#    Lists Should Be Equal    ${expected_items}    ${actual_items}
#
#Select Item
#    [Arguments]    ${item_name}
#    ${elements} =    Get Webelements    ${Items_Titles}
#    ${index}    Set Variable    1
#    FOR    ${element}    IN    @{elements}
#        Exit For Loop If    '${item_name}' == '${element.text}'
#        ${index}=    Evaluate    ${index} + 1
#    END
#    Click Button    xpath:(//div[@class='card-footer'])[${index}]/button
#    Sleep    5