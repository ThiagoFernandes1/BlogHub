@echo off
REM BlogHub - Quick Start Script (Windows)
REM This script sets up the entire project

echo.
echo 🚀 Starting BlogHub Setup...
echo.

echo 📁 Setting up Backend...
cd backend
if not exist ".env" (
    copy .env.example .env
)
echo Installing backend dependencies...
call npm install --silent

echo.
echo 📁 Setting up Frontend...
cd ..\frontend
if not exist ".env" (
    copy .env.example .env
)
echo Installing frontend dependencies...
call npm install --silent

echo.
echo ✅ Setup complete!
echo.
echo 📝 Next steps:
echo.
echo 1️⃣  Terminal 1 - Start Backend:
echo    cd backend
echo    npm run dev
echo.
echo 2️⃣  Terminal 2 - Start Frontend:
echo    cd frontend
echo    npm run dev
echo.
echo 3️⃣  Open your browser:
echo    Frontend: http://localhost:3000
echo    API Docs: http://localhost:5000/api-docs
echo.
echo Happy blogging! 📝✨
