#!/bin/bash

# BlogHub - Quick Start Script
# This script sets up and starts the entire project

echo "🚀 Starting BlogHub Setup..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "⚠️  Docker not found. Please install Docker to run PostgreSQL."
    echo "Or use your local PostgreSQL installation."
else
    echo "📦 Starting PostgreSQL with Docker..."
    docker-compose up -d
    sleep 3
fi

echo ""
echo "📁 Setting up Backend..."
cd backend
cp .env.example .env 2>/dev/null || true
echo "Installing backend dependencies..."
npm install --silent

echo ""
echo "📁 Setting up Frontend..."
cd ../frontend
cp .env.example .env 2>/dev/null || true
echo "Installing frontend dependencies..."
npm install --silent

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo ""
echo "1️⃣  Terminal 1 - Start Backend:"
echo "   cd backend && npm run dev"
echo ""
echo "2️⃣  Terminal 2 - Start Frontend:"
echo "   cd frontend && npm run dev"
echo ""
echo "3️⃣  Open your browser:"
echo "   Frontend: http://localhost:3000"
echo "   API Docs: http://localhost:5000/api-docs"
echo ""
echo "Happy blogging! 📝✨"
