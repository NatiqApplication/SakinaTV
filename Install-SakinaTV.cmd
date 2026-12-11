@echo off
rem SakinaTV installer: double-click this file. It runs install-sakinatv.ps1 (next to it, or the newest one from GitHub).
cd /d "%~dp0"
if exist "%~dp0install-sakinatv.ps1" (
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-sakinatv.ps1"
) else (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/NatiqApplication/SakinaTV/main/install-sakinatv.ps1 | iex"
)
echo.
pause
