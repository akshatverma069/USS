@echo off
REM ============================================
REM Backend Deployment Script for Windows
REM Password Manager API - FastAPI Backend
REM ============================================

echo.
echo ============================================
echo   Password Manager Backend Deployment
echo ============================================
echo.

cd /d "%~dp0backend"

REM Check if Python is installed
echo [1/6] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8 or higher from https://www.python.org/
    pause
    exit /b 1
)
python --version
echo [OK] Python is installed
echo.

REM Check if virtual environment exists
echo [2/6] Setting up virtual environment...
if not exist "venv" (
    echo Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo [ERROR] Failed to create virtual environment
        pause
        exit /b 1
    )
    echo [OK] Virtual environment created
) else (
    echo [OK] Virtual environment already exists
)
echo.

REM Activate virtual environment
echo [3/6] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo [ERROR] Failed to activate virtual environment
    pause
    exit /b 1
)
echo [OK] Virtual environment activated
echo.

REM Upgrade pip
echo [4/6] Upgrading pip...
python -m pip install --upgrade pip --quiet
echo [OK] Pip upgraded
echo.

REM Install dependencies
echo [5/6] Installing Python dependencies...
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies installed
echo.

REM Check if .env file exists
echo [6/6] Checking environment configuration...
if not exist ".env" (
    echo [WARNING] .env file not found. Creating from production.env...
    if exist "production.env" (
        copy production.env .env >nul
        echo [OK] .env file created from production.env
        echo [WARNING] Please review and update .env file with your configuration!
    ) else (
        echo [ERROR] production.env file not found. Cannot create .env
        pause
        exit /b 1
    )
) else (
    echo [OK] .env file exists
)
echo.

REM Display configuration
echo ============================================
echo   Deployment Complete!
echo ============================================
echo.
echo Backend is ready to start.
echo.
echo To start the backend server, run:
echo   start-backend.bat
echo.
echo Or manually:
echo   cd backend
echo   venv\Scripts\activate
echo   uvicorn app.main:app --host 0.0.0.0 --port 8000
echo.
pause


