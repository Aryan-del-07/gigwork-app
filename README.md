# GigWork

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase&logoColor=black)
![Riverpod](https://img.shields.io/badge/State%20Management-Riverpod-00A8E8)

**GigWork is a mobile-first task management app designed for gig workers who need a reliable way to organize jobs, deadlines, and daily priorities.**

The project demonstrates production-minded Flutter development: feature-based architecture, reactive state management, authenticated cloud data, form validation, and a focused Material 3 experience.

## Why this project

Gig workers often manage multiple short-term jobs across different platforms. GigWork brings those commitments into one simple workflow:

- Capture upcoming work quickly.
- See what is overdue, due today, or coming next.
- Prioritize tasks by urgency.
- Keep personal task data isolated and synchronized through Firebase.

## Product highlights

- **Authentication:** Email/password registration, login, logout, validation, and user-friendly error states.
- **Task lifecycle:** Create, read, update, delete, and complete tasks.
- **Useful task details:** Title, description, due date, priority, and completion status.
- **Fast discovery:** Search task titles and descriptions, then filter by priority or completion status.
- **Deadline awareness:** Tasks are sorted chronologically and grouped into Overdue, Today, Tomorrow, This Week, and Later.
- **Focused UX:** Onboarding, empty states, Material 3 styling, responsive forms, and clear destructive-action confirmation.
- **Secure data boundaries:** Each authenticated user's tasks are stored in a user-scoped Firestore collection.

## Technical overview

| Area | Implementation |
| --- | --- |
| Framework | Flutter |
| Language | Dart |
| UI | Material 3 |
| State management | Riverpod |
| Authentication | Firebase Authentication |
| Cloud database | Cloud Firestore |
| Local preference | SharedPreferences |
| Supporting packages | `intl`, `uuid`, `material_ui` |
| Architecture | Feature-based Clean Architecture |

### Architecture

The application separates responsibilities into three layers:

```text
Presentation  →  Domain  ←  Data
```

- **Presentation** contains screens, widgets, and Riverpod providers.
- **Domain** contains framework-independent entities and repository contracts.
- **Data** contains Firebase data sources, models, and repository implementations.
- **Core** contains shared theme, validation, and failure abstractions.

This structure keeps UI code focused on user experience while making data access and business rules easier to test and evolve.

## Project structure

```text
lib/
├── core/
│   ├── error/                  # Shared failure types
│   ├── theme/                  # Material 3 theme and app colors
│   └── utils/                  # Shared validators
├── features/
│   ├── auth/
│   │   ├── data/               # Firebase Auth data source and repository
│   │   ├── domain/             # User entity and repository contract
│   │   └── presentation/       # Auth providers, screens, and widgets
│   └── tasks/
│       ├── data/               # Firestore data source, model, and repository
│       ├── domain/             # Task entity and repository contract
│       └── presentation/       # Task state, screens, and widgets
├── firebase_options.dart       # FlutterFire platform configuration
└── main.dart                   # Firebase initialization and app entry point
```

## Getting started

### Prerequisites

- Flutter SDK with Dart 3.14 or later
- A configured Firebase project
- Android Studio, Xcode, or a supported Flutter desktop/web toolchain

### Run locally

```bash
git clone https://github.com/Aryan-del-07/gigwork-app.git
cd gigwork-app
flutter pub get
flutter run
```

### Firebase configuration

1. Create a Firebase project.
2. Enable **Email/Password** authentication.
3. Create a **Cloud Firestore** database.
4. Configure the supported Flutter platforms with FlutterFire CLI:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

5. Apply Firestore security rules that allow users to access only their own task subcollection.

> Do not commit service-account credentials or other private Firebase keys. The generated `firebase_options.dart` file contains client configuration, not administrative credentials.

## Testing

Run the automated test suite with:

```bash
flutter test
```

The test suite covers the onboarding-to-login flow and task filtering/sorting behavior.

## Engineering focus

This project showcases:

- Building a complete authenticated mobile workflow from onboarding to cloud-backed task management.
- Applying repository abstractions to keep Firebase-specific code out of the domain layer.
- Modeling asynchronous loading, error, and data states with Riverpod.
- Designing task filtering and date grouping around real user workflows.
- Writing focused widget and provider tests for critical user behavior.

## License

This project is available for portfolio and educational purposes.
