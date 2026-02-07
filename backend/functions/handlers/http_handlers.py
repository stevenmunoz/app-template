"""HTTP-triggered Cloud Functions - Simplified version."""
import sys
import os
from typing import Any, Dict, Tuple

from flask import Request

# Add parent directory to path for Clean Architecture imports
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '../../'))

from src.infrastructure.container import Container
from src.core.exceptions import AppException
from src.core.logging import setup_logging

# Global container (initialized once, reused across invocations)
_container = None


def get_container() -> Container:
    """Get or create container (lazy initialization)."""
    global _container
    if _container is None:
        # Setup logging
        setup_logging()

        # Create and wire container
        _container = Container()
        _container.wire(modules=_container.wiring_config.modules)

    return _container


def json_response(data: Any, status_code: int = 200) -> Tuple[Dict[str, Any], int]:
    """Create JSON response."""
    return data, status_code


# ============================================================================
# EXAMPLE ENDPOINTS - Replace with your own business logic
# ============================================================================

def hello_world(request: Request) -> Tuple[Dict[str, Any], int]:
    """Simple hello world endpoint."""
    name = request.args.get('name', 'World')
    return json_response({
        "message": f"Hello, {name}!",
        "service": "scalable-app-template"
    }, 200)


def create_item(request: Request) -> Tuple[Dict[str, Any], int]:
    """Example: Create an item."""
    try:
        data = request.get_json()

        # Add your business logic here
        # container = get_container()
        # use_case = container.your_use_case()
        # result = use_case.execute(data)

        return json_response({
            "message": "Item created",
            "data": data
        }, 201)
    except Exception as e:
        return json_response({"error": str(e)}, 500)


def get_items(request: Request) -> Tuple[Dict[str, Any], int]:
    """Example: Get items list."""
    try:
        # Add your business logic here
        # container = get_container()
        # use_case = container.list_items_use_case()
        # items = use_case.execute()

        return json_response({
            "items": [
                {"id": "1", "name": "Example Item 1"},
                {"id": "2", "name": "Example Item 2"}
            ]
        }, 200)
    except Exception as e:
        return json_response({"error": str(e)}, 500)
