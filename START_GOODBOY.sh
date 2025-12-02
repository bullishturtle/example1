#!/bin/bash
# ============================================
#   GoodBoy.AI - One-Click Launcher
#   Starts both Backend and Frontend
# ============================================

echo ""
echo "========================================"
echo "   GoodBoy.AI - Bathy is waking up..."
echo "========================================"
echo ""

# Check for Python
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python not found! Please install Python 3.10+"
    exit 1
fi

# Check for Node.js
if ! command -v node &> /dev/null; then
    echo "[ERROR] Node.js not found! Please install Node.js 18+"
    exit 1
fi

# Install Python dependencies
echo "[1/4] Installing Python dependencies..."
pip3 install fastapi uvicorn gpt4all pydantic --quiet

# Install Node dependencies
echo "[2/4] Installing Node dependencies..."
npm install --silent

# Start Backend in background
echo "[3/4] Starting Bathy's brain (Python backend)..."
cd scripts && python3 -m uvicorn backend.main:app --host 127.0.0.1 --port 8000 &
BACKEND_PID=$!
cd ..

# Wait for backend to start
echo "Waiting for backend to initialize..."
sleep 5

# Start Frontend in background
echo "[4/4] Starting Bathy's face (Next.js frontend)..."
npm run dev &
FRONTEND_PID=$!

# Wait and open browser
sleep 3
echo ""
echo "========================================"
echo "   Bathy is ONLINE!"
echo "========================================"
echo ""
echo "   Frontend: http://localhost:3000"
echo "   Backend:  http://127.0.0.1:8000"
echo ""

# Try to open browser
if command -v xdg-open &> /dev/null; then
    xdg-open http://localhost:3000
elif command -v open &> /dev/null; then
    open http://localhost:3000
fi

echo "Press Ctrl+C to stop all servers"
wait
