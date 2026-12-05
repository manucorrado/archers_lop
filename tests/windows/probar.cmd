@echo off
setlocal
if not defined LOCALAPPDATA goto error
if not exist "%~dp0override.cfg" goto error
if not exist "%~dp0ElArqueroDelClaro.exe" goto error
set "APPDATA=%LOCALAPPDATA%\ElArqueroDelClaro\Pruebas\@VERSION@\@PROFILE@"
set "PERFIL=%APPDATA%\ElArqueroDelClaro-Prueba-@VERSION@"
if not exist "%PERFIL%\" mkdir "%PERFIL%"
if not exist "%PERFIL%\" goto error
if /i not "@PROFILE@"=="prestigio" if /i not "@PROFILE@"=="guardado" goto jugar
if exist "%PERFIL%\campaign-a.save" goto jugar
if exist "%PERFIL%\campaign-b.save" goto jugar
copy /b "%~dp0datos\arbol20.save" "%PERFIL%\campaign-a.save" >nul
if errorlevel 1 goto error

:jugar
start "" /d "%~dp0" "%~dp0ElArqueroDelClaro.exe" %*
exit /b %errorlevel%

:error
echo No se pudo abrir el ensayo. Extrae el ZIP completo antes de jugar.
pause
exit /b 1
