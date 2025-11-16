# 🚀 Weekend Project Assignment
## Flutter Application with Clean Architecture & BLoC Pattern

---

## 📋 Overview

An advanced practical project aimed at applying best practices and professional standards in Flutter application development, with a focus on building clean, maintainable, and scalable code.

**⏱️ Duration:** Two days (Friday to Sunday)

---

## 🎯 Learning Objectives

| Objective | Description |
|-----------|-------------|
| **Clean Architecture** | Implement professional clean architecture with clear layer separation |
| **BLoC Pattern** | Manage application state professionally and systematically |
| **Dependency Injection** | Use GetIt & Injectable for dependency management |
| **Data Handling** | Integration with local-remote database or external API |
| **Advanced Tools** | Use modern libraries and industry standards |
| **Clean Code** | Write readable, maintainable |

---

## 🛠️ Required Libraries

### Mandatory Usage

- ✅ **injectable** - For automatic Dependency Injection management
- ✅ **go_router** - For professional navigation between screens
- ✅ **equatable** - For easy object comparison
- ✅ **multiple_result** or similar (Either, Dartz) - For result and error handling
- ✅ **dart_mappable** or similar (Freezed, JsonSerializable) - For JSON conversion

---

## 💡 Choosing Your Project Idea

### ✅ Acceptance Criteria

The idea must be:
- **Purposeful** - Solves a real problem or meets a specific need
- **Logical** - Feasible within the given timeframe
- **Comprehensive** - Uses all required technical requirements
- **Practical** - Contains CRUD operations and data handling

### ❌ Unacceptable Ideas

- Random application without a clear purpose
- Extended "Hello World" without real value
- Application that doesn't use all technical requirements
- Static pages without business logic

### 💎 Suggested & Acceptable Ideas

#### 1️⃣ Personal Task Manager
**Purpose:** Organize daily tasks and increase productivity  
**Core Features:**
- Add, edit, and delete tasks
- Categorize tasks by priority and status
- Set deadlines and notifications
- Achievement and productivity statistics
- Search and filtering

#### 2️⃣ Expense Tracker
**Purpose:** Smart personal budget management  
**Core Features:**
- Record expenses and income
- Categorize financial transactions
- Visual financial reports (Charts)
- Set monthly budget and alerts
- Export reports

#### 3️⃣ Digital Library
**Purpose:** Organize and manage personal books  
**Core Features:**
- Add books with details
- Rate books and write reviews
- Track reading progress
- Smart categories (Read, Reading, Want to Read)
- Advanced search and filtering

#### 4️⃣ Recipe App
**Purpose:** Save and share favorite recipes  
**Core Features:**
- Add recipes with steps and ingredients
- Categorize by dish type
- Advanced search and filtering
- Automatic shopping list from ingredients
- Save favorite recipes

#### 5️⃣ Habit Tracker
**Purpose:** Build positive habits and monitor progress  
**Core Features:**
- Set daily/weekly habits
- Track daily commitment
- Statistics and visual reports
- Smart reminders
- Points and rewards system

#### 6️⃣ Booking Management System
**Purpose:** Organize appointments and reservations  
**Core Features:**
- Book appointments (salon, clinic, restaurant)
- Display available times
- Manage bookings (edit, cancel)
- Reminder notifications
- Past bookings history

#### 7️⃣ Smart Notes
**Purpose:** Organize ideas effectively  
**Core Features:**
- Create and edit notes
- Categories and tags
- Advanced and quick search
- Cloud sync (optional)
- Rich text formatting

#### 8️⃣ Fitness Tracker
**Purpose:** Track workouts and athletic progress  
**Core Features:**
- Log daily exercises
- Custom training plans
- Track weights and measurements
- Progress statistics and reports
- Set and monitor goals

---

## ⚠️ Important Notes

### 🚫 Pages That Don't Count
- **Splash Screen** - Initial loading screen
- **Onboarding** - App introduction screens
- **Static Pages** - Pages without business logic or external/internal data handling

### ✅ Pages That Count
Only pages that:
- Contain business logic
- Handle data (local or external)
- Built using complete Clean Architecture
- Use BLoC for state management

