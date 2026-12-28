# Daily Tasks Companion

A clean, local-first To-Do mobile application built with **Flutter** using a feature-first **MVVM** architecture and the **Repository pattern**. It uses **Provider** for state management, **Drift (SQLite)** for local task persistence, and **SharedPreferences** to store the user's name/nickname.

## Features

- **Today Tasks Screen:** Displays the current date, a personalized greeting (`Hello, <name>`), an inline **Edit Name** action, and the daily task list.
  - Check off completed tasks.
  - Delete tasks directly from the list.
  - Quick access **+** floating action button to add a new task.
- **New Task Dialog:** Lightweight modal dialog to add a task by title.
- **Edit Name Dialog:** Modal dialog to update your display name or nickname (up to 20 characters), persisted locally across app restarts.
- **Offline-First Storage:** All tasks and user preferences live locally on the device—no backend or onboarding required.



## Tech Stack

- **Framework:** Flutter & Dart
- **Architecture:** Feature-first MVVM + Repository Pattern
- **State Management:** Provider
- **Local Database:** Drift (SQLite) — for tasks
- **Local Preferences:** SharedPreferences — for username/nickname

## Project Structure

```text
lib/
├── core/                  # Shared app setup, database configuration, theme, and utilities
├── features/              # Feature-first modules
│   └── <feature>/
│       ├── data/          # Drift DAOs, SharedPreferences service, and repositories
│       ├── domain/        # Domain models and entities
│       └── presentation/  # UI layer
│           ├── viewmodels/ # ChangeNotifier ViewModels (state & business logic)
│           └── views/      # Screens and dialogs
└── main.dart              # App entry point and Provider setup


Getting Started
Prerequisites
Flutter SDK (stable channel)

VS Code or Android Studio with Flutter/Dart extensions

An Android emulator or physical device (iOS builds require macOS and Xcode)

Installation
Clone the repository:

Bash
git clone https://github.com/HAJS78/daily_tasks_companion.git
cd <your-repo-name>
Install dependencies:

Bash
flutter pub get
Generate Drift code (if you modify database tables):

Bash
dart run build_runner build 

Run the app:

Bash
flutter run

License
This project is open source and available under the MIT License.