# Linkly Flutter Client

Linkly is a Flutter client for the URL Shortener REST API. It follows the
feature-first Clean Architecture and BLoC approach used by the Flutter starter
and Zeptra frontend.

## Features

- Sign up and log in with JWT-based authentication.
- Store the JWT in platform secure storage and attach it as a Bearer token.
- Create short links and list the signed-in user's links.
- Copy a short link or open it to follow the API redirect.
- Restore a saved session on app startup and sign out.
- Light and dark Material 3 themes.

## Architecture and data flow

```text
Screens and form widgets
       │ dispatch feature events
       ▼
AuthBloc / UrlsBloc
       │ call domain contracts
       ▼
AuthRepository / UrlRepository
       │ map typed API models to domain values
       ▼
Retrofit services ── Dio ── secure token interceptor
       │ JSON over HTTP / Bearer JWT
       ▼
URL Shortener API (/api/v1)
```

`lib/core/` owns shared configuration, Dio, response/error handling, secure
storage, dependency injection, routing, and theme tokens. Each feature lives in
`lib/features/<feature>/{data,domain,presentation}`. Repositories return
`ApiResult` values so BLoCs can render loading, success, and failure states
without depending on Dio or API response formats.

The backend returns the short code as `shortUrl` in the URL list, and a full
redirect URL plus `urlSlug` when shortening. The client normalizes both forms
into the same domain entity and builds the redirect link from `BASE_URL`.
The backend currently responds with HTTP 404 and `"No URLs found"` for an empty
account; the URL repository maps only that response to an empty collection.

## Requirements and setup

- Flutter and Dart matching the SDK constraint in `pubspec.yaml`.
- A configured Flutter target (Android, iOS, desktop, or web).
- Internet access to the hosted API, or a locally running backend.

```bash
cp .env.example .env
flutter pub get
dart run build_runner build
flutter run
```

`BASE_URL` is the versioned API root. The default points to the hosted Render
service:

```dotenv
BASE_URL=https://url-shortner-typscript.onrender.com/api/v1
```

For local development, point it at the backend and use the platform-specific
host address (for example, `http://10.0.2.2:8000/api/v1` for an Android
emulator). The hosted free-tier API can take 30–60 seconds to respond after
being idle; the client allows up to 75 seconds for a response.

## API endpoints used

| Method | Endpoint | Purpose | Authentication |
| --- | --- | --- | --- |
| `POST` | `/users/signup` | Create account and return token | Public |
| `POST` | `/users/login` | Authenticate and return token | Public |
| `POST` | `/urls/shorten` | Create short link | Bearer token |
| `GET` | `/urls` | List current user's links | Bearer token |
| `GET` | `/urls/:shortCode` | Redirect to destination | Public |

The full API documentation is available at
[Postman URL Shortener API](https://documenter.getpostman.com/view/49037879/2sBYPzWAng).

## Development

```bash
dart run build_runner build --delete-conflicting-outputs
dart format lib test
flutter analyze
flutter test
```
