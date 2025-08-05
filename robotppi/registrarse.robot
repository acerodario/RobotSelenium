*** Settings ***
Library           SeleniumLibrary
Library           ScreenCapLibrary
Library           DataDriver    file=pruebarobot.xlsx  sheet_name=Sheet1
Library           DateTime

*** Variables ***
${BROWSER}        chrome
${URL}            http://localhost:5173/

*** Test Cases ***
Navegar por el sitio y registrarse
    [Template]    Registro con Datos del Excel
    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}

*** Keywords ***
Registro con Datos del Excel
    [Arguments]    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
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
    Click Element    xpath=//a[contains(@class,'dropdown-item') and contains(text(),'Registrarse')]    # Hacer clic en el enlace 'Registrarse'
    Sleep    5s    # Esperar 5 segundos para registrarse
    Formatear y Llenar Formulario de Registro    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
    Cerrar la ventana

Iniciar Grabación de Video
    Start Video Recording    output=video.mp4

Abrir el navegador y cargar la página
    Open Browser    ${URL}    ${BROWSER}

Scroll hasta el final
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);

Cerrar la ventana
    Close Window

Formatear y Llenar Formulario de Registro
    [Arguments]    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
    ${Fecha nacimiento formateada}=    Formatear Fecha    ${Fecha nacimiento}
    Llenar Formulario de Registro    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento formateada}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}

Formatear Fecha
    [Arguments]    ${fecha}
    ${fecha formateada}=    Convert Date    ${fecha}    result_format=%d/%m/%Y
    [Return]    ${fecha formateada}

Llenar Formulario de Registro
    [Arguments]    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
    Input Text    id=inputCedula    ${Cedula}
    Input Text    id=inputNombre    ${Nombre}
    Input Text    id=inputApellido1    ${Primer Apellido}
    Input Text    id=inputApellido2    ${Segundo Apellido}
    Input Text    id=inputFechaNac    ${Fecha nacimiento}
    Input Text    id=inputTelefono    ${Telefono}
    Input Text    id=inputCorreo    ${Correo electronico}
    Input Text    id=inputContraseña1    ${Contraseña}
    Input Text    id=inputContraseña2    ${Confirmar Contraseña}
    Click Element    xpath=//button[@class='btn btn-primary' and contains(text(),'Registrar')]
    Sleep    2s    # Esperar 2 segundos después de hacer clic en el botón Registrar
