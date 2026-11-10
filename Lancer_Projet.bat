@echo off
chcp 65001 >nul
title WinPE_SAM_Bypass - Documentation & Verification
cd /d "%~dp0"
echo ======================================================
echo   WinPE_SAM_Bypass (Execution WinPE uniquement)
echo ======================================================
echo 1. Lire README.md
echo 2. Inspecter boot.ps1
echo 3. Quitter
set /p c="Choix [1-3] : "
if "%c%"=="1" start notepad README.md
if "%c%"=="2" start notepad boot.ps1
exit /b 0
