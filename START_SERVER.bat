@echo off
echo Installing dependencies...
call npm install
if %errorlevel% neq 0 (
    echo.
    echo ERROR: npm install failed. Please make sure Node.js is installed.
    echo Download Node.js from https://nodejs.org/
    pause
    exit /b 1
)
echo.
echo Starting development server...
call npm run dev

