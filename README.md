# GigWork

[![Flutter](https://img.shields.io/badge/Flutter-Material%203-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-Auth%20%26%20Firestore-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![State Management](https://img.shields.io/badge/State-Riverpod-00A8E8)](https://riverpod.dev)

**GigWork** is a fast, mobile-first task manager built for gig workers. Plan upcoming jobs, keep deadlines visible, and prioritize daily work from a clean Material 3 dashboard on Android and iOS.

---

## Table of Contents

- [Features](#features)
- [Tech Stack & Architecture](#tech-stack--architecture)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Configure Firebase](#configure-firebase)
  - [Install and Run](#install-and-run)
- [Data Model & Storage](#data-model--storage)
- [Development & Testing](#development--testing)
- [Contributing & License](#contributing--license)

---

## Features

- **Email & Password Authentication:** Complete sign-up, sign-in, and sign-out flows with client-side form validation and clear authentication error handling.
- **Full Task CRUD:** Create, view, edit, and delete tasks quickly from a mobile-friendly UI.
- **Rich Task Fields:** Track `title`, optional `description`, `dueDate`, `priority`, and `isCompleted` status.
- **One-Tap Completion:** Toggle tasks between complete and incomplete with a single tap.
- **Search & Filtering:** Filter by priority or completion status, and search across task titles and descriptions.
- **Smart Deadline Grouping:** Automatically sorts tasks chronologically and groups them into **Overdue**, **Today**, **Tomorrow**, **This Week**, and **Later**.
- **Polished Material 3 UX:** Includes onboarding, clear empty states, and distinct priority indicators.
- **Isolated Per-User Cloud Data:** Each user's tasks live in a dedicated subcollection scoped to their account ID.

---

## Tech Stack & Architecture

| Layer / Area | Technology / Pattern |
| --- | --- |
| **UI & Framework** | Flutter, Material 3 |
| **State Management** | Riverpod |
| **Authentication** | Firebase Authentication (Email/Password) |
| **Database** | Cloud Firestore |
| **Architecture** | Feature-based Clean Architecture (`data`, `domain`, `presentation`) |

GigWork separates Firebase data access from domain entities and UI widgets. Riverpod providers wire repository implementations into presentation state while keeping business logic decoupled from framework details.

---

## Project Structure

```text
lib/
├── core/
│   ├── error/                  # Shared failure types
│   ├── theme/                  # App colors and Material 3 theme
│   └── utils/                  # Form validators
├── features/
│   ├── auth/
│   │   ├── data/               # Firebase Auth data source and repository
│   │   ├── domain/             # User entity and repository contract
│   │   └── presentation/       # Riverpod providers and auth screens
│   └── tasks/
│       ├── data/               # Firestore data source, model, and repository
│       ├── domain/             # Task entity and repository contract
│       └── presentation/       # Riverpod state, screens, and widgets
├── firebase_options.dart       # Generated FlutterFire configuration
└── main.dart                   # Firebase initialization and app entry point
```

## Screenshots

The app includes onboarding, sign-in, and task-list screens. Screenshot files were not present in the repository checkout, so no broken image links are included. Add the images under `docs/screenshots/` and link them here to display them on GitHub.
