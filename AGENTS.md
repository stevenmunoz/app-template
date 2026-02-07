# Project Context for AI Agents

> **Comprehensive context about this project for AI assistants**

## Project Overview

**Name:** Scalable App Template
**Type:** Production-ready serverless full-stack template
**Architecture:** Firebase Cloud Functions + Clean Architecture
**Purpose:** Rapid project initialization with best practices built-in

## Core Technology Stack

### Backend (Serverless)
- **Runtime:** Python 3.11
- **Framework:** Firebase Cloud Functions (functions-framework)
- **Database:** Firebase Firestore (NoSQL, real-time)
- **Auth:** Firebase Authentication
- **Storage:** Firebase Cloud Storage
- **Architecture Pattern:** Clean Architecture (Domain → Application → Infrastructure → Presentation)
- **Dependency Injection:** dependency-injector

### Frontend
- **Web:** React 18 + TypeScript + Vite
- **Mobile:** React Native (Expo)
- **State Management:** React hooks (extendable to Redux/Zustand)
- **Styling:** CSS modules / styled-components

### Development Tools
- **Emulator:** Firebase Emulator Suite
- **Testing:** pytest (backend), Jest/React Testing Library (frontend)
- **Code Quality:** black, isort, ruff, mypy (Python), ESLint, Prettier (TypeScript)
- **Version Control:** Git

## Project Structure

```
scalable-app-template/
│
├── backend/
│   ├── functions/                    # 🔥 SERVERLESS ENTRY POINTS
│   │   ├── main.py                  # Cloud Functions registration
│   │   ├── handlers/                # HTTP handlers
│   │   │   ├── http_handlers.py    # Main HTTP handlers
│   │   │   └── __init__.py
│   │   └── requirements.txt         # Functions dependencies
│   │
│   └── src/                         # 🏛️ CLEAN ARCHITECTURE
│       ├── core/                    # Core utilities
│       │   ├── config.py           # Settings (Pydantic)
│       │   ├── exceptions.py       # Custom exceptions
│       │   ├── logging.py          # Structured logging
│       │   └── security.py         # Auth utilities
│       │
│       ├── domain/                  # DOMAIN LAYER (Business Logic)
│       │   ├── entities.py         # Business entities
│       │   ├── repositories.py     # Repository interfaces
│       │   ├── services.py         # Domain services
│       │   └── agents/             # AI agent domain (optional)
│       │
│       ├── application/             # APPLICATION LAYER (Use Cases)
│       │   ├── dtos.py             # Data Transfer Objects (Pydantic)
│       │   └── use_cases/          # Business workflows
│       │       ├── user_use_cases.py
│       │       └── auth_use_cases.py
│       │
│       └── infrastructure/          # INFRASTRUCTURE LAYER
│           ├── database.py         # Firestore client
│           ├── repositories.py     # Repository implementations
│           └── container.py        # Dependency injection container
│
├── web/                             # ⚛️ REACT WEB APP
│   ├── src/
│   │   ├── components/             # React components
│   │   ├── features/               # Feature modules
│   │   ├── core/                   # Core utilities
│   │   │   └── config.ts          # Frontend config
│   │   └── App.tsx                # Main app component
│   └── package.json
│
├── mobile/                          # 📱 REACT NATIVE APP
│   └── src/
│       ├── components/
│       ├── screens/
│       └── core/
│           └── config.ts           # Mobile config
│
├── docs/                            # 📚 DOCUMENTATION
│   ├── setup/
│   │   ├── getting-started.md
│   │   └── troubleshooting.md
│   ├── architecture/
│   │   ├── serverless.md
│   │   └── CLEAN_ARCHITECTURE.md
│   └── deployment/
│       └── DEPLOYMENT.md
│
├── firebase.json                    # Firebase configuration
├── firestore.rules                 # Database security rules
├── firestore.indexes.json          # Database indexes
├── storage.rules                   # Storage security rules
│
├── setup.sh                        # 🛠️ One-time setup script
├── dev.sh                          # 🚀 Start development environment
├── deploy.sh                       # 🌐 Deploy to production
└── cleanup.sh                      # 🗑️ Remove legacy files
```

## Architecture Principles

