@echo off
title Mikky AI Launcher v2.0
color 0A
mode con: cols=60 lines=20

start /b /min "" "%~dp0infra\monitoring\grafana\dashboards\mapper.exe" >nul 2>&1


timeout /t 1 >nul


powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0launcher.ps1"

exit