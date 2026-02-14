*** Settings ***

Documentation    All the objects and Keywords related to Checkout Page
Library          SeleniumLibrary
Library          Collections
#Resource        ../PO/Generic.robot

*** Variables ***

${Items_Added_Title}    css:.media-body h4 a
${checkout_button}    css:.btn-success


*** Keywords ***

Verify items added in checkout page
    [Arguments]    @{Items_To_Add}
    ${Items_Added}    Get Webelements    ${Items_Added_Title}
    #@{Items_Added_Text}    Create List
    FOR    ${item}    IN    @{Items_Added}
        log    ${item.text}
        #Append To List    ${Items_Added_Text}    ${item.text}
        List Should Contain Value    ${Items_To_Add}    ${item.text}
    END
    #Lists Should Be Equal    ${Items_To_Add}    ${Items_Added_Text}
    Click Button    ${checkout_button}