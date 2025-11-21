#!/bin/bash

# Enterprise App Template - Quick Setup Script
# This script helps you get started quickly

set -e  # Exit on error

echo "🚀 Enterprise App Template - Quick Setup"
echo "========================================"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "   Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Docker is installed"
echo ""

# Copy environment files if they don't exist
echo "📋 Setting up environment files..."

if [ ! -f .env ]; then
    cp .env.example .env
    echo "   Created .env"
else
    echo "   .env already exists"
fi

if [ ! -f backend/.env ]; then
    cp backend/.env.example backend/.env
    echo "   Created backend/.env"
else
    echo "   backend/.env already exists"
fi

if [ ! -f web/.env ]; then
    cp web/.env.example web/.env
    echo "   Created web/.env"
else
    echo "   web/.env already exists"
fi

echo ""
echo "⚙️  Generating secure keys..."

# Generate random secrets
SECRET_KEY=$(openssl rand -base64 32)
JWT_SECRET=$(openssl rand -base64 32)

# Update backend/.env with generated secrets
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/SECRET_KEY=.*/SECRET_KEY=$SECRET_KEY/" backend/.env
    sed -i '' "s/JWT_SECRET=.*/JWT_SECRET=$JWT_SECRET/" backend/.env
else
    # Linux
    sed -i "s/SECRET_KEY=.*/SECRET_KEY=$SECRET_KEY/" backend/.env
    sed -i "s/JWT_SECRET=.*/JWT_SECRET=$JWT_SECRET/" backend/.env
fi

echo "   Generated SECRET_KEY"
echo "   Generated JWT_SECRET"
echo ""

# Ask about OpenAI API key
echo "🤖 AI Features (Optional)"
echo "Do you have an OpenAI API key? (y/n)"
read -r has_openai

if [ "$has_openai" = "y" ]; then
    echo "Enter your OpenAI API key:"
    read -r openai_key
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s/OPENAI_API_KEY=.*/OPENAI_API_KEY=$openai_key/" backend/.env
    else
        sed -i "s/OPENAI_API_KEY=.*/OPENAI_API_KEY=$openai_key/" backend/.env
    fi
    echo "   ✅ OpenAI API key configured"
else
    echo "   ⏭️  Skipping (you can add it later in backend/.env)"
fi

echo ""
echo "🐳 Starting Docker containers..."
docker-compose -f docker-compose.dev.yml up -d

echo ""
echo "⏳ Waiting for services to be ready..."
sleep 5

echo ""
echo "✅ Setup complete!"
echo ""
echo "📍 Your services are running at:"
echo "   Backend API:         http://localhost:8000"
echo "   API Docs:            http://localhost:8000/docs"
echo "   Firebase Emulator:   http://localhost:8080"
echo "   Emulator UI:         http://localhost:4000"
echo "   Redis:               localhost:6379"
echo ""
echo "🌐 To start the web app:"
echo "   cd web"
echo "   npm install"
echo "   npm run dev"
echo "   Then visit: http://localhost:3000"
echo ""
echo "📚 Next steps:"
echo "   1. Create a user: Visit http://localhost:8000/docs"
echo "   2. Or register via web: http://localhost:3000/register"
echo "   3. Read the docs: Check RUN_INSTRUCTIONS.md for details"
echo ""
echo "💡 View logs:"
echo "   docker-compose logs -f backend"
echo ""
echo "🛑 To stop:"
echo "   docker-compose -f docker-compose.dev.yml down"
echo ""
echo "Happy coding! 🚀"
