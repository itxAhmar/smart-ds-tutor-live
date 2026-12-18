@echo off
setlocal
title Smart DS Tutor - Real-World Software Lab
cd /d "%~dp0"
echo Starting Smart DS Tutor...
echo Opening index.html in your default browser.
start "" "%~dp0index.html"
rem Fallback (if your browser blocks local files):
rem   1. Close this window.
rem   2. Open a terminal in this folder and run:  python -m http.server 8000
rem   3. Visit http://localhost:8000 in your browser.
endlocal
