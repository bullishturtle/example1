@echo off
REM ============================================
REM   GoodBoy.AI - One-Click Launcher
REM   Starts both Backend and Frontend
REM ============================================

title GoodBoy.AI Launcher

REM Fix: Change to the directory where this script is located
pushd "%~dp0"

echo.
echo ========================================
echo    GoodBoy.AI - Bathy is waking up...
echo ========================================
echo.
echo    Working directory: %CD%
echo.

REM Check for Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found! Please install Python 3.10+
    echo Download from: https://www.python.org/downloads/
    pause
    exit /b 1
)

REM Check for Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js not found! Please install Node.js 18+
    echo Download from: https://nodejs.org/
    pause
    exit /b 1
)

REM Install Python dependencies
echo [1/4] Installing Python dependencies...
pip install fastapi uvicorn gpt4all pydantic --quiet

REM Install Node dependencies
echo [2/4] Installing Node dependencies...
call npm install --silent

REM Start Backend in new window with proper directory
echo [3/4] Starting Bathy's brain (Python backend)...
start "GoodBoy Backend" cmd /k "pushd "%~dp0" && cd scripts && python -m uvicorn backend.main:app --host 127.0.0.1 --port 8000"

REM Wait for backend to start
echo Waiting for backend to initialize...
timeout /t 5 /nobreak >nul

REM Start Frontend with proper directory
echo [4/4] Starting Bathy's face (Next.js frontend)...
start "GoodBoy Frontend" cmd /k "pushd "%~dp0" && npm run dev"

REM Wait and open browser
timeout /t 3 /nobreak >nul
echo.
echo ========================================
echo    Bathy is ONLINE!
echo ========================================
echo.
echo    Frontend: http://localhost:3000
echo    Backend:  http://127.0.0.1:8000
echo.
echo    Opening browser...
start http://localhost:3000

echo.
echo Press any key to close this launcher (servers will keep running)
pause >nul
popd
