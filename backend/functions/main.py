"""Cloud Functions entry points - Simplified template.

This is a bare minimum serverless template. Add your own functions here.
Each function is decorated with @functions_framework.http for HTTP triggers.
"""

import functions_framework
from flask import Request

from handlers import http_handlers


# ============================================================================
# EXAMPLE FUNCTIONS - Replace with your own
# ============================================================================

@functions_framework.http
def helloWorld(request: Request):
    """
    Simple hello world endpoint.

    Method: GET
    Query: ?name=YourName

    Example: /helloWorld?name=Alice
    """
    return http_handlers.hello_world(request)


@functions_framework.http
def createItem(request: Request):
    """
    Example: Create an item.

    Method: POST
    Body: {"name": "Item name", "description": "..."}
    """
    return http_handlers.create_item(request)


@functions_framework.http
def getItems(request: Request):
    """
    Example: Get items list.

    Method: GET
    """
    return http_handlers.get_items(request)


@functions_framework.http
def health(request: Request):
    """
    Health check endpoint.

    Method: GET
    """
    return {
        "status": "healthy",
        "service": "scalable-app-template",
        "version": "1.0.0"
    }, 200
