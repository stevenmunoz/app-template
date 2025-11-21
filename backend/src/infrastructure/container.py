"""Dependency injection container."""

from dependency_injector import containers, providers
from google.cloud.firestore_v1 import AsyncClient

from src.application.use_cases.auth_use_cases import LoginUseCase, RefreshTokenUseCase
from src.application.use_cases.user_use_cases import (
    CreateUserUseCase,
    DeleteUserUseCase,
    GetUserUseCase,
    ListUsersUseCase,
    UpdateUserUseCase,
)
from src.domain.services import AuthenticationService
from src.infrastructure.database import get_firestore
from src.infrastructure.repositories import UserRepository


class Container(containers.DeclarativeContainer):
    """Application dependency injection container."""

    # Configuration
    wiring_config = containers.WiringConfiguration(
        modules=[
            "src.presentation.api.v1.endpoints.users",
            "src.presentation.api.v1.endpoints.auth",
            "src.presentation.api.v1.endpoints.agents.chat",
        ]
    )

    # Firestore client (singleton)
    db = providers.Singleton(get_firestore)

    # Repositories
    user_repository = providers.Factory(
        UserRepository,
        db=db,
    )

    # Domain Services
    auth_service = providers.Factory(
        AuthenticationService,
        user_repository=user_repository,
    )

    # Use Cases - User
    create_user_use_case = providers.Factory(
        CreateUserUseCase,
        user_repository=user_repository,
    )

    get_user_use_case = providers.Factory(
        GetUserUseCase,
        user_repository=user_repository,
    )

    update_user_use_case = providers.Factory(
        UpdateUserUseCase,
        user_repository=user_repository,
    )

    list_users_use_case = providers.Factory(
        ListUsersUseCase,
        user_repository=user_repository,
    )

    delete_user_use_case = providers.Factory(
        DeleteUserUseCase,
        user_repository=user_repository,
    )

    # Use Cases - Auth
    login_use_case = providers.Factory(
        LoginUseCase,
        auth_service=auth_service,
    )

    refresh_token_use_case = providers.Factory(
        RefreshTokenUseCase,
    )
