# Provider State Management Practice

A Flutter practice project for learning state management with the **Provider** package, covering different Provider concepts through small, focused examples.

## Purpose

This repository contains hands-on practice examples built while learning Provider in Flutter. Each example isolates one concept — such as `ChangeNotifier`, `Consumer`, `MultiProvider`, and `ValueNotifier` — so the state-management pattern can be understood on its own before being applied in larger apps.

## Concepts Practiced

- **ChangeNotifier + notifyListeners** — provider classes that hold state and notify listening widgets when it changes
- **MultiProvider** — registering multiple providers at the top of the widget tree in `main.dart`
- **Consumer** — rebuilding only the widgets that depend on a provider's state
- **context.read** — accessing a provider to call its methods without rebuilding
- **ValueNotifier / ValueListenableBuilder** — lightweight state for a single value
- **setState vs Provider** — comparison notes in `why_provider.dart`

## Examples Included

- **Counter** — incrementing a count value through a provider
- **Slider value** — updating UI from a slider (0.0–1.0) via provider state
- **Favorites list** — adding and removing favorite items with shared list state
- **Light switch** — toggling an on/off state
- **Dark / light theme** — switching the app `ThemeMode` from provider state
- **Login form** — password visibility toggle and loading state managed by an auth provider, with an HTTP POST login request

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **State Management:** Provider (`provider` package)
- **Networking:** `http` package (login request example)

## Project Structure

```
lib/
├── main.dart
├── why_provider.dart
├── provider/
│   ├── auth_provider.dart
│   ├── count_provider.dart
│   ├── example_one_provider.dart
│   ├── favorite_provider.dart
│   ├── light_provider.dart
│   └── theme_changer_provider.dart
└── screen/
    ├── count_example.dart
    ├── dark_theme.dart
    ├── example_one_screen.dart
    ├── favorite/
    ├── light_switch.dart
    ├── login.dart
    └── value_notify_listner.dart
```

## Screenshots

| Login — Password Hidden | Login — Password Visible | Login Loading |
| --- | --- | --- |
| ![Login Password Hidden](screenshots/login-password-hidden.png) | ![Login Password Visible](screenshots/login-password-visible.png) | ![Login Loading](screenshots/login-loading.png) |

## Getting Started

```bash
git clone https://github.com/IKRAM-UL-HAQ63/provider_course.git
cd provider_course
flutter pub get
flutter run
```

The app opens on the login screen example. The other screens are standalone practice examples in `lib/screen/` and can be run by setting them as the `home` widget in `main.dart`.

## Author

**IKRAM UL HAQ**

- GitHub: [IKRAM-UL-HAQ63](https://github.com/IKRAM-UL-HAQ63)
- LinkedIn: [IKRAM UL HAQ](https://www.linkedin.com/in/ikram-ul-haq3/)
