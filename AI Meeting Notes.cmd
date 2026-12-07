@echo off
setlocal
title AI Meeting Notes
cd /d "%~dp0"

set "APP=%~dp0.venv\Scripts\meeting-notes.exe"
set "SETUP=%~dp0scripts\setup.ps1"

if not exist "%APP%" (
    echo ==========================================
    echo   AI Meeting Notes - First-Time Setup
    echo ==========================================
    echo.
    echo Setting up the local environment and downloading the offline speech model.
    echo This only happens once and may take a few minutes...
    echo.
    powershell -NoProfile -ExecutionPolicy Bypass -File "%SETUP%"
    if errorlevel 1 (
        echo.
        echo Setup failed. Make sure Python 3.10+ is installed ^(https://www.python.org/downloads/^)
        echo with "Add python.exe to PATH" checked, then double-click this file again.
        echo.
        pause
        exit /b 1
    )
    echo.
)

if "%~1"=="" (
    echo ==========================================
    echo   AI Meeting Notes
    echo ==========================================
    echo Starting local server... Your browser will open automatically.
    echo Keep this window open while using the app. Press Ctrl+C or close it to stop.
    echo.
)

"%APP%" %*
set "CODE=%ERRORLEVEL%"
if not "%CODE%"=="0" (
    echo.
    echo AI Meeting Notes exited with code %CODE%.
    echo.
    pause
)
exit /b %CODE%
