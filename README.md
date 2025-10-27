# Flutter Clean Architecture

A Flutter project implementing Clean Architecture principles with proper separation of concerns.

## Architecture Overview

This project follows **Clean Architecture** with three main layers:

### 1. **Presentation Layer** (`lib/feature/*/presentation/`)
- **State Management**: Using Riverpod (StateNotifierProvider)
- **UI Components**: Widgets, Pages, and State
- **Provider Logic**: AuthNotifier for business logic coordination

### 2. **Domain Layer** (`lib/feature/*/domain/`)
- **Entities**: Business objects (UserEntity)
- **Repositories**: Abstract interfaces (AuthRepository)
- **Use Cases**: Business logic (LoginUseCase, RegisterUseCase)

### 3. **Data Layer** (`lib/feature/*/data/`)
- **Data Sources**: Remote API calls (AuthRemoteDataSource)
- **Models**: Data transfer objects (UserModel)
- **Repository Implementations**: Concrete implementations (AuthRepositoryImpl)

### 4. **Core Layer** (`lib/core/`)
- **Network**: API client with Dio
- **Utils**: Resource wrapper, logging, helpers
- **Widgets**: Reusable UI components
- **Constants**: Colors, dimensions, strings, etc.

## Project Structure

```
lib/
├── core/                      # Shared utilities and constants
│   ├── common_widgets/       # Reusable widgets
│   ├── constants/            # App constants (colors, strings, etc.)
│   ├── network/              # API client
│   ├── theme/                # App theming
│   ├── usecases/             # Base use case interfaces
│   └── utils/                # Helpers and utilities
│
└── feature/                   # Feature modules
    ├── auth/                 # Authentication feature
    │   ├── data/             # Data layer
    │   │   ├── datasources/ # API calls
    │   │   ├── models/      # Data models
    │   │   └── repositories/ # Repository implementations
    │   ├── domain/          # Domain layer
    │   │   ├── entities/    # Business entities
    │   │   ├── repositories/ # Repository interfaces
    │   │   └── usecases/    # Business logic
    │   └── presentation/    # Presentation layer
    │       ├── pages/       # UI screens
    │       ├── provider/    # State management
    │       └── widgets/     # UI components
    └── splash/              # Splash screen feature
        └── presentation/
```

## Key Features

✅ **Clean Architecture** - Proper separation of concerns
✅ **Riverpod** - State management with StateNotifier
✅ **Repository Pattern** - Abstract interfaces for data access
✅ **Use Cases** - Single responsibility business logic
✅ **Resource Wrapper** - Unified state handling (Loading/Success/Failure)
✅ **Dependency Injection** - Manual DI with constructors
✅ **Error Handling** - Comprehensive error management

## Dependencies

- `flutter_riverpod` - State management
- `dio` - HTTP client
- `shared_preferences` - Local storage
- `go_router` - Navigation

## Getting Started

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK

### Installation

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Testing

For demo purposes, use these credentials:
- **Email**: `test@example.com`
- **Password**: `123456`

## Architecture Principles

1. **Independence**: Business logic is independent of frameworks and UI
2. **Testability**: Each layer can be tested independently
3. **Maintainability**: Clear boundaries and responsibilities
4. **Scalability**: Easy to add new features
5. **Dependency Rule**: Dependencies point inward (toward Domain)

## State Management Flow

```
User Action → Provider → UseCase → Repository → Data Source → API
                ↓                                 ↓
              State ←────────────────────────── Response
```

## How to Add a New Feature

1. Create feature folder structure (`data/`, `domain/`, `presentation/`)
2. Define domain entities and repository interfaces
3. Implement use cases
4. Create repository implementation in data layer
5. Build UI with providers in presentation layer
6. Wire everything in the provider

## Contributing

This project follows Clean Architecture best practices. When adding new features, ensure:
- Business logic stays in Domain layer
- Data operations stay in Data layer
- UI logic stays in Presentation layer
- Dependencies point inward (toward Domain)

## License

This project is open source and available for learning purposes.
