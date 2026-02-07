#!/bin/bash
# Cleanup script - Remove legacy FastAPI files
# Run from project root: ./cleanup.sh

set -e

echo "🗑️  Legacy FastAPI Cleanup"
echo "=========================="
echo ""

# Confirmation prompt
read -p "This will delete legacy FastAPI files. Continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Cleanup cancelled."
    exit 0
fi

echo ""
echo "Starting cleanup..."
echo ""

# Remove FastAPI application
if [ -f "backend/src/main.py" ]; then
    rm backend/src/main.py
    echo "  ✓ Removed backend/src/main.py"
else
    echo "  ⊗ backend/src/main.py (already removed)"
fi

# Remove FastAPI presentation layer
if [ -d "backend/src/presentation/api" ]; then
    rm -rf backend/src/presentation/api/
    echo "  ✓ Removed backend/src/presentation/api/"
else
    echo "  ⊗ backend/src/presentation/api/ (already removed)"
fi

if [ -f "backend/src/presentation/middleware.py" ]; then
    rm backend/src/presentation/middleware.py
    echo "  ✓ Removed backend/src/presentation/middleware.py"
else
    echo "  ⊗ backend/src/presentation/middleware.py (already removed)"
fi

if [ -f "backend/src/presentation/exception_handlers.py" ]; then
    rm backend/src/presentation/exception_handlers.py
    echo "  ✓ Removed backend/src/presentation/exception_handlers.py"
else
    echo "  ⊗ backend/src/presentation/exception_handlers.py (already removed)"
fi

if [ -f "backend/src/presentation/dependencies.py" ]; then
    rm backend/src/presentation/dependencies.py
    echo "  ✓ Removed backend/src/presentation/dependencies.py"
else
    echo "  ⊗ backend/src/presentation/dependencies.py (already removed)"
fi

echo ""
echo "✅ Cleanup complete!"
echo ""

# Check for remaining FastAPI references
echo "🔍 Checking for remaining FastAPI references..."
if grep -r "fastapi\|uvicorn\|@router\|@app\." backend/src/ --include="*.py" 2>/dev/null | grep -v "# " ; then
    echo ""
    echo "⚠️  Warning: Found FastAPI references above"
else
    echo "  ✓ No FastAPI references found"
fi

echo ""
echo "📋 Next steps:"
echo "  1. Recreate backend venv:"
echo "     cd backend && rm -rf venv && python3.11 -m venv venv"
echo "     source venv/bin/activate && pip install -r requirements.txt"
echo ""
echo "  2. Test development environment:"
echo "     ./dev.sh"
echo ""
echo "  3. Run tests:"
echo "     cd backend && source venv/bin/activate && pytest tests/"
echo ""
