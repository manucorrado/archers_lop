@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined LOCALAPPDATA goto error
if not exist "%~dp0override.cfg" goto error
if not exist "%~dp0ArchersLop.exe" goto error
set "CONTINUAR="
set "OPCIONES="
if "%~1"=="" goto preparar
if /i "%~1"=="continuar" set "CONTINUAR=1"
if defined CONTINUAR goto modo
if /i "%~1"=="reiniciar" goto modo
if /i "%~1"=="restartear" goto modo
if /i "%~1"=="--headless" goto opciones
echo Uso: %~nx0 [reiniciar ^| continuar]
exit /b 2

:modo
shift /1
:opciones
if "%~1"=="" goto preparar
set OPCIONES=%OPCIONES% %1
shift /1
goto opciones

:preparar
set "APPDATA=%LOCALAPPDATA%\ArchersLop\Pruebas\@VERSION@\@PROFILE@"
set "PERFIL=%APPDATA%\ArchersLop-Prueba-@VERSION@"
if not exist "%PERFIL%\" mkdir "%PERFIL%"
if not exist "%PERFIL%\" goto error
if defined CONTINUAR if exist "%PERFIL%\campaign-a.save" goto jugar
if defined CONTINUAR if exist "%PERFIL%\campaign-b.save" goto jugar

set "ESCENARIO="
if /i "@PROFILE@"=="prestigio" set "ESCENARIO=arbol10"
if /i "@PROFILE@"=="guardado" set "ESCENARIO=arbol10"
if /i "@PROFILE@"=="atados-base" set "ESCENARIO=atados-base"
if /i "@PROFILE@"=="atados-intermedio" set "ESCENARIO=atados-intermedio"
if /i "@PROFILE@"=="atados-comprados" set "ESCENARIO=atados-comprados"
rem Stage the fixture before touching either checkpoint of the current attempt.
if defined ESCENARIO (
    copy /b /y "%~dp0datos\%ESCENARIO%.save" "%PERFIL%\inicio.tmp" >nul
    if errorlevel 1 goto error
)
rem Godot loads the newest of A and B. Keep preferences and records separate.
for %%F in (campaign-a.save campaign-b.save) do (
    if exist "%PERFIL%\%%F" (
        move /y "%PERFIL%\%%F" "%PERFIL%\%%F.anterior" >nul
        if errorlevel 1 goto error
    )
)
if defined ESCENARIO (
    move /y "%PERFIL%\inicio.tmp" "%PERFIL%\campaign-a.save" >nul
    if errorlevel 1 goto error
)

:jugar
start "" /d "%~dp0" "%~dp0ArchersLop.exe" %OPCIONES%
exit /b %errorlevel%

:error
echo No se pudo preparar el ensayo. Cerra el juego y extrae el ZIP completo.
pause
exit /b 1
