# GigWork

**A simple task manager for gig workers.** Plan upcoming work, keep deadlines visible, and prioritize each task from one clean, mobile-friendly dashboard.

GigWork is a Flutter application with Firebase Authentication and Cloud Firestore. Its interface is designed for quick task entry and at-a-glance tracking on Android and iOS.

## Features

- **Email and password accounts** with sign-up, sign-in, sign-out, form validation, and helpful authentication errors.
- **Task management** to create, view, edit, and delete tasks.
- **Task details** including a title, optional description, due date, priority, and completion status.
- **Completion tracking** with a one-tap complete/incomplete control.
- **Filters and search** by priority and completion status, plus search across task titles and descriptions.
- **Due-date ordering** from earliest to latest, with overdue, today, tomorrow, this-week, and later groupings.
- **Responsive Material 3 interface** with onboarding, clear empty states, and priority indicators.
- **Per-account cloud data**: each user's tasks are stored in their own Firestore collection.

## Built with

| Area | Technology |
| --- | --- |
| App and UI | Flutter, Material 3 |
| State management | Riverpod |
| Authentication | Firebase Authentication (email/password) |
| Task storage | Cloud Firestore |
| Architecture | Feature-based clean architecture |

## Getting started

### Prerequisites

- Flutter SDK and the Dart SDK version required by [`pubspec.yaml`](pubspec.yaml)
- A Firebase project with **Email/Password** sign-in enabled and **Cloud Firestore** created
- An Android or iOS device/emulator (or another Firebase-configured Flutter target)

### Configure Firebase

This repository contains generated Firebase configuration for the project's current Firebase app. To connect GigWork to your own Firebase project:

1. In the Firebase console, create a project and enable **Authentication → Sign-in method → Email/Password**.
2. Create a **Cloud Firestore** database.
3. Install and sign in to the [Firebase CLI](https://firebase.google.com/docs/cli), then install the [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup).
4. From the project root, run:

   ```bash
   flutterfire configure
   ```

   Select your Firebase project and the platforms you intend to run. This regenerates `lib/firebase_options.dart` and the platform-specific configuration files.

5. In **Firestore → Rules**, deploy rules that restrict each account to its own tasks. For example:

   ```text
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId}/tasks/{taskId} {
         allow read, write: if request.auth != null
                            && request.auth.uid == userId;
       }
     }
   }
   ```

   Review and adapt rules before production deployment. Do not use open rules that allow unauthenticated access.

### Install and run

```bash
flutter pub get
flutter run
```

## Task data

Tasks are stored at:

```text
users/{userId}/tasks/{taskId}
```

Each Firestore document contains `id`, `title`, `description`, `dueDate`, `priority`, and `isCompleted`. The app queries the signed-in user's tasks and applies search, filters, and due-date sorting in the client.

**Storage note:** task persistence is provided by Cloud Firestore. This project does not currently implement a separate local task database or promise offline task access.

## Project structure

```text
lib/
├── core/
│   ├── error/          # Shared failure types
│   ├── theme/          # App colors and Material theme
│   └── utils/          # Form validators
├── features/
│   ├── auth/
│   │   ├── data/       # Firebase Auth data source and repository
│   │   ├── domain/     # User entity and repository contract
│   │   └── presentation/ # Riverpod providers and auth screens
│   └── tasks/
│       ├── data/       # Firestore data source, model, and repository
│       ├── domain/     # Task entity and repository contract
│       └── presentation/ # Riverpod state, screens, and widgets
├── firebase_options.dart
└── main.dart           # Firebase initialization and app entry point
```

The feature layers keep Firebase data access separate from domain entities and the UI, while Riverpod providers connect repositories to presentation state.

## Development

Run the analyzer and automated tests from the project root:

```bash
flutter analyze
flutter test
```

## Screenshots

The app includes onboarding, sign-in, and task-list screens. Screenshot files were not present in the repository checkout, so no broken image links are included. Add the images under `docs/screenshots/` and link them here to display them on GitHub.
