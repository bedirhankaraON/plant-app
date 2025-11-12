# 🌱 Plant App

![version: Flutter](https://img.shields.io/badge/Flutter-v3.35.6-%2302569B)

![version: Dart](https://img.shields.io/badge/Dart-v3.8.0-%2302569B)

## 🎯 About

Plant App is a modern mobile application developed for plant lovers and growing enthusiasts. Built with adherence to Clean Architecture principles, it features a maintainable, testable, and scalable codebase.

## 🚀 Installation

**Generate Dependencies**

You can use `sh init.sh` script instead of following commands :

To clear the build cache, run `flutter clean`

To get the flutter, run `flutter pub get`

To generate files, run `dart run build_runner build --delete-conflicting-outputs`

To generare localization keys, run `dart run easy_localization:generate -S assets/translations -O lib/core/localization -o locale_keys.g.dart -f keys`

```bash
sh init.sh
```

## ✨ Features

- 🎨 **Modern UI/UX**: Clean and user-friendly interface compatible with Material Design 3
- 🌓 **Dark Mode**: Full dark mode support
- 🌍 **Multi-language**: Multi-language support with Easy Localization
- 📱 **Responsive Design**: Design compatible with all screen sizes
- 🔄 **State Management**: Robust state management with BLoC/Cubit pattern
- 🧪 **High Test Coverage**: Unit tests, widget tests, and golden tests
- 🏗️ **Clean Architecture**: Separated concerns with layered architecture
- 💉 **Dependency Injection**: Dependency management with GetIt and Injectable
- 🔀 **Type-safe Routing**: Type-safe navigation with AutoRoute

### Main Modules

- **Onboarding**: User welcome and introduction screens
- **Paywall**: Subscription plans and trial period management
- **Dashboard**: Main screen, categories and questions module

## 🛠 Technologies

### Core Dependencies

| Package | Version | Description |
|---------|---------|-------------|
| [flutter_bloc](https://pub.dev/packages/flutter_bloc) | 9.1.1 | State Management (BLoC/Cubit) |
| [get_it](https://pub.dev/packages/get_it) | 8.0.0 | Service Locator / DI Container |
| [injectable](https://pub.dev/packages/injectable) | 2.6.0 | Code Generation for DI |
| [auto_route](https://pub.dev/packages/auto_route) | 10.2.0 | Type-safe Navigation |
| [dio](https://pub.dev/packages/dio) | 5.9.0 | HTTP Client |
| [easy_localization](https://pub.dev/packages/easy_localization) | 3.0.8 | Internationalization |
| [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) | 5.9.3 | Responsive UI |
| [equatable](https://pub.dev/packages/equatable) | 2.0.7 | Value Equality |
| [json_annotation](https://pub.dev/packages/json_annotation) | 4.9.0 | JSON Serialization |

### Dev Dependencies

| Package | Version | Description |
|---------|---------|-------------|
| [mocktail](https://pub.dev/packages/mocktail) | 1.0.0 | Mocking Framework |
| [golden_toolkit](https://pub.dev/packages/golden_toolkit) | 0.15.0 | Golden Tests |
| [very_good_analysis](https://pub.dev/packages/very_good_analysis) | 10.0.0 | Linting Rules |
| [build_runner](https://pub.dev/packages/build_runner) | 2.7.1 | Code Generation |
| [json_serializable](https://pub.dev/packages/json_serializable) | 6.11.1 | JSON Serialization Generator |
| [auto_route_generator](https://pub.dev/packages/auto_route_generator) | 10.2.5 | Route Generator |

## 🏛 Architecture

The project is structured according to **Clean Architecture** principles. Each feature is divided into three main layers:

```
Feature
├── Data Layer
│   ├── datasources/     # Remote and Local data sources
│   ├── models/          # DTOs (Data Transfer Objects)
│   ├── repositories/    # Repository implementations
│   └── services/        # API service definitions
│
├── Domain Layer
│   ├── entities/        # Business models
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic
│
└── Presentation Layer
    ├── cubit/           # State management (BLoC/Cubit)
    ├── pages/           # Page widgets
    └── widgets/         # Custom widgets
```

### Data Flow

```
UI (Pages/Widgets)
    ↓
Cubit (State Management)
    ↓
UseCase (Business Logic)
    ↓
Repository (Abstract)
    ↓
Repository Implementation
    ↓
DataSource (Remote/Local)
    ↓
DTO ←→ Entity Mapping
    ↓
UI Update
```

### Dependency Flow

```
Presentation → Domain ← Data
```

Presentation and Data layers depend on the Domain layer but are not dependent on each other. This is an implementation of the Dependency Inversion principle.

## 🧪 Testing

The project comes with comprehensive test coverage:

### Test Types

1. **Unit Tests**: Business logic and repository tests
2. **Widget Tests**: UI component tests
3. **Golden Tests**: Visual regression tests

### Running Tests

```bash
# Run all tests
flutter test

# Run a specific test file
flutter test test/features/dashboard/data/repositories/dashboard_repository_impl_test.dart

# Run with coverage report
flutter test --coverage

# Update golden tests
flutter test --update-goldens
```

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
