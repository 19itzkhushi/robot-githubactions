*** Settings ***
Library    SeleniumLibrary


*** Variables ***



@{_tmp}
...    browserName: Safari,
...    platformName: MacOS Sequoia,
...    browserVersion: latest,
...    name: Delete Reservation,
...    build: RobotTest

${BROWSER}          Safari
${CAPABILITIES}     ${EMPTY.join(${_tmp})}
${USERNAME}      %{LT_USERNAME}
${ACCESS_KEY}    %{LT_ACCESS_KEY}
${REMOTE_URL}    https://${USERNAME}:${ACCESS_KEY}@hub.lambdatest.com/wd/hub




*** Test Cases ***

Delete Reservation Test

    Open Browser     https://testautoat2026.preprod-bnetwork.com/Login.aspx
    ...    browser=${BROWSER}
    ...    remote_url=${REMOTE_URL}
    ...    desired_capabilities=${CAPABILITIES}

    Maximize Browser Window
    Set Selenium Implicit Wait    9s

    Wait Until Element Is Visible    xpath=//*[@id="txtUserName"]    20s
    Input Text    xpath=//input[@id='txtUserName']     contact@testautoat.com

    Wait Until Element Is Visible    xpath=//*[@id="txtPassword"]    20s
    Input Password    xpath=//*[@id="txtPassword"]    CTA485*84at*A

    sleep  5s

    Click Button    //*[@id="submitLoginBtn"]

    Wait For Ajax Spinner To Disappear

    Delete First Reservation

    Execute Javascript    lambda-status=passed
    Execute Javascript    lambda-name=Delete Reservation

    Close All Browsers


*** Keywords ***

Wait For Ajax Spinner To Disappear

    Run Keyword And Ignore Error
    ...    Wait Until Element Is Visible
    ...    xpath=//div[@id='ctl00_ctl00_ContentPlaceHolder2_ContentPlaceHolder2_wucReservations_updateProgress']//div[@class='light-style activity-metro']
    ...    5s

    Wait Until Element Is Not Visible
    ...    xpath=//div[@id='ctl00_ctl00_ContentPlaceHolder2_ContentPlaceHolder2_wucReservations_updateProgress']//div[@class='light-style activity-metro']
    ...    90s



Delete First Reservation


    ${table_xpath}=    Set Variable    //table[contains(@id,'wucReservations_gvReservations')]

    Wait Until Element Is Visible    xpath=//table[contains(@id,'wucReservations_gvReservations')]//tr    60s

    @{rows}=    Get WebElements    xpath=//table[contains(@id,'wucReservations_gvReservations')]//tr

    ${count}=    Get Length    ${rows}


    Should Be True    ${count} > 1

    Log    Total Rows = ${count}

    FOR    ${row_index}    IN RANGE    ${count}

        Log    Current Row Index: ${row_index}

        Log To Console    count value is ${count}

        # XPath uses 1-based indexing
        ${xpath_row_index}=    Evaluate    ${row_index} + 1

        ${cells}=    SeleniumLibrary.Get WebElements    ${table_xpath}//tr[${xpath_row_index}]//td

        Log To Console      ----printing cells ${cells}

        ${cell_count}=    Get Length    ${cells}

        Log    Row ${xpath_row_index} has ${cell_count} cells

    END


    Click Element
    ...    xpath=(//table[contains(@id,'wucReservations_gvReservations')]//tr)[2]//a[contains(@class,'delete') or contains(@title,'Delete')]

    Run Keyword And Ignore Error
    ...    Wait Until Element Is Visible
    ...    xpath=//div[contains(@class,'jconfirm-type-blue')]//div[@class='jconfirm-buttons']//button[contains(@class,'btn-default')]
    ...    15s

    Run Keyword And Ignore Error
    ...    Click Button
    ...    xpath=//div[contains(@class,'jconfirm-type-blue')]//div[@class='jconfirm-buttons']//button[contains(@class,'btn-default')]

    Wait For Ajax Spinner To Disappear