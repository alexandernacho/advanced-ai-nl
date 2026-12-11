@echo off
rem Dubbelklik dit bestand om T01-T10 naar het lokale model te sturen (zonder internet).
cd /d "%~dp0.."
powershell -NoProfile -ExecutionPolicy Bypass -File "build\lokaal-run.ps1"
echo.
pause
