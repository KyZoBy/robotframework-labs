*** Settings ***
Library     SeleniumLibrary
Resource    ../login_page.resource
Suite Setup       Abrir Sitio En Incognito
Suite Teardown    Close Browser
Test Template     Validar Intento De Login
 
*** Test Cases ***           USUARIO              CLAVE            RESULTADO_ESPERADO
Usuario estandar             standard_user        secret_sauce     exito
Usuario bloqueado            locked_out_user      secret_sauce     error
Clave incorrecta             standard_user        clave_invalida   error
Usuario vacio                ${EMPTY}             secret_sauce     error
 
*** Keywords ***
Abrir Sitio En Incognito
    ${options}=    Evaluate    __import__('selenium.webdriver', fromlist=['ChromeOptions']).ChromeOptions()
    Call Method    ${options}    add_argument    --incognito
    Open Browser    https://www.saucedemo.com    chrome    options=${options}

Agregar Producto Al Carrito
    ${producto}=    Set Variable    Sauce Labs Backpack
    ${boton_agregar}=    Set Variable    id:add-to-cart-sauce-labs-backpack
    # Agregue el producto 'Sauce Labs Backpack' al carrito usando su botón correspondiente (id:add-to-cart-sauce-labs-backpack).  
    # Use al menos un Keyword personalizado adicional creado por el estudiante.
    Click Button    ${boton_agregar}
    Verificar Cantidad Del Carrito    1

Verificar Cantidad Del Carrito
    [Arguments]    ${cantidad}
    Wait Until Element Is Visible    css:span.shopping_cart_badge    timeout=5s
    Element Text Should Be    css:span.shopping_cart_badge    ${cantidad}
    sleep  3s
    
Validar Intento De Login
    [Arguments]    ${usuario}    ${clave}    ${resultado}
    Go To    https://www.saucedemo.com
    Ingresar Credenciales    ${usuario}    ${clave}
    IF    '${resultado}' == 'exito'
        Wait Until Page Contains    Products
        Agregar Producto Al Carrito
    ELSE
        Wait Until Element Is Visible    css:h3[data-test='error']    timeout=10s
    END
           