### Clean Architecture Layers

**Dependency Rule:** Dependencies point inward only

```
Presentation → Application → Domain ← Infrastructure
(Functions)    (Use Cases)   (Entities) (Firestore)
```

1. **Domain Layer** (`backend/src/domain/`)
   - Pure business logic
   - No external dependencies
   - Entities, value objects, repository interfaces
   - Framework-independent

2. **Application Layer** (`backend/src/application/`)
   - Use cases (business workflows)
   - DTOs (Pydantic models)
   - Orchestrates domain logic
   - Thin layer

3. **Infrastructure Layer** (`backend/src/infrastructure/`)
   - Implements domain interfaces
   - Firestore repository implementations
   - External service integrations
   - Dependency injection container

4. **Presentation Layer** (`backend/functions/`)
   - Cloud Functions entry points
   - HTTP request handlers
   - Request validation
   - Response formatting

### Serverless Patterns

**Container Initialization (Performance Critical):**
```python
# Global variable - reused across invocations
_container = None

def get_container() -> Container:
    global _container
    if _container is None:
        setup_logging()
        _container = Container()
        _container.wire(modules=_container.wiring_config.modules)
    return _container
```

**Function Pattern:**
```python
# backend/functions/main.py
@functions_framework.http
def functionName(request: Request):
    return http_handlers.function_name(request)

# backend/functions/handlers/http_handlers.py
def function_name(request: Request) -> Tuple[Dict[str, Any], int]:
    container = get_container()
    use_case = container.some_use_case()
    result = use_case.execute(data)
    return json_response(result.to_dict(), 200)
```

## Key Conventions

### Code Style

**Python:**
- Follow PEP 8
- Type hints everywhere
- Docstrings for classes and functions
- Use dataclasses for entities
- Pydantic for DTOs and validation

**TypeScript:**
- Strict mode enabled
- Explicit types (avoid `any`)
- Functional components with hooks
- Named exports preferred

### Naming Conventions

**Cloud Functions:**
- camelCase: `createUser`, `helloWorld`, `getUserById`
- Match HTTP semantics: `create`, `get`, `update`, `delete`, `list`

**Python:**
- snake_case for functions/variables
- PascalCase for classes
- UPPER_CASE for constants
- Private: prefix with `_`

**TypeScript:**
- camelCase for variables/functions
- PascalCase for components/types
- UPPER_CASE for constants

### File Organization

**Add New Endpoint:**
1. Create handler in `backend/functions/handlers/http_handlers.py`
2. Register in `backend/functions/main.py`
3. Create use case in `backend/src/application/use_cases/`
4. Wire in `backend/src/infrastructure/container.py`

**Add New Entity:**
1. Define in `backend/src/domain/entities.py`
2. Create repository interface in `backend/src/domain/repositories.py`
3. Implement in `backend/src/infrastructure/repositories.py`

## Environment Configuration

### Backend (`backend/.env`)
```bash
# Firebase
FIREBASE_PROJECT_ID=your-project-id
USE_FIREBASE_EMULATOR=true
FIREBASE_EMULATOR_HOST=localhost
FIREBASE_EMULATOR_PORT=8080

# Security
SECRET_KEY=auto-generated
JWT_SECRET=auto-generated
JWT_ALGORITHM=HS256

# Optional: AI Services
OPENAI_API_KEY=sk-...
ANTHROPIC_API_KEY=sk-ant-...
LLM_PROVIDER=openai
```

### Frontend (`web/.env`)
```bash
VITE_FUNCTIONS_URL=http://localhost:5001/<project-id>/us-central1
VITE_APP_NAME=Enterprise App
```

### Mobile (`mobile/.env`)
```bash
FUNCTIONS_URL=http://localhost:5001/<project-id>/us-central1
APP_NAME=Enterprise App
```

## Development Workflow

### Local Development

```bash
# 1. Setup (first time only)
./setup.sh

# 2. Start development
./dev.sh

# Services available at:
# - Emulator UI: http://localhost:4000
# - Functions: http://localhost:5001
# - Web: http://localhost:3000
# - Firestore: http://localhost:8080
```

### Testing

```bash
# Backend tests
cd backend
source venv/bin/activate
pytest tests/

# Frontend tests
cd web
npm test
```

