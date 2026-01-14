# Calm Edutainment App

A high-quality, calm edutainment mobile application built with Flutter.

## 🏗 Architecture

This project follows **Clean Architecture** principles with a **Feature-First** folder structure.

### Tech Stack
- **Framework**: Flutter
- **State Management**: [Riverpod](https://riverpod.dev/)
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
- **Fonts**: [Google Fonts](https://pub.dev/packages/google_fonts)

### Folder Structure
```
lib/
├── core/
│   ├── theme/          # App Theme & Colors
│   ├── widgets/        # Shared Widgets
│   └── constants/      # App Constants
├── data/
│   ├── datasources/    # Mock Data & APIs
│   └── models/         # JSON Serialization
├── domain/
│   ├── entities/       # Business Objects
│   └── repositories/   # Interfaces
├── features/
│   ├── feed/           # Home Feed Feature
│   ├── onboarding/     # Onboarding Screens
│   └── ...
└── main.dart           # Entry Point
```

## 🚀 Getting Started

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Run the App**:
    ```bash
    flutter run
    ```

## 🎨 Design Guidelines
- **Calm UX**: No loud animations, soft colors.
- **Readability**: High contrast text, large fonts.
- **Vertical Scroll**: One card per screen for focus.
