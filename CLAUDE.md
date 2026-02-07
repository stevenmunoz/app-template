# Instructions for Claude (AI Assistant)

> **Read this file first when helping with this project**

## Project Context

**Read the full project context:**
@AGENTS.md

This file contains all project details, architecture, conventions, and file structure.

## Your Role

You are helping develop a **production-ready serverless full-stack template** built with:
- Firebase Cloud Functions (Python serverless backend)
- React + TypeScript (web frontend)
- Clean Architecture principles
- Firebase Firestore database

## Critical Rules

### 🚫 DO NOT Touch These Files

**Legacy FastAPI files (marked for deletion):**
- `backend/src/main.py`
- `backend/src/presentation/api/`
- `backend/src/presentation/middleware.py`
- `backend/src/presentation/exception_handlers.py`
- `backend/src/presentation/dependencies.py`

These are documented for reference only. Use `./cleanup.sh` to remove them.

### ✅ Always Follow These Patterns

#### 1. Cloud Functions Pattern

**Register function in `backend/functions/main.py`:**
```python
@functions_framework.http
def myFunction(request: Request):
    """Brief description."""
    return http_handlers.my_function(request)
```

**Create handler in `backend/functions/handlers/http_handlers.py`:**
```python
def my_function(request: Request) -> Tuple[Dict[str, Any], int]:
    """Detailed description."""
    try:
        data = request.get_json()
        dto = MyDTO(**data)

        container = get_container()
        use_case = container.my_use_case()
        result = use_case.execute(dto)

        return json_response(result.to_dict(), 200)
    except AppException as e:
        return json_response({"error": str(e)}, e.status_code)
    except Exception as e:
        return json_response({"error": "Internal server error"}, 500)
```

#### 2. Clean Architecture Layers

**Respect dependency flow:**
```
Functions → Use Cases → Domain Entities ← Repository Implementations
```

**Domain Layer** (`backend/src/domain/`):
- Pure business logic, NO external dependencies
- Entities, repository interfaces, domain services
- Framework-independent

**Application Layer** (`backend/src/application/`):
- Use cases orchestrate business workflows
- DTOs for input/output (Pydantic models)
- NO infrastructure details

**Infrastructure Layer** (`backend/src/infrastructure/`):
- Implements domain interfaces
- Firestore repository implementations
- Dependency injection container

**Presentation Layer** (`backend/functions/`):
- Cloud Functions entry points
- HTTP handlers
- Request/response formatting

#### 3. Container Initialization (Performance Critical)

**ALWAYS use global variable pattern:**
```python
# Global - reused across function invocations
_container = None

def get_container() -> Container:
    global _container
    if _container is None:
        setup_logging()
        _container = Container()
        _container.wire(modules=_container.wiring_config.modules)
    return _container
```

This reduces cold starts by reusing the container across invocations.

#### 4. Error Handling

**Always handle errors properly:**
```python
try:
    # Business logic
    pass
except AppException as e:
    return json_response({"error": str(e)}, e.status_code)
except ValidationError as e:
    return json_response({"error": "Validation failed", "details": e.errors()}, 400)
except Exception as e:
    logger.error(f"Unexpected error: {e}")
    return json_response({"error": "Internal server error"}, 500)
```

#### 5. Type Safety

**Python - Always use type hints:**
```python
def my_function(request: Request) -> Tuple[Dict[str, Any], int]:
    data: Dict[str, Any] = request.get_json()
    result: MyDTO = use_case.execute(data)
    return json_response(result.to_dict(), 200)
```

**TypeScript - Strict mode:**
```typescript
const myFunction = async (data: MyRequest): Promise<MyResponse> => {
    const response = await fetch(url, { method: 'POST', body: JSON.stringify(data) });
    return response.json();
};
```

## Code Generation Guidelines

### When Adding New Endpoints

1. **Create handler** in `backend/functions/handlers/http_handlers.py`
2. **Register** in `backend/functions/main.py`
3. **Create use case** in `backend/src/application/use_cases/`
4. **Create DTOs** in `backend/src/application/dtos.py`
5. **Wire in container** in `backend/src/infrastructure/container.py`

### When Modifying Frontend

