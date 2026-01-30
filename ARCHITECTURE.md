# Task Manager - Clean Architecture Flutter App

A beautiful and feature-rich task management application built with Flutter following **Clean Architecture** principles.

## 🎯 Features

### ✨ Core Functionality
- **Create Tasks**: Add tasks with titles and detailed descriptions
- **Task Management**: Mark tasks as complete/incomplete with smooth animations
- **Delete Tasks**: Remove tasks with confirmation dialogs
- **Progress Tracking**: Visual progress indicators and statistics
- **Persistent Storage**: SQLite database for offline data persistence

### 🎨 Modern UI/UX
- **Material Design 3**: Latest Material You design system
- **Smooth Animations**: Engaging micro-interactions and transitions
- **Progress Visualization**: Beautiful progress cards with motivational messages
- **Empty States**: Thoughtful empty state designs
- **Responsive Design**: Optimized for different screen sizes
- **Dark/Light Theme**: Automatic theme adaptation

### 🏗️ Architecture Excellence
- **Clean Architecture**: Strict separation of concerns
- **SOLID Principles**: Maintainable and extensible code
- **BLoC Pattern**: Reactive state management
- **Dependency Injection**: Loose coupling with GetIt
- **Error Handling**: Functional error handling with Either types

## 🏛️ Architecture Overview

### Domain Layer (Business Logic)
```
lib/features/tasks/domain/
├── entities/task.dart              # Pure business objects
├── repositories/task_repository.dart # Abstract contracts
└── usecases/                       # Business operations
    ├── get_all_tasks.dart
    ├── create_task.dart
    ├── update_task.dart
    └── delete_task.dart
```

### Data Layer (Data Management)
```
lib/features/tasks/data/
├── models/task_model.dart          # Data transfer objects
├── datasources/                    # External data sources
│   └── task_local_data_source.dart
└── repositories/                   # Repository implementations
    └── task_repository_impl.dart
```

### Presentation Layer (UI)
```
lib/features/tasks/presentation/
├── bloc/                           # State management
│   ├── task_bloc.dart
│   ├── task_event.dart
│   └── task_state.dart
├── pages/                          # Screen widgets
│   └── task_list_page.dart
└── widgets/                        # Reusable components
    ├── task_item.dart
    ├── add_task_dialog.dart
    ├── empty_state_widget.dart
    └── task_stats_widget.dart
```

### Core Layer
```
lib/core/
├── database/database_helper.dart   # SQLite setup
├── error/failures.dart             # Error types
└── usecases/usecase.dart          # Base contracts
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.4 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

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

### Available Commands
```bash
# Run on specific device
flutter run -d <device_id>

# Build for release
flutter build apk --release

# Run tests
flutter test

# Analyze code
flutter analyze

# Check for outdated packages
flutter pub outdated
```

## 📱 App Screens & Features

### Main Task List
- **Progress Card**: Shows completion statistics with motivational messages
- **Task Items**: Beautiful cards with completion status and timestamps
- **Empty State**: Engaging illustration when no tasks exist
- **Floating Action Button**: Quick access to add new tasks

### Add Task Dialog
- **Modern Design**: Clean, focused interface for task creation
- **Validation**: Real-time form validation with helpful error messages
- **Auto-focus**: Keyboard automatically appears for quick input
- **Loading States**: Visual feedback during task creation

### Task Management
- **One-tap Toggle**: Quick completion status changes
- **Smooth Animations**: Satisfying visual feedback
- **Delete Confirmation**: Prevents accidental deletions
- **Timestamp Display**: Shows when tasks were created

## 🔧 Technical Implementation

### State Management (BLoC Pattern)
```dart
// Events
LoadTasksEvent()
CreateTaskEvent(title, description)
UpdateTaskEvent(task)
DeleteTaskEvent(id)

// States
TaskInitial()
TaskLoading()
TaskLoaded(tasks)
TaskError(message)
```

### Database Schema
```sql
CREATE TABLE tasks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  isCompleted INTEGER NOT NULL DEFAULT 0,
  createdAt TEXT NOT NULL,
  updatedAt TEXT
);
```

### Key Dependencies
```yaml
dependencies:
  flutter_bloc: ^8.1.3    # State management
  get_it: ^7.6.4          # Dependency injection
  sqflite: ^2.3.0         # Local database
  dartz: ^0.10.1          # Functional programming
  equatable: ^2.0.5       # Value equality
```

## 🧪 Testing Strategy

### Unit Tests
- **Domain Layer**: Test use cases with mocked repositories
- **Data Layer**: Test repository implementations with mocked data sources
- **Presentation Layer**: Test BLoC logic with mocked use cases

### Integration Tests
- **Database Operations**: Test SQLite CRUD operations
- **End-to-End Flows**: Test complete user workflows

### Widget Tests
- **UI Components**: Test individual widgets in isolation
- **User Interactions**: Test tap, scroll, and input behaviors

## 🔄 Data Flow

```
UI Event → BLoC → Use Case → Repository → Data Source → Database
                     ↓
UI Update ← BLoC ← Use Case ← Repository ← Data Source ← Database
```

## 🎨 Design System

### Color Palette
- **Primary**: Indigo (#6366F1)
- **Secondary**: Complementary colors from Material You
- **Surface**: Adaptive based on system theme
- **Error**: Material Design error colors

### Typography
- **Headlines**: Bold, clear hierarchy
- **Body Text**: Readable, accessible font sizes
- **Labels**: Subtle, informative text

### Components
- **Cards**: Elevated with rounded corners
- **Buttons**: Material 3 filled and text buttons
- **Input Fields**: Outlined with helpful labels
- **Progress Indicators**: Linear and circular variants

## 🚀 Performance Optimizations

- **Lazy Loading**: Efficient list rendering with ListView.builder
- **State Preservation**: Proper state management prevents unnecessary rebuilds
- **Database Indexing**: Optimized queries for fast data retrieval
- **Memory Management**: Proper disposal of controllers and streams

## 🔮 Future Enhancements

### Planned Features
- [ ] Task categories and tags
- [ ] Due dates and reminders
- [ ] Task priority levels
- [ ] Search and filtering
- [ ] Data export/import
- [ ] Cloud synchronization
- [ ] Collaborative tasks
- [ ] Analytics and insights

### Technical Improvements
- [ ] Offline-first architecture
- [ ] Background sync
- [ ] Push notifications
- [ ] Biometric authentication
- [ ] Accessibility improvements
- [ ] Performance monitoring

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Flutter Team** for the amazing framework
- **Material Design** for the design system
- **Clean Architecture** principles by Uncle Bob
- **BLoC Library** for state management patterns
