@echo off
echo ========================================
echo Starting Travel Platform - FRONTEND
echo ========================================
echo.

cd /d "%~dp0frontend"

echo Checking node_modules...
if not exist "node_modules\" (
    echo Installing dependencies...
    echo This may take a few minutes...
    call npm install
    echo Dependencies installed!
    echo.
)

echo.
echo ========================================
echo Starting Next.js server...
echo Frontend will be available at:
echo http://localhost:3000
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev
