# Titan Partner App

A Flutter application demonstrating **Clean Architecture** with **BLoC pattern**, comprehensive testing, localization, and modern UI design principles.

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Features](#features)
- [Project Structure](#project-structure)
- [Setup Instructions](#setup-instructions)
- [Dependencies](#dependencies)
- [API Configuration](#api-configuration)
- [Design System](#design-system)
- [Localization](#localization)
- [Testing](#testing)
- [Running the App](#running-the-app)
- [Code Organization](#code-organization)

## 🎯 Overview

This Flutter application showcases best practices in mobile app development, including:

- **Clean Architecture** - Separation of concerns across Data, Domain, and Presentation layers
- **BLoC Pattern** - Reactive state management using Flutter BLoC
- **Comprehensive Testing** - Unit, Widget, and Integration tests
- **Localization** - Internationalization support with ARB files
- **Modern UI** - Centralized design system with reusable components
- **Error Handling** - Custom exception handling with user-friendly messages
- **Pagination** - Infinite scroll with API-based pagination

## 🏗️ Architecture

### Clean Architecture Layers

The project follows **Clean Architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────┐
│      Presentation Layer             │
│  (UI, BLoC, Widgets, Pages)        │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       Domain Layer                  │
│  (Business Logic, Use Cases,        │
│   Repository Interfaces)            │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        Data Layer                   │
│  (Data Sources, Models,             │
│   Repository Implementations)      │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        Core Layer                   │
│  (Network, Error Handling,          │
│   Constants, Theme)                │
└─────────────────────────────────────┘
```

### BLoC Pattern

The app uses **BLoC (Business Logic Component)** pattern for state management:

- **Events**: User actions (FetchFirstPage, FetchNextPage)
- **States**: UI states (Loading, Loaded, Error, Initial)
- **BLoC**: Business logic that transforms events into states

### Dependency Flow

```
Presentation → Domain → Data → Core
     ↓           ↓        ↓      ↓
   BLoC      UseCase   Repo   Network
```

## ✨ Features

- ✅ **Clean Architecture** with clear layer separation
- ✅ **BLoC State Management** for reactive UI updates
- ✅ **Pagination** with infinite scroll (10 items per page)
- ✅ **Localization** support (i18n) with ARB files
- ✅ **Comprehensive Testing** (15+ tests covering all layers)
- ✅ **Error Handling** with custom exceptions and user-friendly messages
- ✅ **Design System** with centralized theme and constants
- ✅ **Modular Widgets** - Reusable, stateless components
- ✅ **Platform-aware API Configuration** for iOS/Android
- ✅ **Custom Loader** - Animated loading indicator
- ✅ **Service Detail Page** - Detailed view with navigation
- ✅ **Network Error Handling** - Distinguishes connection issues

## 📁 Project Structure

```
lib/
├── core/                           # Core functionality shared across layers
│   ├── config/
│   │   └── api_config.dart        # Platform-aware API base URL configuration
│   ├── constants/
│   │   └── app_strings.dart       # Centralized string constants
│   ├── error/
│   │   └── app_exception.dart     # Custom exception classes
│   ├── network/
│   │   └── api_client.dart        # HTTP client with error handling
│   ├── theme/
│   │   └── app_theme.dart         # Design system (colors, spacing, typography)
│   └── widgets/
│       └── custom_loader.dart     # Animated loading indicator
│
├── data/                           # Data layer - External data sources
│   ├── datasources/
│   │   └── service_remote_datasource.dart  # API data source
│   ├── models/
│   │   ├── service_model.dart              # Service entity model
│   │   ├── pagination_model.dart           # Pagination metadata
│   │   └── service_response_model.dart     # API response wrapper
│   └── repositories/
│       └── service_repository_impl.dart    # Repository implementation
│
├── domain/                         # Domain layer - Business logic
│   ├── models/
│   │   └── service_result.dart    # Domain result model
│   ├── repositories/
│   │   └── service_repository.dart # Repository interface (contract)
│   └── usecases/
│       └── fetch_services_usecase.dart    # Business use case
│
├── presentation/                   # Presentation layer - UI
│   ├── bloc/
│   │   ├── service_bloc.dart      # BLoC for service state management
│   │   ├── service_event.dart     # BLoC events
│   │   └── service_state.dart     # BLoC states
│   ├── pages/
│   │   ├── home_page.dart         # Main page with service list
│   │   └── service_detail_page.dart # Service detail view
│   └── widgets/
│       ├── service_card.dart      # Reusable service card widget
│       ├── error_widget.dart      # Error display widget
│       ├── service_header.dart    # Service detail header
│       ├── description_card.dart  # Description display card
│       ├── service_info_card.dart # Service information card
│       └── info_row.dart         # Label-value row widget
│
├── l10n/                           # Localization files
│   ├── app_en.arb                 # English translations
│   ├── app_localizations.dart     # Generated localization class
│   └── app_localizations_en.dart  # Generated English implementation
│
└── main.dart                       # App entry point

test/
├── unit/                           # Unit tests
│   ├── data/
│   │   ├── datasources/
│   │   │   └── service_remote_datasource_test.dart
│   │   └── repositories/
│   │       └── service_repository_impl_test.dart
│   └── presentation/
│       └── bloc/
│           └── service_bloc_test.dart
│
├── widget/                         # Widget tests
│   ├── pages/
│   │   └── home_page_test.dart
│   └── widgets/
│       └── custom_loader_test.dart
│
└── integration/                    # Integration tests
    └── app_test.dart
```

## 🚀 Setup Instructions

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator / Physical Device

### Step 1: Clone the Repository

```bash
git clone <repository-url>
cd titanpartner
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Generate Localization Files

```bash
flutter gen-l10n
```

### Step 4: Generate Mock Files for Testing

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 5: Run the App

```bash
flutter run
```

## 📦 Dependencies

### Production Dependencies

- **flutter_bloc** (^8.1.6) - State management using BLoC pattern
- **equatable** (^2.0.5) - Value equality for state comparison
- **http** (^1.2.0) - HTTP client for API calls
- **intl** (^0.20.2) - Internationalization support
- **flutter_localizations** - Flutter localization delegates

### Development Dependencies

- **flutter_test** - Flutter testing framework
- **bloc_test** (^9.1.7) - Testing utilities for BLoC
- **mockito** (^5.4.4) - Mocking framework for tests
- **build_runner** (^2.4.11) - Code generation tool
- **flutter_lints** (^5.0.0) - Linting rules

## 🌐 API Configuration

### Base URL Configuration

The app uses platform-aware API configuration in `lib/core/config/api_config.dart`:

- **Android Emulator**: `http://10.0.2.2:8000`
- **iOS Simulator**: `http://localhost:8000`
- **Physical Devices**: Update `baseUrlForPhysicalDevice` with your computer's IP

### API Endpoint

```
GET /api/items.php?page={page}&limit={limit}
```

### Response Format

```json
{
  "success": true,
  "api": "Titan Group Partners Demo API",
  "version": "v1",
  "timestamp": "2025-12-24 13:29:40",
  "pagination": {
    "currentPage": 1,
    "limit": 10,
    "totalRecords": 24,
    "totalPages": 3,
    "hasNextPage": true,
    "hasPreviousPage": false
  },
  "data": [
    {
      "id": 1,
      "service": "Mergers & Acquisitions",
      "description": "Buy-side and sell-side advisory for strategic transactions"
    }
  ]
}
```

## 🎨 Design System

The app uses a centralized design system in `lib/core/theme/app_theme.dart`:

### Colors
- Primary colors and accent colors
- Error and success colors
- Dynamic accent color selection based on service ID

### Spacing
- Consistent spacing values (XS to XXXL)
- Padding and margin constants

### Typography
- Heading styles (Large, Medium, Small)
- Body text styles with variants
- Grey text variants for secondary information

### Components
- Card decorations
- Border radius values
- Elevation constants
- Icon sizes

**No hardcoded values** - All design values are centralized in `AppTheme`.

## 🌍 Localization

### Supported Languages

- English (en) - Default

### Adding New Languages

1. Create a new ARB file: `lib/l10n/app_{locale}.arb`
2. Add translations following the existing structure
3. Run `flutter gen-l10n` to generate localization files
4. Update `supportedLocales` in `main.dart`

### Usage

```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.servicesTitle)
```

### String Constants

All hardcoded strings are moved to `lib/core/constants/app_strings.dart` for consistency and easier maintenance.

## 🧪 Testing

### Test Coverage

The project includes **15+ tests** covering:

- ✅ Unit tests for data sources
- ✅ Unit tests for repositories
- ✅ Unit tests for BLoC state management
- ✅ Widget tests for UI components
- ✅ Integration tests for complete flows

### Running Tests

#### Run All Tests
```bash
flutter test
```

#### Run Unit Tests Only
```bash
flutter test test/unit/
```

#### Run Widget Tests Only
```bash
flutter test test/widget/
```

#### Run Integration Tests Only
```bash
flutter test test/integration/
```

### Test Structure

```
test/
├── unit/                    # Business logic tests
│   ├── data/               # Data layer tests
│   └── presentation/       # BLoC tests
├── widget/                 # UI component tests
└── integration/            # End-to-end flow tests
```

### Mocking

Tests use **Mockito** for creating mock dependencies:
- Mock repositories
- Mock data sources
- Mock API clients

Generate mocks with:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🏃 Running the App

### Development Mode

```bash
flutter run
```

### Release Mode

```bash
flutter run --release
```

### Specific Device

```bash
flutter devices                    # List available devices
flutter run -d <device-id>         # Run on specific device
```

## 📝 Code Organization

### Principles

1. **Separation of Concerns** - Each layer has a single responsibility
2. **Dependency Inversion** - Domain layer doesn't depend on Data layer
3. **Single Responsibility** - Each class has one reason to change
4. **DRY (Don't Repeat Yourself)** - Reusable components and constants
5. **Clean Code** - Meaningful names, small functions, clear structure

### Naming Conventions

- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables/Functions**: `camelCase`
- **Constants**: `camelCase` (in AppStrings/AppTheme)

### Widget Organization

- **Pages**: Full-screen views in `presentation/pages/`
- **Widgets**: Reusable components in `presentation/widgets/`
- **Stateless Widgets**: Preferred for UI components
- **Stateful Widgets**: Only when state management is needed

### Error Handling

Custom exception hierarchy:

```
AppException (abstract)
├── NetworkException
├── ServerException
├── ParsingException
└── UnknownException
```

All exceptions provide user-friendly messages through `AppStrings`.

### State Management Flow

```
User Action → Event → BLoC → Repository → Data Source → API
                                                          ↓
UI Update ← State ← BLoC ← Repository ← Data Source ← Response
```

## 🔄 Pagination

### Implementation

- **Page Size**: 10 items per page
- **Infinite Scroll**: Automatically loads next page when scrolling near bottom
- **State Management**: BLoC manages pagination state internally
- **API Integration**: Uses `hasNextPage` from API response

### Scroll Threshold

Pagination triggers when user scrolls within 100px of the bottom (configurable in `AppTheme.scrollThreshold`).

## 🛠️ Development Guidelines

### Adding New Features

1. **Domain Layer First**: Define interfaces and models
2. **Data Layer**: Implement data sources and repositories
3. **Presentation Layer**: Create BLoC, events, states, and UI
4. **Tests**: Write tests for each layer

### Code Style

- Follow Flutter/Dart style guide
- Use `flutter analyze` to check code quality
- Run `flutter format .` before committing

### Git Workflow

1. Create feature branch
2. Make changes following architecture
3. Write/update tests
4. Ensure all tests pass
5. Create pull request

## 📚 Key Concepts

### Clean Architecture Benefits

- **Testability**: Easy to test each layer independently
- **Maintainability**: Clear separation makes code easier to maintain
- **Scalability**: Easy to add new features without affecting existing code
- **Flexibility**: Can swap implementations (e.g., different data sources)

### BLoC Pattern Benefits

- **Separation**: Business logic separated from UI
- **Testability**: Easy to test business logic
- **Predictability**: Clear event → state flow
- **Reusability**: BLoC can be reused across different widgets

## 🐛 Troubleshooting

### Common Issues

1. **Localization not working**: Run `flutter gen-l10n`
2. **Tests failing**: Regenerate mocks with `build_runner`
3. **API connection issues**: Check `api_config.dart` for correct base URL
4. **Build errors**: Run `flutter clean && flutter pub get`

## 📄 License

This project is for demonstration purposes.

## 👥 Contributors

- Development Team

## 📞 Support

For issues or questions, please create an issue in the repository.

---

**Built with ❤️ using Flutter and Clean Architecture**
