# Deploy Cloud Function

Safely deploy Firebase Cloud Functions with validation.

## When to Use

When deploying functions to staging or production environments.

## Workflow

### Step 1: Pre-Deploy Validation

```bash
# Verify Python syntax and imports
cd backend/functions && python -c "import main"

# Run pre-flight checks
# (invoke pre-flight skill)
```

If validation fails, stop and fix issues.

### Step 2: Identify Functions to Deploy

- If specific function names given, deploy only those
- Otherwise deploy all functions

```bash
# List current functions
firebase functions:list
```

### Step 3: Deploy

```bash
# Deploy specific function
firebase deploy --only functions:functionName

# Or deploy all functions
firebase deploy --only functions
```

### Step 4: Post-Deploy Verification

```bash
# Check for startup errors (wait 30s for cold start)
firebase functions:log --limit 20

# Hit health endpoint
curl -s https://us-central1-<project-id>.cloudfunctions.net/health
```

### Step 5: Report

- Deployment status (success/failure)
- Any startup errors in logs
- Health check result
- Rollback instructions if issues found

## Common Deployment Issues

| Issue | Symptom | Fix |
|-------|---------|-----|
| Missing dependency | `ModuleNotFoundError` in logs | Add to `functions/requirements.txt` |
| Import path error | `ImportError` at startup | Check `sys.path` in handlers |
| Memory exceeded | Function crashes silently | Increase memory in `firebase.json` |
| Timeout | Function killed after 60s | Increase timeout or optimize code |
| Secret not found | `KeyError` for env var | Set via `firebase functions:secrets:set` |
