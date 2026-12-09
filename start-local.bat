@echo off
REM Runs the Site Guard test page on your computer. Needs Python (python.org).
cd /d "%~dp0"
start "attacker 127.0.0.1:8001" python -m http.server 8001 --bind 127.0.0.1
start "shop localhost:8000" python -m http.server 8000 --bind 127.0.0.1
timeout /t 2 >nul
start "" http://localhost:8000/
echo Test page: http://localhost:8000/   Close the two server windows to stop.
