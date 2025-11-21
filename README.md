# Scalable App Template

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python 3.11+](https://img.shields.io/badge/python-3.11+-blue.svg)](https://www.python.org/downloads/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.0+-blue.svg)](https://www.typescriptlang.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.104+-green.svg)](https://fastapi.tiangolo.com/)
[![React](https://img.shields.io/badge/React-18+-blue.svg)](https://reactjs.org/)
[![Firebase](https://img.shields.io/badge/Firebase-Firestore-orange.svg)](https://firebase.google.com/)
[![Docker](https://img.shields.io/badge/Docker-Compose-blue.svg)](https://www.docker.com/)
[![Code style: black](https://img.shields.io/badge/code%20style-black-000000.svg)](https://github.com/psf/black)

A production-ready, enterprise-grade project template for building modern full-stack applications with web and mobile clients.

## Overview

This repository serves as a **reusable foundation** for building scalable applications following SOLID principles, clean architecture, and industry best practices. It's designed to be cloned and customized for different project types.

## Tech Stack

- **Frontend Web:** React + TypeScript
- **Mobile:** Expo (React Native with TypeScript)
- **Backend:** Python with FastAPI
- **Database:** Firebase Firestore
- **Architecture:** Clean Architecture with SOLID principles

## Key Features

### Core Architecture
- ✅ Production-ready architecture
- ✅ SOLID principles implementation
- ✅ Clean, layered architecture (Domain, Application, Infrastructure, Presentation)
- ✅ Type-safe codebase (TypeScript + Python type hints)
- ✅ Comprehensive testing setup
- ✅ CI/CD pipeline ready
- ✅ Docker containerization
- ✅ API documentation auto-generation
- ✅ Shared code between web and mobile
- ✅ Security best practices
- ✅ Scalability considerations built-in

### Agentic Services Baseline 🤖
- ✅ Multi-provider LLM integration (OpenAI, Anthropic, Local)
- ✅ Conversational AI with context management
- ✅ Tool/Function calling capabilities
- ✅ RAG (Retrieval Augmented Generation) support
- ✅ Vector store integration (ChromaDB, Pinecone, in-memory)
- ✅ Agent execution tracking and metrics
- ✅ Chat interface components (web/mobile ready)
- ✅ Extensible tool system
- ✅ Production-ready agent orchestration

## 🚀 Quick Start

### Automated Setup (Easiest)

```bash
# Run the setup script
./setup.sh

# Then start web app in another terminal
cd web && npm install && npm run dev
```

Visit http://localhost:3000 to see the app!

### Manual Docker Setup

```bash
# 1. Copy environment files
cp backend/.env.example backend/.env
cp web/.env.example web/.env

# 2. Edit backend/.env - Add these required values:
SECRET_KEY=your-secret-key-here
JWT_SECRET=your-jwt-secret-here
FIREBASE_PROJECT_ID=demo-project
USE_FIREBASE_EMULATOR=true

# 3. Start backend services
docker-compose -f docker-compose.dev.yml up -d

# 4. Start web app
cd web && npm install && npm run dev
```

**Your Services:**
- 🔧 Backend API: http://localhost:8000
- 📚 API Docs: http://localhost:8000/docs
- 🔥 Firebase Emulator UI: http://localhost:4000
- 🌐 Web App: http://localhost:3000

**📖 Full Instructions:** [RUN_INSTRUCTIONS.md](RUN_INSTRUCTIONS.md)

### Local Development Setup

**Backend:**

```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn src.main:app --reload
```

**Note:** For local development, you'll need Firebase emulator running:
```bash
# In a separate terminal
docker-compose -f docker-compose.dev.yml up firebase
```

**Web App:**

```bash
cd web
npm install
npm run dev
```

**Mobile App:**

```bash
cd mobile
npm install
npm start
```

For detailed setup instructions, see [Development Setup Guide](docs/setup/DEVELOPMENT_SETUP.md).

### Customize for Your Project

1. Update project name and branding
2. Configure environment variables for your needs
3. Add your specific business features
4. Customize authentication/authorization rules
5. Set up deployment targets
6. Configure monitoring and logging

## Project Structure

```
scalable-app-template/
├── backend/                    # Python FastAPI backend
│   ├── src/
│   │   ├── domain/            # Business entities and interfaces
│   │   ├── application/       # Use cases and DTOs
│   │   ├── infrastructure/    # Firestore repositories and external services
│   │   ├── presentation/      # API routes and controllers
│   │   └── core/              # Configuration and utilities
│   ├── tests/                 # Backend tests
│   ├── firebase.json          # Firebase emulator configuration
│   └── firestore.rules        # Firestore security rules
│
├── web/                       # React TypeScript web app
│   ├── src/
│   │   ├── features/          # Feature modules
│   │   ├── shared/            # Shared components
│   │   ├── core/              # API client, auth, config
│   │   ├── routes/            # Routing configuration
│   │   └── pages/             # Page components
│   └── tests/                 # Web tests
│
├── mobile/                    # Expo React Native app
│   ├── src/
│   │   ├── features/          # Feature modules
│   │   ├── shared/            # Shared components
│   │   ├── navigation/        # Navigation config
│   │   └── core/              # API client, auth, config
│   └── __tests__/             # Mobile tests
│
├── docker/                    # Docker configurations
├── .github/workflows/         # CI/CD pipelines
├── docs/                      # Documentation
│   ├── architecture/          # Architecture guides
│   ├── setup/                 # Setup guides
│   └── deployment/            # Deployment guides
├── docker-compose.yml         # Production docker setup
└── docker-compose.dev.yml     # Development docker setup
```

## Documentation

### Architecture & Setup
- **[Clean Architecture](docs/architecture/CLEAN_ARCHITECTURE.md)** - Architecture principles and patterns
- **[Development Setup](docs/setup/DEVELOPMENT_SETUP.md)** - Detailed development setup guide
- **[Deployment Guide](docs/deployment/DEPLOYMENT.md)** - Production deployment instructions
- **[API Documentation](http://localhost:8000/docs)** - Interactive API documentation (when running)

### Agentic Services
- **[Agentic Services Summary](docs/agentic/SUMMARY.md)** - Overview of AI/Agent capabilities
- **[Agentic Architecture](docs/agentic/AGENTIC_ARCHITECTURE.md)** - AI/Agent services architecture
- **[Quick Start: Agents](docs/agentic/QUICK_START_AGENTS.md)** - Get started with AI agents in minutes
- **[Agent Examples](backend/examples/agent_config.json)** - Pre-configured agent templates

## Philosophy

This template embodies the **dream architecture** of a super senior software engineer:

- **No compromises:** Production-ready from day one
- **Principles over frameworks:** Business logic decoupled from implementation details
- **Zero technical debt:** Clean foundation to build upon
- **Scalability first:** Designed to grow with your application
- **Developer experience:** Minimal setup, maximum productivity

## Use Cases

Perfect for:

- SaaS applications
- E-commerce platforms
- Social networks
- Enterprise applications
- MVP development
- Startup projects

## Contributing

This is a template repository. Fork it, customize it, and make it your own!

## License

MIT - Use it however you want!

---

**Built with care by senior engineers, for engineers who care about quality.**
