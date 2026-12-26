# Flutter Starter

Reusable Flutter application starter following a feature-first Clean Architecture + BLoC layout. Contains only core infrastructure (networking, error handling, secure token storage, dependency injection, routing, environment config, and OS-adaptive light/dark theming) with no project-specific features, screens, repositories, or BLoCs.

## Stack

- **State Management:** `flutter_bloc`, `bloc`
- **Networking & APIs:** `dio`, `retrofit`, `retrofit_generator`
- **Code Generation & Models:** `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation`, `build_runner`
- **Functional & DI:** `dartz`, `get_it`
- **Config & Storage:** `flutter_dotenv`, `flutter_secure_storage`
- **Theme:** Material 3 `AppTheme.light` & `AppTheme.dark` using `ThemeMode.system` (follows OS dark/light mode automatically)

## Folder Structure

```text
lib/
├── main.dart                                # Loads .env, initializes GetIt, starts MaterialApp
├── core/
│   ├── apistatus/
│   │   └── api_status.dart                  # ApiStatus enum (initial, loading, success, failure)
│   ├── constants/
│   │   └── app_constants.dart               # Reads BASE_URL from .env
│   ├── di/
│   │   └── service_locator.dart             # GetIt registrations (core -> data -> domain -> bloc)
│   ├── errors/
│   │   ├── api_exceptions.dart              # Sealed ApiException hierarchy
│   │   └── api_exception_handler.dart       # Maps Dio/HTTP/system errors to ApiException
│   ├── network/
│   │   ├── api_response.dart                # Freezed ApiResponse<T> envelope matching Node starter
│   │   ├── api_result.dart                  # Freezed ApiResult<T> (success / failure)
│   │   ├── api_safe_call.dart               # Safe async wrapper returning ApiResult<T>
│   │   └── dio_client.dart                  # Configured Dio client + Bearer token interceptor
│   ├── routing/
│   │   └── route_manager.dart               # Named route constants + RouteGenerator
│   ├── storage/
│   │   └── token_storage_service.dart       # FlutterSecureStorage wrapper returning ApiResult
│   └── theme/
│       ├── app_colors.dart                  # Light/dark generic color tokens
│       ├── app_size.dart                    # AppSize, AppPadding, AppDuration tokens
│       └── app_theme.dart                   # Light & dark ThemeData builder
└── features/                                # Add <feature>/{data,domain,presentation} modules here
```

## Quick Start

```bash
cp .env.example .env
flutter pub get
dart run build_runner build
flutter run
```

## Adding a Feature

1. Create `lib/features/<feature>/{data,domain,presentation}`.
2. Define entities and an abstract repository returning `Future<ApiResult<T>>` in `domain/`.
3. Define Freezed models, mappers, Retrofit `@RestApi()` service, and repository implementation wrapped in `apiSafeCall` inside `data/`.
4. Run `dart run build_runner build`.
5. Register the Retrofit service, repository, and BLoC factory in `lib/core/di/service_locator.dart`.
6. Add route names and builders in `lib/core/routing/route_manager.dart`.

## Reusing in a New Project

1. Copy this directory into your new project repository.
2. Rename `name:` in `pubspec.yaml` and update package imports (`package:flutter_starter/...`).
3. Update Android `namespace`/`applicationId` and iOS bundle identifier.
4. Customize `AppColors` in `lib/core/theme/app_colors.dart` for your brand palette.
