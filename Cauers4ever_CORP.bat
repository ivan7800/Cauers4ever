@echo off
setlocal
set "DIR=%~dp0"
set "PS1=%DIR%Cauers4ever_CORP.ps1"
title Cauers4ever 1.1 CORP

if not exist "%PS1%" (
    echo.
    echo  [ERROR] No se encuentra Cauers4ever_CORP.ps1
    echo  Coloca ambos archivos en la misma carpeta.
    echo.
    pause & exit /b 1
)

if /I "%1"=="T" goto TEST

net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -WorkingDirectory '%DIR%' -Verb RunAs"
    exit /b
)

powershell -NoProfile -Command "Unblock-File -Path '%PS1%' -ErrorAction SilentlyContinue"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
goto FIN

:TEST
echo.
echo  ============================================
echo   Cauers4ever 1.1 CORP  -  Diagnostico
echo  ============================================
echo.
if exist "%PS1%" (echo  [OK] Archivo encontrado) else (echo  [X] NO encontrado & goto DONE)
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command ^
  "$e='Stop'; try { $null=[scriptblock]::Create((Get-Content '%PS1%' -Raw -Encoding UTF8)); Write-Host '  [OK] Sintaxis correcta' -ForegroundColor Green } catch { Write-Host ('  [X] Error L'+$_.InvocationInfo.ScriptLineNumber+': '+$_.Exception.Message) -ForegroundColor Red }"
echo.
net session >nul 2>&1
if %errorlevel% equ 0 (echo  [OK] Administrador) else (echo  [!!] Sin permisos)
echo.
powershell.exe -NoProfile -Command "Write-Host ('  PS ' + $PSVersionTable.PSVersion.ToString())"
echo.
:DONE
pause
goto FIN
:FIN
endlocal
