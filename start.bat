@echo off
setlocal
title System Optimizer Toolkit
:: ===================================================
:: Windows Launcher for System Optimizer Toolkit
:: ===================================================

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] This script is not running as Administrator.
    echo Some features like clearing Windows Temp or modifying Startup may fail.
    echo.
    set /p reqAdmin="Do you want to restart as Administrator? (Y/N): "
    if /I "%reqAdmin%"=="Y" (
        powershell -Command "Start-Process '%~f0' -Verb RunAs"
        exit /b
    )
)

:: Launch the main menu script, bypassing execution policy temporarily
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows\menu.ps1"