---

## 📐 Required Architecture

### 🗂️ Project Structure

```
lib/
├── 📁 core/
│   ├── errors/           # Error and exception handling
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── usecases/         # Base UseCase
│   │   └── usecase.dart
│   ├── utils/            # General helper utilities
│   │   ├── constants.dart
│   │   └── helpers.dart
│   └── network/          # Network configuration
│       └── network_info.dart
│
├── 📁 features/
│   └── [feature_name]/   # Each feature in separate folder
│       │
│       ├── 📂 data/
│       │   ├── datasources/      # Data sources
│       │   │   ├── local_datasource.dart
│       │   │   └── remote_datasource.dart
│       │   ├── models/           # Data models
│       │   │   └── model.dart
│       │   └── repositories/     # Repository implementation
│       │       └── repository_impl.dart
│       │
│       ├── 📂 domain/
│       │   ├── entities/         # Core entities
│       │   │   └── entity.dart
│       │   ├── repositories/     # Repository interfaces (Abstract)
│       │   │   └── repository.dart
│       │   └── usecases/         # Use cases
│       │       ├── get_items.dart
│       │       ├── add_item.dart
│       │       └── delete_item.dart
│       │
│       └── 📂 presentation/
│           ├── bloc/             # State management
│           │   ├── bloc.dart
│           │   ├── event.dart
│           │   └── state.dart
│           ├── pages/            # Main pages
│           │   └── page.dart
│           └── widgets/          # Reusable widgets
│               └── custom_widget.dart
│
└── 📄 injection_container.dart   # Dependency Injection setup
```

---

## 🏗️ Architecture Layers Explained

### 1️⃣ Presentation Layer
**Responsibilities:**
- Display user interface (UI)
- Handle user interactions
- Manage state via BLoC
- Display data only (no business logic)

**Components:**
- **BLoC:** State management and communication with Domain Layer
- **Pages:** Main application screens
- **Widgets:** Reusable UI components

### 2️⃣ Domain Layer
**Responsibilities:**
- Contains core business logic
- Completely independent from other layers
- Defines application rules and behavior

**Components:**
- **Entities:** Core entities (pure data models)
- **UseCases:** Specific use cases
- **Repository Interface:** Interfaces for data handling

**UseCase Example:**
```dart
class GetTasksUseCase {
  final TaskRepository repository;
  
  Future<Result<List<Task>>> call() {
    return repository.getTasks();
  }
}
```

### 3️⃣ Data Layer
**Responsibilities:**
- Handle data sources
- Convert data to/from Entities
- Implement Repository Interfaces

**Components:**
- **Models:** Data models with JSON Serialization
- **DataSources:** Local (Database) or Remote (API)
- **Repository Implementation:** Actual implementation of interfaces

---

## 📊 Evaluation Criteria

| Criterion | Weight | Details |
|-----------|--------|---------|
| **Architecture** | 30% | Correct implementation of Clean Architecture |
| **State Management** | 20% | Professional use of BLoC |
| **Code Quality** | 20% | Code cleanliness and adherence to standards |
| **Functionality** | 15% | Feature completeness and proper functionality |
| **Required Libraries** | 10% | Use of all specified libraries |
| **User Interface** | 5% | Clean and user-friendly design |

---

## 🎓 Tips for Success

1. **Start with Planning** - Draw a diagram of features and screens before coding
2. **Follow the Architecture** - Don't deviate from the specified structure
3. **Write Clean Code** - Use clear names and comments when needed
4. **Test Continuously** - Verify each feature works before moving to the next
5. **Use Git** - Save your progress regularly
6. **Ask When Needed** - Don't hesitate to seek help

---

## 📚 Useful Resources

- [Clean Architecture Guide](https://resocoder.com/flutter-clean-architecture-tdd/)
- [BLoC Pattern Documentation](https://bloclibrary.dev/)
- [GetIt & Injectable](https://pub.dev/packages/injectable)
- [Go Router Documentation](https://pub.dev/packages/go_router)

---

**🌟 Remember: The goal isn't just to finish the project, but to learn how to build professional, scalable applications!**

---

*Last Updated: November 2025*
