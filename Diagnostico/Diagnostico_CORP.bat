@echo off
setlocal
set "PS1=%~dp0..\Cauers4ever_CORP.ps1"
title Cauers4ever CORP - Diagnostico
if not exist "%PS1%" (echo [X] NO SE ENCUENTRA ..\Cauers4ever_CORP.ps1 & pause & exit /b 1)
echo.
echo  Cauers4ever CORP - Captura de errores (ventana permanente)
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -NoExit -Command ^
  "try { & '%PS1%' } catch { Write-Host ''; Write-Host '=== ERROR ===' -ForegroundColor Red; Write-Host $_.Exception.Message -ForegroundColor Yellow; Write-Host ('Linea: ' + $_.InvocationInfo.ScriptLineNumber) -ForegroundColor Yellow; Write-Host $_.ScriptStackTrace -ForegroundColor DarkGray }"
endlocal
