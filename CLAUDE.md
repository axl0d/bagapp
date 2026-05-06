# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
flutter pub get          # Install dependencies
flutter run              # Run the app
flutter analyze          # Static analysis / lint
flutter test             # Run all tests
flutter test test/path/to/test.dart  # Run a single test file
flutter clean            # Clean build artifacts
```

## Architecture

Feature-based clean architecture. Each feature lives under `lib/features/<feature>/` and is self-contained.

```
lib/
├── main.dart               # Entry point — ProviderScope wraps MaterialApp
├── features/
│   ├── splash/             # Splash/onboarding screen
│   ├── home/               # Product listing
│   ├── products/           # Product detail + domain models + services
│   └── cart/               # Cart state + domain models
└── shared/
    ├── dio_client.dart         # Dio singleton provider (base URL, timeouts, interceptors)
    ├── error_interceptor.dart  # Converts DioException → AppException
    └── app_exception.dart      # Sealed exception hierarchy
```

### State management

Riverpod (`flutter_riverpod ^2.5.1`). Patterns in use:

- `Provider` — singleton dependencies (Dio client)
- `FutureProvider` — async data fetching (products list, product detail)
- `StateNotifierProvider` — mutable state machines (cart)

Screens extend `ConsumerWidget` or `ConsumerStatelessWidget`. `AsyncValue` is pattern-matched with `when(data:, error:, loading:)`.

### Data layer

No repository abstraction — providers call service classes directly.

- **Domain models**: Plain Dart classes with `fromJson()` factories (`Product`, `CartItem`)
- **Services**: Dio-based HTTP wrappers under `features/<feature>/services/`
- **API**: `https://fakestoreapi.com` — configured in `shared/dio_client.dart`

### Error handling

`AppException` is a sealed class with four variants: `NetworkException`, `TimeoutException`, `ServerException`, `UnknownException`. `ErrorInterceptor` in `shared/error_interceptor.dart` converts `DioException` to the appropriate variant. Error messages are written in Spanish (es-AR).

### Navigation

Manual `Navigator.push()` — no routing package.
