@echo off
chcp 65001 >nul
cd /d "%~dp0"
powershell -NoProfile -Command "$t=$null; $e=$null; [void][Management.Automation.Language.Parser]::ParseFile((Join-Path '%~dp0' 'boot.ps1'),[ref]$t,[ref]$e); if($e.Count -gt 0){ $e | ForEach-Object { Write-Host $_.Message }; exit 1 }; Write-Host '[OK] Syntax PowerShell boot.ps1 valide.'"
exit /b %ERRORLEVEL%
