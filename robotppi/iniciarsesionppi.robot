*** Settings ***
Library           SeleniumLibrary
Library           ScreenCapLibrary
Library           DataDriver    file=pruebarobot.xlsx  sheet_name=Sheet1

*** Variables ***
${BROWSER}        chrome
${URL}            http://localhost:5173/

*** Test Cases ***
Navegar por el sitio y cerrar
    [Template]    Iniciar Sesión con Datos del Excel
    ${Correo electronico}    ${Contraseña}

*** Keywords ***
Iniciar Sesión con Datos del Excel
    [Arguments]    ${Correo electronico}    ${Contraseña}
    Iniciar Grabación de Video
    Abrir el navegador y cargar la página
    Click Element    xpath=//a[contains(text(),'Inicio')]    # Hacer clic en el enlace 'Inicio'
    Sleep    3s    # Esperar 3 segundos
    Click Element    xpath=//a[contains(text(),'Contacto')]    # Hacer clic en el enlace 'Contacto'
    Sleep    3s    # Esperar 3 segundos
    Click Element    xpath=//a[contains(text(),'Conocenos')]    # Hacer clic en el enlace 'Conócenos'
    Scroll hasta el final
    Sleep    3s    # Esperar 3 segundos
    Click Element    xpath=//a[@class='nav-link dropdown-toggle']    # Hacer clic en el enlace con la clase 'nav-link dropdown-toggle'
    Sleep    3s    # Esperar 3 segundos
    Click Element    xpath=//a[contains(@class,'dropdown-item') and contains(text(),'Iniciar sesión')]    # Hacer clic en el enlace 'Iniciar sesión'
    Sleep    3s    # Esperar 3 segundos
    Llenar y Enviar Formulario de Inicio de Sesión    ${Correo electronico}    ${Contraseña}
    Esperar y Confirmar Inicio Exitoso
    Esperar Redirección y Cerrar

Iniciar Grabación de Video
    Start Video Recording    output=video.mp4

Abrir el navegador y cargar la página
    Open Browser    ${URL}    ${BROWSER}

Scroll hasta el final
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);

Cerrar la ventana
    Close Window

Llenar y Enviar Formulario de Inicio de Sesión
    [Arguments]    ${Correo electronico}    ${Contraseña}
    Input Text    id=inputCorreoL    ${Correo electronico}
    Input Text    id=inputPass    ${Contraseña}
    Click Element    xpath=//input[@class='btn btn-primary' and @value='ingresar']
    Sleep    3s    # Esperar 3 segundos para que se procese el inicio de sesión

Esperar y Confirmar Inicio Exitoso
    Wait Until Element Is Visible    xpath=//button[@class='swal2-confirm swal2-styled' and text()='OK']    timeout=10s
    Click Element    xpath=//button[@class='swal2-confirm swal2-styled' and text()='OK']

Esperar Redirección y Cerrar
    Sleep    5s    # Esperar 10 segundos para la redirección
    Cerrar la ventana
