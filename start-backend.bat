@echo off
REM ============================================
REM Start Backend Server
REM Password Manager API - FastAPI Backend
REM ============================================

echo.
echo ============================================
echo   Starting Password Manager Backend API
echo ============================================
echo.

cd /d "%~dp0backend"

REM Check if virtual environment exists
if not exist "venv" (
    echo [ERROR] Virtual environment not found!
    echo Please run deploy-backend.bat first to set up the backend.
    pause
    exit /b 1
)

REM Activate virtual environment
call venv\Scripts\activate.bat

REM Check if .env exists
if not exist ".env" (
    echo [WARNING] .env file not found!
    echo Please create .env file with your configuration.
    pause
    exit /b 1
)

echo.
echo Starting FastAPI server...
echo.
echo Server will be available at:
echo   - Local:    http://localhost:8000
echo   - Network:  http://192.168.43.116:8000
echo   - Docs:     http://localhost:8000/docs
echo.
echo Press Ctrl+C to stop the server
echo.
echo ============================================
echo.

REM Start the server
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

pause


