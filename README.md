# 💱 Currency Converter App

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.32.0-blue?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.8.0-blue?style=for-the-badge&logo=dart)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20Architecture-green?style=for-the-badge)
![State Management](https://img.shields.io/badge/State%20Management-BLoC-purple?style=for-the-badge)

*A modern Flutter application for real-time currency conversion with historical data visualization*

[Features](#-features) • [Architecture](#-architecture) • [Getting Started](#-getting-started) • [Testing](#-testing)

</div>

---

## ✨ Features

- 🔄 **Real-time Currency Conversion** - Convert between 170+ currencies instantly
- 📊 **Historical Data Visualization** - View exchange rate trends over the past 7 days
- 🌐 **Offline Support** - Cached currency data for offline usage
- 🎨 **Modern UI/UX** - Beautiful, intuitive interface with smooth animations
- ⚡ **Fast Performance** - Optimized for speed with efficient caching
- 🔒 **Reliable API** - Powered by ExchangeRate.host for accurate rates

## 🏗️ Architecture

This project follows **Clean Architecture** principles with **BLoC** state management for optimal separation of concerns and maintainability.

### 📁 Project Structure

```
lib/
├── core/                    # Core utilities & shared components
│   ├── error/              # Error handling & exceptions
│   ├── network/            # HTTP client & API constants
│   ├── theme/              # App theming & styling
│   ├── usecases/           # Shared use cases
│   └── utils/              # Utility functions
├── features/
│   └── currency/           # Currency feature module
│       ├── domain/         # Business logic layer
│       │   ├── entities/   # Domain entities
│       │   ├── repositories/# Repository interfaces
│       │   └── usecases/   # Business use cases
│       ├── data/           # Data layer
│       │   ├── data_sources/# Remote & local data sources
│       │   ├── models/     # Data models
│       │   └── repositories_impl/# Repository implementations
│       └── presentation/   # UI layer
│           ├── bloc/       # BLoC state management
│           ├── pages/      # Screen pages
│           └── widgets/    # Reusable widgets
└── injection_container.dart # Dependency injection setup
```

## 🚀 Getting Started

### 📋 Prerequisites

- **Flutter SDK** 3.32.0 or higher
- **Dart SDK** 3.8.0 or higher
- **Android Studio** or **VS Code** with Flutter extensions
- **Git** for version control

### 🔧 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/motalaatosman/currency_converter_app.git
   cd currency_converter_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for mocks, Hive adapters, etc.)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

## 🧪 Testing

The project includes comprehensive testing across all layers:

### 📊 Test Coverage

- ✅ **Unit Tests** - Business logic & use cases
- ✅ **Repository Tests** - Data layer with mocked dependencies
- ✅ **API Integration Tests** - External API connectivity
- ✅ **Widget Tests** - UI component testing

### 🏃‍♂️ Running Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/data/repository/currency_repository_test.dart

# Run with coverage report
flutter test --coverage
```

## 🛠️ Technology Stack

| Component                | Technology           | Purpose                             |
|--------------------------|----------------------|-------------------------------------|
| **Framework**            | Flutter 3.32.0       | Cross-platform UI development       |
| **Language**             | Dart 3.8.0           | Programming language                |
| **Architecture**         | Clean Architecture   | Code organization & maintainability |
| **State Management**     | BLoC                 | Predictable state management        |
| **HTTP Client**          | Dio                  | Network requests & API calls        |
| **Local Database**       | Hive                 | Offline data persistence            |
| **Image Caching**        | cached_network_image | Efficient image loading             |
| **Dependency Injection** | GetIt                | Service locator pattern             |
| **Testing**              | Mockito              | Mocking for unit tests              |

## 🌐 API Integration

### ExchangeRate.host API

We use the **ExchangeRate.host** API for real-time currency data:

- **Base URL**: `https://api.exchangerate.host`
- **Features**: Live rates, historical data, currency conversion
- **Response Format**: JSON
- **Rate Limits**: Generous free tier

### API Endpoints

| Endpoint     | Method | Description                    |
|--------------|--------|--------------------------------|
| `/list`      | GET    | Get list of currencies         |
| `/convert`   | GET    | Convert between currencies     |
| `/timeframe` | GET    | Historical data for date range |

## 💾 Local Storage

### Hive Database

We use **Hive** for local data persistence:

- **Type**: NoSQL key-value store
- **Benefits**: Fast, lightweight, pure Dart
- **Use Cases**: Currency list caching, offline support
- **Performance**: Excellent for small datasets

## 🎯 Key Benefits

### Why Clean Architecture?

- 🔒 **Separation of Concerns** - UI, business logic, and data are isolated
- 🧪 **Testability** - Easy to unit test business logic
- 📈 **Scalability** - Easy to add new features
- 🔄 **Maintainability** - Clear structure for long-term development

### Why BLoC?

- 📊 **Predictable State** - Clear state transitions
- 🧪 **Testable** - Easy to test state changes
- 🔄 **Reactive** - Automatic UI updates
- 📱 **Flutter Native** - Built for Flutter

