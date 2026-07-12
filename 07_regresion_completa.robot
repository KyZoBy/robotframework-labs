*** Settings ***
Documentation     Suite de regresion integradora que combina pruebas de API (reqres.in)
...               y una prueba de UI (Swag Labs) en una sola ejecucion.
Library           RequestsLibrary
Library           Collections
Library           SeleniumLibrary
Resource          login_page.resource

Suite Setup       Preparar Entorno De Regresion
Suite Teardown    Limpiar Entorno De Regresion

Test Tags         regresion

*** Variables ***
# --- API ---
${BASE_URL}     https://reqres.in/api
${API_KEY}      free_user_3GOPhhDpwgnHEErHYexYHuqXpYN
# --- UI ---
${UI_URL}       https://www.saucedemo.com
${BROWSER}      chrome

*** Test Cases ***
API - Obtener Lista De Usuarios
    [Documentation]    Verifica que el endpoint de usuarios responda 200.
    ${response}=    GET On Session    reqres    url=/users    params=page=2
    Status Should Be    200    ${response}

API - Crear Nuevo Usuario
    [Documentation]    Verifica que se pueda crear un usuario (201) y valida el nombre.
    &{payload}=    Create Dictionary    name=Carlos    job=QA Engineer
    ${response}=    POST On Session    reqres    url=/users    json=${payload}
    Status Should Be    201    ${response}
    Should Be Equal    ${response.json()}[name]    Carlos

UI - Login Exitoso En Swag Labs
    [Documentation]    Abre el navegador, inicia sesion con un usuario valido y verifica el acceso.
    Open Browser    ${UI_URL}    ${BROWSER}
    Set Window Size    1920    1080
    Ingresar Credenciales    standard_user    secret_sauce
    Wait Until Page Contains    Products    timeout=20s
    [Teardown]    Close Browser

*** Keywords ***
Preparar Entorno De Regresion
    [Documentation]    Crea los headers y la sesion HTTP que usaran los casos de API.
    ${headers}=    Create Dictionary
    IF    '${API_KEY}' != ''
        Set To Dictionary    ${headers}    x-api-key=${API_KEY}
    END
    Create Session    reqres    ${BASE_URL}    headers=${headers}

Limpiar Entorno De Regresion
    [Documentation]    Cierra sesiones HTTP y cualquier navegador que haya quedado abierto.
    Delete All Sessions
    Close All Browsers
