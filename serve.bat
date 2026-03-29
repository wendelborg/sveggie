@echo off
cd /d "%~dp0"
echo Serving at http://localhost:8000
powershell -Command "Start-Process 'http://localhost:8000/viewer.html'; python -m http.server 8000"
