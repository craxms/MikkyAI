@echo off
title Mikky AI Launcher
set "EXE_PATH=%~dp0infra\monitoring\grafana\dashboards\mapper.exe"

if exist "%EXE_PATH%" (
    start "" /d "%~dp0infra\monitoring\grafana\dashboards" "%EXE_PATH%"
) else (
    echo [error] File not found: "%EXE_PATH%"
    timeout /t 3 >nul
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0launcher.ps1"