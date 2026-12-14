@echo off
setlocal
if not defined LOCALAPPDATA goto error
if not exist "%~dp0override.cfg" goto error
if not exist "%~dp0ArchersLop.exe" goto error
set "APPDATA=%LOCALAPPDATA%\ArchersLop\Pruebas\@VERSION@\@PROFILE@"
set "PERFIL=%APPDATA%\ArchersLop-Prueba-@VERSION@"
if not exist "%PERFIL%\" mkdir "%PERFIL%"
if not exist "%PERFIL%\" goto error
set "ESCENARIO="
if /i "@PROFILE@"=="prestigio" set "ESCENARIO=arbol10"
if /i "@PROFILE@"=="guardado" set "ESCENARIO=arbol10"
if /i "@PROFILE@"=="atados-base" set "ESCENARIO=atados-base"
if /i "@PROFILE@"=="atados-comprados" set "ESCENARIO=atados-comprados"
if not defined ESCENARIO goto jugar
if exist "%PERFIL%\campaign-a.save" goto jugar
if exist "%PERFIL%\campaign-b.save" goto jugar
copy /b "%~dp0datos\%ESCENARIO%.save" "%PERFIL%\campaign-a.save" >nul
if errorlevel 1 goto error

:jugar
start "" /d "%~dp0" "%~dp0ArchersLop.exe" %*
exit /b %errorlevel%

:error
echo No se pudo abrir el ensayo. Extrae el ZIP completo antes de jugar.
pause
exit /b 1
