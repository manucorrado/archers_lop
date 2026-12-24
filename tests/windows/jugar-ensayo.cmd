@echo off
setlocal
if not "%~1"=="dano" if not "%~1"=="produccion" exit /b 2
set "ARCHER_TRIAL=%~1"
for %%I in ("%~dp0..\..") do set "root=%%~fI"
set "engine=%USERPROFILE%\Documents\Godot_v4.7.2-stable_win64_console.exe"
if not exist "%engine%" set "engine=godot.exe"
set "ARCHER_QA_DIR=%root%\build\ensayo-demo\%ARCHER_TRIAL%\local"
if "%~2"=="--smoke" set "ARCHER_QA_DIR=%root%\build\qa\ensayo-demo\%ARCHER_TRIAL%\local"
if not exist "%ARCHER_QA_DIR%\" mkdir "%ARCHER_QA_DIR%"
if not exist "%ARCHER_QA_DIR%\" goto fail
set "APPDATA=%ARCHER_QA_DIR%"
set "LOCALAPPDATA=%ARCHER_QA_DIR%"
echo Perfil y registro local de %ARCHER_TRIAL% en "%ARCHER_QA_DIR%"
if "%~2"=="--smoke" (
    "%engine%" --headless --fixed-fps 60 --path "%root%" --log-file "%ARCHER_QA_DIR%\godot.log" res://tests/windows/demo_trial.tscn -- --smoke
) else (
    "%engine%" --path "%root%" --log-file "%ARCHER_QA_DIR%\godot.log" res://tests/windows/demo_trial.tscn
)
if not errorlevel 1 exit /b 0
:fail
echo No se pudo abrir la prueba. Revisa Godot 4.7.2 y la carpeta de registro.
if not "%~2"=="--smoke" pause
exit /b 1
