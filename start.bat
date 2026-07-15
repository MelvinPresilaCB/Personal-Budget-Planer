@echo off
title Personal Budget Planer - Launcher
color 0A

echo.
echo  =========================================
echo   Personal Budget Planer - Starting...
echo  =========================================
echo.

:: Check if node_modules exists
if not exist "node_modules\" (
    echo  [!] node_modules not found. Installing dependencies...
    echo.
    call npm install --ignore-scripts
    echo.
)

echo  [1/2] Starting Backend Server (port 3001)...
start "Budget Planer - Backend" cmd /k "color 0B && title Backend Server (port 3001) && node server/index.js"

:: Small delay so the backend has time to bind the port before frontend starts
timeout /t 2 /nobreak >nul

echo  [2/2] Starting Frontend Dev Server (port 5173)...
start "Budget Planer - Frontend" cmd /k "color 0E && title Frontend Dev Server (port 5173) && npm run dev"

:: Wait a moment then open the browser
timeout /t 4 /nobreak >nul

echo.
echo  Opening browser at http://localhost:5173
start http://localhost:5173

echo.
echo  =========================================
echo   Both servers are running!
echo   Backend  : http://localhost:3001
echo   Frontend : http://localhost:5173
echo  =========================================
echo.
echo  Close the Backend and Frontend windows to stop the servers.
echo.
pause
