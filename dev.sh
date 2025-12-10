#!/bin/bash
# Development environment startup script
# Starts backend, web, and Firebase emulator

set -e

echo "🚀 Starting Development Environment..."
echo ""

# Create logs directory if it doesn't exist
mkdir -p logs

# Check if .env file exists
if [ ! -f backend/.env ]; then
    echo "⚠️  backend/.env not found!"
    echo "   Run ./setup.sh first or copy backend/.env.example to backend/.env"
    exit 1
fi

# Check API keys are configured
if ! grep -q "OPENAI_API_KEY=sk-" backend/.env 2>/dev/null && \
   ! grep -q "ANTHROPIC_API_KEY=sk-ant-" backend/.env 2>/dev/null; then
    echo "⚠️  No API key found in backend/.env"
    echo "   Please add OPENAI_API_KEY or ANTHROPIC_API_KEY to backend/.env"
    echo ""
    read -p "Continue anyway? (y/N) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Function to kill background processes on exit
cleanup() {
    echo ""
    echo "🛑 Stopping all services..."
    jobs -p | xargs -r kill 2>/dev/null || true
    exit
}

trap cleanup INT TERM

# Start Backend
echo "📦 Starting Backend API..."
cd backend
if [ -d "venv" ]; then
    source venv/bin/activate
    uvicorn src.main:app --reload --port 8000 > ../logs/backend.log 2>&1 &
    BACKEND_PID=$!
    echo "✅ Backend started on http://localhost:8000 (PID: $BACKEND_PID)"
    echo "   Logs: logs/backend.log"
else
    echo "⚠️  Virtual environment not found. Run ./setup.sh first"
    exit 1
fi
cd ..

# Start Web
echo ""
echo "🌐 Starting Web Frontend..."
cd web
if [ -d "node_modules" ]; then
    npm run dev > ../logs/web.log 2>&1 &
    WEB_PID=$!
    echo "✅ Web started on http://localhost:3000 (PID: $WEB_PID)"
    echo "   Logs: logs/web.log"
else
    echo "⚠️  node_modules not found. Run ./setup.sh first"
    kill $BACKEND_PID 2>/dev/null || true
    exit 1
fi
cd ..

# Start Firebase Emulator (optional)
echo ""
if command -v firebase &> /dev/null; then
    echo "🔥 Starting Firebase Emulator..."
    firebase emulators:start --only firestore,auth > logs/firebase.log 2>&1 &
    FIREBASE_PID=$!
    echo "✅ Firebase Emulator started on http://localhost:4000 (PID: $FIREBASE_PID)"
    echo "   Logs: logs/firebase.log"
else
    echo "⚠️  Firebase CLI not installed (optional)"
    echo "   Install: npm install -g firebase-tools"
fi

echo ""
echo "⏳ Waiting for services to start..."
sleep 3

# Health check for backend
echo ""
echo "🔍 Checking backend health..."
BACKEND_RETRIES=0
BACKEND_MAX_RETRIES=10
while [ $BACKEND_RETRIES -lt $BACKEND_MAX_RETRIES ]; do
    if curl -sf http://localhost:8000/docs > /dev/null 2>&1; then
        echo "✅ Backend is responding"
        break
    fi
    BACKEND_RETRIES=$((BACKEND_RETRIES + 1))
    if [ $BACKEND_RETRIES -eq $BACKEND_MAX_RETRIES ]; then
        echo "❌ Backend failed to start after 10 attempts"
        echo ""
        echo "📋 Last 20 lines of backend log:"
        tail -20 logs/backend.log
        echo ""
        echo "💡 Troubleshooting tips:"
        echo "   • Check logs/backend.log for errors"
        echo "   • Verify backend/.env exists and is configured"
        echo "   • Run: python3 validate_setup.py"
        cleanup
        exit 1
    fi
    sleep 1
done

# Health check for web (more lenient as it takes longer to start)
echo "🔍 Checking web frontend..."
WEB_RETRIES=0
WEB_MAX_RETRIES=20
while [ $WEB_RETRIES -lt $WEB_MAX_RETRIES ]; do
    if curl -sf http://localhost:3000 > /dev/null 2>&1; then
        echo "✅ Web frontend is responding"
        break
    fi
    WEB_RETRIES=$((WEB_RETRIES + 1))
    if [ $WEB_RETRIES -eq $WEB_MAX_RETRIES ]; then
        echo "⚠️  Web frontend may still be starting"
        echo "   Check logs/web.log if it doesn't load in your browser"
        break
    fi
    sleep 1
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 Development environment is running!"
echo ""
echo "📍 Services:"
echo "   • Backend API: http://localhost:8000"
echo "   • API Docs:    http://localhost:8000/docs"
echo "   • Web App:     http://localhost:3000"
if command -v firebase &> /dev/null; then
    echo "   • Firebase UI: http://localhost:4000"
fi
echo ""
echo "📝 Logs:"
echo "   • Backend: tail -f logs/backend.log"
echo "   • Web:     tail -f logs/web.log"
if command -v firebase &> /dev/null; then
    echo "   • Firebase: tail -f logs/firebase.log"
fi
echo ""
echo "🛑 Press Ctrl+C to stop all services"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Wait for all background processes
wait
