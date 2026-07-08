# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

### Core development

```bash
flutter pub get          # Install dependencies
flutter clean            # Clean build artifacts
flutter analyze          # Static analysis / lint
```

### Running the app

```bash
flutter run --flavor development --target lib/main_development.dart   # Development flavor
flutter run --flavor staging --target lib/main_staging.dart           # Staging flavor
flutter run --flavor production --target lib/main_production.dart     # Production flavor
```

### Testing

```bash
very_good test --coverage --test-randomize-ordering-seed random       # All tests with coverage
flutter test test/path/to/test.dart                                   # Single test file
dart run bloc_tools:bloc lint .                                        # Bloc linting
```

### Translations

```bash
flutter gen-l10n --arb-dir="lib/l10n/arb"  # Generate translations from ARB files
```

## Architecture

Feature-based clean architecture. Each feature lives under `lib/features/<feature>/` and is self-contained.

```
lib/
├── main_development.dart      # Development flavor entry point
├── main_staging.dart          # Staging flavor entry point
├── main_production.dart       # Production flavor entry point
├── features/
│   ├── splash/                # Splash/onboarding screen
│   ├── home/                  # Product listing
│   ├── products/              # Product detail + domain models + services
│   └── cart/                  # Cart state + domain models
├── shared/
│   ├── dio_client.dart        # Dio singleton provider (base URL, timeouts, interceptors)
│   ├── error_interceptor.dart # Converts DioException → AppException
│   ├── app_exception.dart     # Sealed exception hierarchy
│   └── screen_size.dart       # Screen size utility for responsive layouts
└── l10n/
    ├── arb/                   # ARB translation files (app_en.arb, app_es.arb)
    ├── gen/                   # Generated translation classes
    └── l10n.dart              # Localization initialization
```

### Multi-flavor setup

Three flavors for different environments: **development**, **staging**, **production**. Each has a separate entry point (`main_<flavor>.dart`) that configures environment-specific settings (base URL, logging, etc.). Build and run with `--flavor` and `--target` flags.

### State management

Riverpod (`flutter_riverpod ^2.5.1`). Patterns in use:

- `Provider` — singleton dependencies (Dio client)
- `FutureProvider` — async data fetching (products list, product detail)
- `StateNotifierProvider` — mutable state machines (cart)

Screens extend `ConsumerWidget` or `ConsumerStatelessWidget`. `AsyncValue` is pattern-matched with `when(data:, error:, loading:)`.

### Testing

Unit and widget tests live in `test/`. Run with `very_good test --coverage` to generate coverage reports (output in `coverage/lcov.info`). Mocking uses `mocktail`. Bloc linting validates state management patterns.

### Data layer

No repository abstraction — providers call service classes directly.

- **Domain models**: Plain Dart classes with `fromJson()` factories (`Product`, `CartItem`)
- **Services**: Dio-based HTTP wrappers under `features/<feature>/services/`
- **API**: `https://fakestoreapi.com` — configured in `shared/dio_client.dart`

### Error handling

`AppException` is a sealed class with four variants: `NetworkException`, `TimeoutException`, `ServerException`, `UnknownException`. `ErrorInterceptor` in `shared/error_interceptor.dart` converts `DioException` to the appropriate variant. Error messages are written in Spanish (es-AR).

### Navigation

Manual `Navigator.push()` — no routing package.

### Localization

ARB (Application Resource Bundle) files at `lib/l10n/arb/` manage translations:
- `app_en.arb` — English strings
- `app_es.arb` — Spanish strings

Add new strings to `app_en.arb`, then add translations to locale-specific files. Run `flutter gen-l10n` to generate the `AppLocalizations` class. In widgets, access translations via `context.l10n.<stringKey>` after importing `package:bagapp/l10n/l10n.dart`.

Supported locales are declared in iOS `Info.plist` under `CFBundleLocalizations`.

### Responsive layouts

Use `ScreenSize` extension (from `shared/screen_size.dart`) to check screen dimensions and build adaptive layouts. Example: `context.isMobile` or `context.isTablet`.
