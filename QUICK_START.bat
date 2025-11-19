@echo off
REM ============================================
REM Quick Start Script - Password Manager
REM Starts both backend and frontend
REM ============================================

echo.
echo ============================================
echo   Password Manager - Quick Start
echo ============================================
echo.

REM Check if backend is deployed
if not exist "backend\venv" (
    echo [WARNING] Backend not deployed yet!
    echo Running backend deployment...
    call deploy-backend.bat
    if errorlevel 1 (
        echo [ERROR] Backend deployment failed!
        pause
        exit /b 1
    )
)

REM Check if frontend is deployed
if not exist "node_modules" (
    echo [WARNING] Frontend not deployed yet!
    echo Running frontend deployment...
    call deploy-frontend.bat
    if errorlevel 1 (
        echo [ERROR] Frontend deployment failed!
        pause
        exit /b 1
    )
)

echo.
echo ============================================
echo   Starting Services
echo ============================================
echo.
echo Starting backend server in a new window...
echo.

REM Start backend in a new window
start "Password Manager Backend" cmd /k "cd /d %~dp0 && start-backend.bat"

REM Wait a bit for backend to start
timeout /t 5 /nobreak >nul

echo Starting Metro bundler in a new window...
echo.

REM Start Metro bundler in a new window
start "Password Manager Metro" cmd /k "cd /d %~dp0 && npm start"

echo.
echo ============================================
echo   Services Started!
echo ============================================
echo.
echo Backend: http://localhost:8000
echo API Docs: http://localhost:8000/docs
echo.
echo Two new windows have opened:
echo   1. Backend server window
echo   2. Metro bundler window
echo.
echo To run the app on Android/iOS:
echo   Open a new terminal and run:
echo     npm run android
echo   or
echo     npm run ios
echo.
echo Press any key to exit this window...
pause >nul


