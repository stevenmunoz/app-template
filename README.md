# Scalable App Template

[![Python 3.10-3.12](https://img.shields.io/badge/python-3.10%20%7C%203.11%20%7C%203.12-blue.svg)](https://www.python.org/downloads/)
[![Node.js 18+](https://img.shields.io/badge/node.js-18+-green.svg)](https://nodejs.org/)
[![Firebase](https://img.shields.io/badge/Firebase-Cloud%20Functions-orange.svg)](https://firebase.google.com/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.0+-blue.svg)](https://www.typescriptlang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

> **A production-ready serverless full-stack template** for building scalable applications with Firebase Cloud Functions, React, and Clean Architecture. Go from zero to deployed in minutes, not days.

## 🎯 Why This Template?

- **🚀 Ship Faster** - Start with working code, not a blank screen
- **💰 Save Money** - Serverless = $0-5/month (vs $50-100/month for traditional servers)
- **📈 Scale Automatically** - From 0 to millions of requests without configuration
- **🏗️ Built Right** - Clean Architecture means maintainable, testable code
- **🔥 Firebase Powered** - Authentication, database, hosting, and functions in one platform

## ✨ What's Included

Out of the box, you get:

- ✅ **Serverless Backend** - Firebase Cloud Functions (Python)
- ✅ **React Frontend** - Modern web app with TypeScript
- ✅ **Mobile App** - React Native (Expo) ready to go
- ✅ **Clean Architecture** - Domain, Application, Infrastructure layers
- ✅ **Firebase Auth** - User authentication ready
- ✅ **Firestore Database** - NoSQL database with real-time sync
- ✅ **Example Functions** - Working API endpoints to learn from
- ✅ **Type Safety** - TypeScript + Python type hints throughout
- ✅ **Testing Setup** - pytest configured and ready
- ✅ **One-Command Setup** - `./setup.sh` and you're running
- ✅ **One-Command Deploy** - `./deploy.sh` and you're live

## 🚀 Quick Start

### Prerequisites

- Python 3.10, 3.11, or 3.12
- Node.js 18 or higher
- 5 minutes of your time

### Get Running (3 Commands)

```bash
# 1. Setup everything (auto-installs Firebase CLI)
./setup.sh

# 2. Start development environment
./dev.sh

# 3. Test your first function
curl http://localhost:5001/<project-id>/us-central1/health
```

### Your Services Are Ready

- 🔥 **Firebase Emulator UI**: http://localhost:4000
- ⚡ **Cloud Functions**: http://localhost:5001
- 🌐 **Web App**: http://localhost:3000
- 📊 **Firestore Database**: http://localhost:8080

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Frontend Clients                          │
│         (React Web + React Native Mobile)                    │
└────────────────────┬────────────────────────────────────────┘
                     │ HTTPS
                     ↓
┌─────────────────────────────────────────────────────────────┐
│              Firebase Cloud Functions                        │
│                  (Python Serverless)                         │
│                                                              │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │ helloWorld   │  │ createItem   │  │ health       │      │
│  └──────┬───────┘  └──────┬───────┘  └──────────────┘      │
│         └──────────────────┴──────────────────┐             │
│                                                │             │
│                         Handlers               │             │
│                            ↓                                 │
│                      Use Cases                               │
│                            ↓                                 │
└────────────────────────────┼─────────────────────────────────┘
                             ↓
                      ┌──────────────┐
                      │  Firestore   │
                      │  (Database)  │
                      └──────────────┘
```

## 📁 Project Structure

```
scalable-app-template/
│
├── backend/
│   ├── functions/              # 🔥 Your serverless API
│   │   ├── main.py            # Register Cloud Functions here
│   │   ├── handlers/          # HTTP request handlers
│   │   └── requirements.txt   # Function dependencies
│   │
│   └── src/                   # 🏛️ Clean Architecture
│       ├── domain/            # Business entities & rules
│       ├── application/       # Use cases (business logic)
│       └── infrastructure/    # Database & external services
│
├── web/                       # ⚛️ React frontend
│   └── src/
│
├── mobile/                    # 📱 React Native app (Expo)
│   └── src/
│
├── docs/                      # 📚 Full documentation
│
├── firebase.json              # Firebase configuration
├── firestore.rules           # Database security rules
│
├── setup.sh                  # 🛠️ One-time setup
├── dev.sh                    # 🚀 Start development
└── deploy.sh                 # 🌐 Deploy to production
```

## 💡 Quick Example: Add Your First Function

### Step 1: Create Handler

Edit `backend/functions/handlers/http_handlers.py`:

```python
def my_function(request: Request) -> Tuple[Dict[str, Any], int]:
    """Your custom endpoint."""
    data = request.get_json()

    # Add your business logic here
    result = {
        "message": "Hello from my function!",
        "received": data
    }

    return json_response(result, 200)
```

### Step 2: Register Function

Edit `backend/functions/main.py`:

```python
@functions_framework.http
def myFunction(request: Request):
    """My custom Cloud Function."""
    return http_handlers.my_function(request)
```

### Step 3: Test It

```bash
# Restart dev environment (Ctrl+C, then)
./dev.sh

# Call your function
curl -X POST http://localhost:5001/<project-id>/us-central1/myFunction \
  -H "Content-Type: application/json" \
  -d '{"name": "World"}'
```

**That's it!** Your function is ready. 🎉

## 🚢 Deploy to Production

When you're ready to go live:

```bash
# Build and deploy everything
./deploy.sh
```

Your functions go live at:
```
https://us-central1-<your-project-id>.cloudfunctions.net/<functionName>
```

Your web app at:
```
https://<your-project-id>.web.app
```

## 🎓 Learning Path

**New to the template?** Follow this path:

1. **[Getting Started Guide](docs/setup/getting-started.md)** - Learn the basics
2. **[Serverless Architecture](docs/architecture/serverless.md)** - Understand Cloud Functions
3. **[Clean Architecture](docs/architecture/CLEAN_ARCHITECTURE.md)** - Master the design
4. **[Deployment Guide](docs/deployment/DEPLOYMENT.md)** - Ship to production

## 📚 Full Documentation

### Setup & Development
- [Getting Started](docs/setup/getting-started.md) - Complete setup guide
- [Troubleshooting](docs/setup/troubleshooting.md) - Common issues & solutions

### Architecture
- [Serverless Architecture](docs/architecture/serverless.md) - Cloud Functions design
- [Clean Architecture](docs/architecture/CLEAN_ARCHITECTURE.md) - Domain-driven design

### Deployment
- [Deployment Guide](docs/deployment/DEPLOYMENT.md) - Production deployment
- [Contributing](docs/CONTRIBUTING.md) - Development guidelines

## 💰 Cost Comparison

Why serverless saves money:

| Solution | Monthly Cost | Always On? | Auto-Scale? |
|----------|-------------|------------|-------------|
| **This Template (Cloud Functions)** | **$0-5** | No (scales to zero) | ✅ Yes |
| Traditional VPS (AWS EC2) | $30-100 | Yes | Manual |
| Platform (Heroku) | $7-25 | Yes | Limited |
| Containers (Cloud Run) | $10-50 | Yes | ✅ Yes |

**With Cloud Functions:**
- First 2M invocations/month: **FREE**
- Typical small app: **$0-5/month**
- Medium traffic app: **$10-20/month**
- Only pay for actual usage

## 🎯 Perfect For

This template is ideal for:

- ✅ SaaS applications
- ✅ Mobile app backends
- ✅ API services
- ✅ Prototypes & MVPs
- ✅ Production applications
- ✅ Learning serverless architecture
- ✅ Startups (cost-conscious)

## 🔥 What Makes This Different?

| Feature | This Template | Others |
|---------|---------------|--------|
| **Serverless First** | ✅ Cloud Functions | Often Docker/VPS |
| **Clean Architecture** | ✅ Full implementation | Rarely included |
| **One-Command Setup** | ✅ `./setup.sh` | Manual setup |
| **Production Ready** | ✅ Deploy with `./deploy.sh` | Configuration needed |
| **Type Safety** | ✅ TypeScript + Python types | Often missing |
| **Documentation** | ✅ Comprehensive | Minimal |
| **Cost** | ✅ $0-5/month | $20-100/month |
| **Mobile Ready** | ✅ React Native included | Web only |

## 🛠️ Tech Stack

**Backend:**
- Firebase Cloud Functions (Python 3.11)
- Firebase Firestore (NoSQL database)
- Firebase Admin SDK
- Dependency Injector (DI container)

**Frontend:**
- React 18 + TypeScript
- Vite (build tool)
- React Native (Expo)

**Architecture:**
- Clean Architecture (Uncle Bob)
- SOLID principles
- Repository pattern
- Use case driven

**Testing:**
- pytest (backend)
- Firebase Emulator Suite

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](docs/CONTRIBUTING.md) for guidelines.

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🙏 Credits

Built with:
- [Firebase](https://firebase.google.com/) - Backend infrastructure
- [React](https://react.dev/) - Frontend framework
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html) - Design principles

## ⭐ Show Your Support

If this template helps you build faster, give it a star! ⭐

---

<div align="center">

**Ready to build your next big thing?**

[Get Started](docs/setup/getting-started.md) • [View Docs](docs/) • [Report Bug](../../issues)

Made with ❤️ for developers who ship fast

</div>
