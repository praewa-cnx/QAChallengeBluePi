*** Settings ***
Library         SeleniumLibrary
Resource        ../keyword/CommonKeywords.robot
Variables       ../resources/config/configTodo.yaml
Variables       ../resources/testdata/todolist.yaml
Suite Teardown     Close Browser

*** Test Cases ***
open browser and enter the website.
    Open Browser    ${baseUrl}    chrome    

User add Todo List.
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Clothes}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Dishes}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Cook}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Mop}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Vacuum}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@id="new-task"]
    CommonKeywords.Wait until element is ready then input text            xpath=//input[@id="new-task"]    ${Cat}
    CommonKeywords.Wait until element is ready then click element         xpath=//i[@class="material-icons"]

Users click on the to-do list items to indicate that they are complete. These items include clothing, cooking, and cats.
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@type="checkbox" and @id="1"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@type="checkbox" and @id="2"]
    CommonKeywords.Wait until element is ready then click element         xpath=//input[@type="checkbox" and @id="4"]

Capture Page Screenshot.
    ${index}=    Set Variable    1
    Capture Page Screenshot    screenshots/Check Complete item-${index}.png      

User deleted items from the To-do List that were completed.
    CommonKeywords.Wait until element is ready then click element         xpath=//ul[@id="completed-tasks"]//button[@id="1"]
    CommonKeywords.Wait until element is ready then click element         xpath=//ul[@id="completed-tasks"]//button[@id="2"]
    CommonKeywords.Wait until element is ready then click element         xpath=//ul[@id="completed-tasks"]//button[@id="1"]

Capture Page Screenshot.
    ${index}=    Set Variable    2
    Capture Page Screenshot    screenshots/Incomplete-${index}.png
    [Teardown]     