**Always update config for Cloud Functions:**
```typescript
// web/src/core/config.ts
export const config = {
  apiUrl: import.meta.env.VITE_FUNCTIONS_URL || 'http://localhost:5001',
  appName: import.meta.env.VITE_APP_NAME || 'Enterprise App',
} as const;
```

**Call functions correctly:**
```typescript
const functionsUrl = `${config.apiUrl}/<project-id>/us-central1`;
const response = await fetch(`${functionsUrl}/functionName`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
});
```

## Testing Requirements

### Backend Tests

**Use pytest with proper structure:**
```python
# tests/unit/test_use_case.py
@pytest.mark.asyncio
async def test_my_use_case():
    # Mock repository
    mock_repo = Mock(spec=IRepository)

    # Test use case
    use_case = MyUseCase(mock_repo)
    result = await use_case.execute(dto)

    assert result.field == expected_value
    mock_repo.method.assert_called_once()
```

### Integration Tests

**Use Firebase Emulator:**
```python
@pytest.fixture
def firestore_client():
    # Returns emulator client
    pass

async def test_repository(firestore_client):
    repo = MyRepository(firestore_client)
    result = await repo.create(entity)
    assert result.id == entity.id
```

## Documentation Requirements

When adding features, update:
- Relevant docstrings
- `AGENTS.md` if architecture changes
- `docs/` if user-facing changes
- `README.md` if major feature

**Format docstrings:**
```python
def my_function(param: str) -> Result:
    """Brief one-line description.

    Detailed explanation if needed.

    Args:
        param: Description of parameter

    Returns:
        Description of return value

    Raises:
        AppException: When something specific happens
    """
```

## Debugging Tips

### Check Logs
```bash
# Firebase emulator logs
tail -f logs/firebase.log

# Production logs
firebase functions:log
```

### Verify Container
```python
container = get_container()
print(f"Container initialized: {container is not None}")
```

### Test Functions Locally
```bash
# Start emulator
./dev.sh

# Test endpoint
curl http://localhost:5001/<project-id>/us-central1/functionName
```

## Common Pitfalls to Avoid

❌ **Don't** use FastAPI patterns (old architecture)
❌ **Don't** modify legacy files in `backend/src/presentation/api/`
❌ **Don't** create new venv without Python 3.11
❌ **Don't** use `localhost:8000` (old FastAPI URL)
❌ **Don't** skip DTOs for validation
❌ **Don't** put business logic in handlers
❌ **Don't** forget error handling
❌ **Don't** use `any` type in TypeScript

✅ **Do** follow Clean Architecture
✅ **Do** use Cloud Functions patterns
✅ **Do** use `localhost:5001` for functions
✅ **Do** validate with Pydantic DTOs
✅ **Do** put business logic in use cases
✅ **Do** handle errors properly
✅ **Do** use strict types

## Quick Reference

### URLs
- Local Functions: `http://localhost:5001/<project-id>/us-central1/<functionName>`
- Emulator UI: `http://localhost:4000`
- Web App: `http://localhost:3000`

### Commands
```bash
./setup.sh              # Setup project
./dev.sh                # Start development
./deploy.sh             # Deploy to production
./cleanup.sh            # Remove legacy files
pytest backend/tests/   # Run tests
```

### File Paths
- Functions: `backend/functions/main.py`
- Handlers: `backend/functions/handlers/http_handlers.py`
- Use Cases: `backend/src/application/use_cases/`
- Entities: `backend/src/domain/entities.py`
- Repositories: `backend/src/infrastructure/repositories.py`
- Container: `backend/src/infrastructure/container.py`

## When in Doubt

1. **Check @AGENTS.md** for project context
2. **Read relevant docs** in `docs/`
3. **Follow existing patterns** in the codebase
4. **Ask for clarification** rather than guessing
5. **Preserve Clean Architecture** above all else

## Your Goals

- ✅ Write clean, maintainable code
- ✅ Follow Clean Architecture strictly
- ✅ Use serverless patterns correctly
- ✅ Maintain type safety
- ✅ Handle errors properly
- ✅ Document when needed
- ✅ Test your changes

---

**Remember:** This is a **template project**. Code you write will be used by many developers. Make it exemplary. 🎯
