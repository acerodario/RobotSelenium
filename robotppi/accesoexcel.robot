*** Settings ***
Library    DataDriver    file=pruebarobot.xlsx  sheet_name=Sheet1

*** Variables ***
${EXCEL_FILE}    pruebarobot.xlsx

*** Test Cases ***
Read Excel Data
    [Template]    Extract Data
    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
*** Keywords ***
Extract Data
    [Arguments]    ${Cedula}    ${Nombre}    ${Primer Apellido}    ${Segundo Apellido}    ${Fecha nacimiento}    ${Telefono}    ${Correo electronico}    ${Contraseña}    ${Confirmar Contraseña}
    Log    Cedula: ${Cedula}
    Log    Nombre: ${Nombre}
    Log    Primer Apellido: ${Primer Apellido}
    Log    Segundo Apellido: ${Segundo Apellido}
    Log    Fecha nacimiento: ${Fecha nacimiento}
    Log    Telefono: ${Telefono}
    Log    Correo electronico: ${Correo electronico}
    Log    Contraseña: ${Contraseña}
    Log    Confirmar Contraseña: ${Confirmar Contraseña}