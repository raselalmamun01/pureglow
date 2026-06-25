@echo off
echo ====================================
echo   Purerelax - Local HTTP Server
echo ====================================
echo.
echo This runs a local server so fonts/icons
echo work correctly (file:// blocks fonts).
echo.
echo Opening in browser: http://localhost:8080
echo Close this window to stop the server
echo.

REM Try Python first
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Starting with Python...
    start http://localhost:8080
    python -m http.server 8080
    goto :end
)

REM Try Node.js / npx
where npx >nul 2>&1
if %errorlevel% equ 0 (
    echo Starting with Node.js http-server...
    start http://localhost:8080
    npx http-server -p 8080 --cors
    goto :end
)

REM Try PHP
where php >nul 2>&1
if %errorlevel% equ 0 (
    echo Starting with PHP...
    php -S 0.0.0.0:8080
    goto :end
)

REM Fallback: Just open index.html directly
echo No Python/Node/PHP found. Opening directly...
echo Note: Fonts may not display in Chrome via file://
echo Use Firefox or Edge instead.
start index.html

:end
pause