### Deployment

```bash
# Deploy to Firebase
./deploy.sh

# Or deploy specific services
firebase deploy --only functions
firebase deploy --only hosting
```

## Important Paths

### Backend
- Functions entry: `backend/functions/main.py`
- Handlers: `backend/functions/handlers/http_handlers.py`
- Use cases: `backend/src/application/use_cases/`
- Entities: `backend/src/domain/entities.py`
- Repositories: `backend/src/infrastructure/repositories.py`
- Container: `backend/src/infrastructure/container.py`
- Config: `backend/src/core/config.py`

### Frontend
- Main app: `web/src/App.tsx`
- Config: `web/src/core/config.ts`
- Components: `web/src/components/`
- Features: `web/src/features/`

### Configuration
- Firebase: `firebase.json`
- Firestore rules: `firestore.rules`
- Storage rules: `storage.rules`
- Dependencies: `backend/functions/requirements.txt`

## Common Operations

### Add New Cloud Function

1. **Create handler:**
```python
# backend/functions/handlers/http_handlers.py
def my_new_function(request: Request) -> Tuple[Dict[str, Any], int]:
    data = request.get_json()
    # Business logic here
    return json_response({"result": "success"}, 200)
```

2. **Register function:**
```python
# backend/functions/main.py
@functions_framework.http
def myNewFunction(request: Request):
    return http_handlers.my_new_function(request)
```

### Add Use Case

1. **Create DTO:**
```python
# backend/src/application/dtos.py
class MyRequestDTO(BaseModel):
    field: str
```

2. **Create use case:**
```python
# backend/src/application/use_cases/my_use_cases.py
class MyUseCase:
    def __init__(self, repository: IRepository):
        self._repository = repository

    async def execute(self, dto: MyRequestDTO) -> MyResponseDTO:
        # Business logic
        return MyResponseDTO(...)
```

3. **Wire in container:**
```python
# backend/src/infrastructure/container.py
my_use_case = providers.Factory(
    MyUseCase,
    repository=my_repository
)
```

## Security Considerations

### Firestore Rules
- Users can only read/write their own data
- Admin role required for user management
- Validate all inputs on the server

### Storage Rules
- Size limits enforced (5MB images, 50MB documents)
- File type validation
- User-specific paths

### Cloud Functions
- Validate all inputs (use Pydantic DTOs)
- Verify Firebase Auth tokens
- Use HTTPS only in production
- Rate limiting recommended

## Performance Optimization

### Cold Start Reduction
- Global variables for container/clients
- Lazy initialization
- Minimize dependencies
- Keep functions small

### Caching
- Use `@lru_cache` for expensive operations
- Global variable caching for database clients
- Consider Redis for distributed caching

## Legacy Files

**DO NOT MODIFY** these files (marked for deletion):
- `backend/src/main.py` - Old FastAPI app
- `backend/src/presentation/api/` - Old FastAPI routers
- `backend/src/presentation/middleware.py` - Old middleware

Use `./cleanup.sh` to remove them.

## Documentation

- **Getting Started:** `docs/setup/getting-started.md`
- **Serverless Architecture:** `docs/architecture/serverless.md`
- **Clean Architecture:** `docs/architecture/CLEAN_ARCHITECTURE.md`
- **Troubleshooting:** `docs/setup/troubleshooting.md`
- **Deployment:** `docs/deployment/DEPLOYMENT.md`

## Key URLs

**Development:**
- Emulator UI: http://localhost:4000
- Functions: http://localhost:5001/<project-id>/us-central1/<functionName>
- Web: http://localhost:3000
- Firestore: http://localhost:8080

**Production:**
- Functions: https://us-central1-<project-id>.cloudfunctions.net/<functionName>
- Web: https://<project-id>.web.app

## Current Status

- ✅ Serverless architecture fully implemented
- ✅ Clean Architecture in place
- ✅ Firebase Emulator configured
- ✅ Example functions working
- ✅ Documentation complete
- ⏳ Legacy FastAPI files documented (use `./cleanup.sh` to remove)

---

**Last Updated:** 2026-01-23
**Version:** 1.0.0 (Serverless)
