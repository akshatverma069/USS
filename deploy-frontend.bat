@echo off
REM ============================================
REM Frontend Deployment Script for Windows
REM Password Manager - React Native App
REM ============================================

echo.
echo ============================================
echo   Password Manager Frontend Deployment
echo ============================================
echo.

cd /d "%~dp0"

REM Check if Node.js is installed
echo [1/4] Checking Node.js installation...
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js is not installed or not in PATH
    echo Please install Node.js 20 or higher from https://nodejs.org/
    pause
    exit /b 1
)
node --version
echo [OK] Node.js is installed
echo.

REM Check if npm is installed
echo [2/4] Checking npm installation...
npm --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] npm is not installed
    pause
    exit /b 1
)
npm --version
echo [OK] npm is installed
echo.

REM Install dependencies
echo [3/4] Installing frontend dependencies...
echo This may take a few minutes...
call npm install
if errorlevel 1 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies installed
echo.

REM Verify API configuration
echo [4/4] Verifying API configuration...
findstr /C:"192.168.43.116:8000" src\services\api.ts >nul 2>&1
if errorlevel 1 (
    echo [WARNING] API URL might not be configured correctly
    echo Please verify that src\services\api.ts points to your backend server
) else (
    echo [OK] API URL configured correctly
)
echo.

echo ============================================
echo   Deployment Complete!
echo ============================================
echo.
echo Frontend is ready to run.
echo.
echo To start the frontend:
echo   1. For Android: npm run android
echo   2. For iOS: npm run ios
echo   3. For Metro bundler: npm start
echo.
echo Make sure the backend is running first!
echo.
pause


