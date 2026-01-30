# 📋 Task Manager - Clean Architecture Flutter App

A beautiful, feature-rich task management application built with Flutter following strict **Clean Architecture** principles. Manage your daily tasks with an elegant, modern interface powered by Material Design 3.

![Flutter](https://img.shields.io/badge/Flutter-3.10.4+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

### 🎯 Core Functionality
- ✅ **Create Tasks** - Add tasks with titles and detailed descriptions
- ✅ **Toggle Completion** - Mark tasks as complete/incomplete with smooth animations
- ✅ **Delete Tasks** - Remove tasks with confirmation dialogs
- ✅ **Progress Tracking** - Visual progress indicators and motivational messages
- ✅ **Persistent Storage** - SQLite database for offline data persistence
- ✅ **Real-time Updates** - Instant UI updates with BLoC state management

### 🎨 Modern UI/UX
- 🎨 **Material Design 3** - Latest Material You design system
- ✨ **Smooth Animations** - Engaging micro-interactions and transitions
- 📊 **Progress Visualization** - Beautiful progress cards with statistics
- 🎭 **Empty States** - Thoughtful empty state designs
- 📱 **Responsive Design** - Optimized for all screen sizes
- 🌓 **Theme Support** - Automatic light/dark theme adaptation

### 🏗️ Architecture Excellence
- 🏛️ **Clean Architecture** - Strict separation of concerns
- 🎯 **SOLID Principles** - Maintainable and extensible code
- 🔄 **BLoC Pattern** - Reactive state management
- 💉 **Dependency Injection** - Loose coupling with GetIt
- ⚠️ **Error Handling** - Functional error handling with Either types
- ✅ **Testable** - Each layer can be tested independently

## 📸 Screenshots

> Add your app screenshots here

## 🚀 Quick Start

### Prerequisites
```bash
Flutter SDK: 3.10.4 or higher
Dart SDK: 3.0 or higher
```

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd task_to_do
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production
```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Windows
flutter build windows --release
```

## 🏛️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│  (UI, BLoC, Widgets, Pages)            │
├─────────────────────────────────────────┤
│           Domain Layer                  │
│  (Entities, Use Cases, Repositories)   │
├─────────────────────────────────────────┤
│            Data Layer                   │
│  (Models, Data Sources, Repositories)  │
└─────────────────────────────────────────┘
```

### Layer Details

#### 📱 Presentation Layer
- **BLoC**: State management with flutter_bloc
- **Pages**: Screen-level widgets
- **Widgets**: Reusable UI components
- **Dependency**: Only on Domain layer

#### 🎯 Domain Layer
- **Entities**: Pure business objects
- **Use Cases**: Business logic operations
- **Repositories**: Abstract contracts
- **Dependency**: None (pure Dart)

#### 💾 Data Layer
- **Models**: Data transfer objects
- **Data Sources**: External data operations
- **Repository Impl**: Concrete implementations
- **Dependency**: On Domain layer abstractions

## 📦 Dependencies

### Core
```yaml
flutter_bloc: ^8.1.3    # State management
get_it: ^7.6.4          # Dependency injection
equatable: ^2.0.5       # Value equality
```

### Data
```yaml
sqflite: ^2.3.0         # Local database
path: ^1.8.3            # Path utilities
```

### Functional Programming
```yaml
dartz: ^0.10.1          # Either type for error handling
```

## 📁 Project Structure

```
lib/
├── core/
│   ├── database/
│   │   └── database_helper.dart
│   ├── error/
│   │   └── failures.dart
│   └── usecases/
│       └── usecase.dart
├── features/
│   └── tasks/
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── bloc/
│           ├── pages/
│           └── widgets/
├── injection_container.dart
└── main.dart
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/tasks/domain/usecases/get_all_tasks_test.dart
```

### Test Structure
- **Unit Tests**: Test business logic in isolation
- **Widget Tests**: Test UI components
- **Integration Tests**: Test complete workflows

## 🔧 Development

### Code Analysis
```bash
flutter analyze
```

### Format Code
```bash
flutter format .
```

### Check for Updates
```bash
flutter pub outdated
```

## 📚 Documentation

- [Architecture Guide](ARCHITECTURE.md) - Detailed architecture documentation
- [Usage Guide](USAGE_GUIDE.md) - User guide and best practices

## 🎯 Clean Architecture Benefits

1. **Independence** - Business logic independent of frameworks
2. **Testability** - Each layer tested independently
3. **Maintainability** - Changes isolated to specific layers
4. **Scalability** - Easy to add new features
5. **Flexibility** - Easy to swap implementations

## 🔮 Roadmap

### Version 2.0
- [ ] Task categories and tags
- [ ] Due dates and reminders
- [ ] Task priority levels
- [ ] Search and filtering
- [ ] Data export/import

### Version 3.0
- [ ] Cloud synchronization
- [ ] Collaborative tasks
- [ ] Analytics and insights
- [ ] Multiple themes
- [ ] Widgets for home screen

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Coding Standards
- Follow Clean Architecture principles
- Write tests for new features
- Follow Dart style guide
- Document public APIs
- Keep commits atomic and descriptive

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

Created with ❤️ by [Your Name]

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework
- **Material Design** - Beautiful design system
- **Uncle Bob** - Clean Architecture principles
- **BLoC Library** - Excellent state management

## 📞 Support

- 📧 Email: your.email@example.com
- 🐛 Issues: [GitHub Issues](https://github.com/yourusername/task_to_do/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/yourusername/task_to_do/discussions)

---

**Made with Flutter 💙**

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
