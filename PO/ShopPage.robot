*** Settings ***

Documentation    All the objects and Keywords related to Shop Page
Library          SeleniumLibrary
Library          Collections
Resource        Generic.robot

*** Variables ***

${Checkout_link}        xpath://a[contains(text(), 'Checkout')]
${Items_Titles}           css:.card-title


*** Keywords ***

Wait until the Element is visible in the page
    Wait until Element locator is visible in the page    ${Checkout_link}

Verify the Item text in shopping page
    @{expected_items} =    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements} =    Get Webelements    ${Items_Titles}
    @{actual_items} =    Create List
    FOR    ${element}    IN    @{elements}
        Log    ${element.text}
        Append To List    ${actual_items}    ${element.text}
    END
    Lists Should Be Equal    ${expected_items}    ${actual_items}

Select Item
    [Arguments]    ${item_name}
    ${elements} =    Get Webelements    ${Items_Titles}
    ${index}    Set Variable    1
    FOR    ${element}    IN    @{elements}
        Exit For Loop If    '${item_name}' == '${element.text}'
        ${index}=    Evaluate    ${index} + 1
    END
    Click Button    xpath:(//div[@class='card-footer'])[${index}]/button
    Sleep    5