# 📱 Task Manager App

A modern, offline-first Flutter task management application built with Dart.

## 🎯 Problem Statement

This app solves the challenge of effective task management by providing an intuitive, 
offline-capable solution with features like priority management, categorization, and 
progress tracking - without the complexity of existing solutions.

## ✨ Features

- ✅ Create, edit, and delete tasks
- 🏷️ Categorize tasks (Work, Personal, Shopping, Study)
- ⭐ Set priority levels (High, Medium, Low)
- 📅 Set due dates with reminders
- 💾 Local SQLite database (works offline)
- 🔍 Search and filter functionality
- 📊 Analytics dashboard
- 🌙 Dark mode support

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio / VS Code

### Installation
git clone https://github.com/yourusername/task_manager_app.git
cd task_manager_app
flutter pub get
flutter run

## 📦 Tech Stack

- **Framework:** Flutter 3.x
- **Language:** Dart 3.x
- **State Management:** Provider
- **Database:** SQLite
- **UI:** Material Design 3

## 📸 Screenshots

[Add screenshots here]

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
## Project Structure
 
  Root Structure

task_manager_app/
├── android/          # Android-specific configs
├── ios/              # iOS-specific configs
├── lib/              # Main Dart source code
├── test/             # Unit/integration tests (mirrors lib/)
├── assets/           # Images, fonts, icons
├── pubspec.yaml      # Dependencies & app metadata
├── README.md         # Project docs & setup
├── .gitignore        # Ignores build/ & IDE files
└── analysis_options.yaml  # Linter rules


Lib Folder Breakdown

lib/
├── main.dart                 # App entry point, providers setup
├── core/                     # Shared utilities across features
│   ├── constants/            # Colors, strings, sizes
│   ├── theme/                # Light/dark themes
│   ├── utils/                # Helpers (date format, validators)
│   └── widgets/              # Reusable UI components (buttons, cards)
├── features/                 # Feature modules
│   └── tasks/                # Main task management feature
│       ├── data/             # Data sources
│       │   ├── models/       # Task model (id, title, priority, due_date)
│       │   └── repositories/ # Local DB repo (SQLite/Hive)
│       ├── domain/           # Business logic
│       │   └── usecases/     # AddTask, DeleteTask, etc.
│       ├── presentation/     # UI layer
│       │   ├── providers/    # State management (Provider/Riverpod)
│       │   ├── screens/      # TaskListScreen, AddTaskScreen
│       │   └── widgets/      # Feature-specific widgets
│       └── tasks.dart        # Barrel export
└── app.dart                  # Root App widget with routing

## 👨‍💻 Author

**Samarth Maske**
- GitHub: https://github.com/Samarthmaske Task-Manager-Flutter-App
