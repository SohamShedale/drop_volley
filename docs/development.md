# Development Guide

This document defines the development conventions followed throughout the DropVolley project.

Following these guidelines ensures the codebase remains consistent, maintainable, and easy to understand.

---

# General Principles

- Follow the existing architecture and project structure.
- Prefer consistency over personal coding preferences.
- Avoid introducing new patterns when an existing solution already exists.
- Keep business logic out of the UI layer.
- Keep widgets focused on rendering UI.
- Write reusable and composable code whenever possible.

---

# Project Architecture

The project follows **Feature First + Clean Architecture**.

Every feature is divided into three layers:

```text
Presentation
    ↓
Domain
    ↓
Data
```

## Presentation

Responsible for:

- Screens
- Widgets
- BLoC
- UI State
- User Interaction

Presentation should never directly communicate with:

- Dio
- Hive
- SharedPreferences
- Firebase
- REST APIs

---

## Domain

Responsible for:

- Business logic
- Repository contracts
- Entities
- Use Cases (if applicable)

The Domain layer should remain independent from Flutter and third-party implementations.

---

## Data

Responsible for:

- Repository implementations
- Remote data sources
- Local data sources
- Network requests
- Data caching
- Model serialization

The Data layer is the only layer allowed to know where the data actually comes from.

---

# Dependency Rules

Always follow the dependency flow below.

```text
UI
↓
Bloc
↓
Use Case (optional)
↓
Repository
↓
Remote / Local Data Source
↓
REST API / Local Storage
```

Never bypass any layer.

Examples:

✅ Screen → Bloc

✅ Bloc → Repository

✅ Repository → Remote Data Source

❌ Screen → Dio

❌ Screen → Hive

❌ Bloc → Dio

❌ Bloc → SharedPreferences

❌ Widget → Repository

---

# Extensions

The project provides extensions to simplify access to frequently used classes and improve code readability.

Always prefer the provided extensions over directly accessing framework classes.

---

## Theme

Instead of:

```dart
Theme.of(context).extension<AppColors>()!
```

Use:

```dart
context.color
```

Example:

```dart
Container(
  color: context.color.primary,
)
```

Benefits:

- Cleaner code
- Better readability
- Consistent access throughout the application

If a `BuildContext` is not available, use the centralized theme implementation provided by the application instead of manually accessing colors or creating new color instances.

---

## Localization

Instead of:

```dart
AppLocalizations.of(context)!
```

Use:

```dart
context.locale
```

Example:

```dart
Text(
  context.locale.login,
)
```

Benefits:

- Shorter syntax
- Easier to read
- Consistent throughout the project

### Without BuildContext

Sometimes localization is required where a `BuildContext` is not available (for example inside services, exceptions or utility classes).

In such cases, use the application's centralized localization implementation.

Avoid creating your own localization instances or hardcoding text.

---

# Theme

The application uses a centralized theme.

Never use:

```dart
Colors.blue
Colors.red
Colors.black
Colors.white
Theme.of(context)
```

Instead, always use the provided theme extension.

Example:

```dart
context.color.primary
context.color.onPrimary
context.color.surface
context.color.error
```

Using the centralized theme ensures:

- Light theme compatibility
- Dark theme compatibility
- Consistent colors throughout the application
- Easier future design changes

---

# Design System

The application follows a centralized design system.

Avoid using hardcoded values for UI elements.

## Spacing

❌ Don't

```dart
SizedBox(height: 16)

Padding(
  padding: EdgeInsets.all(20),
)
```

✅ Do

```dart
AppSpacing.md

Padding(
  padding: EdgeInsets.all(AppSpacing.lg),
)
```

---

## Border Radius

❌ Don't

```dart
BorderRadius.circular(12)
```

✅ Do

```dart
AppRadius.md
```

---

## Font Sizes

❌ Don't

```dart
Text(
  "Hello",
  style: TextStyle(
    fontSize: 16,
  ),
)
```

✅ Do

```dart
Text(
  "Hello",
  style: TextStyle(
    fontSize: AppFontSize.md,
  ),
)
```

---

## Icon Sizes

❌ Don't

```dart
Icon(
  Icons.add,
  size: 24,
)
```

✅ Do

```dart
Icon(
  Icons.add,
  size: AppIconSize.md,
)
```

---

## Dimensions

All responsive dimensions should come from the centralized design system.

Do not introduce arbitrary spacing, radius, icon sizes or typography values unless they become part of the design system.

If a new reusable size is required, add it to the appropriate design system class instead of hardcoding it in a widget.

---

# Localization Guidelines

Every user-visible string must be localized.

❌ Don't

```dart
Text("Login")
```

✅ Do

```dart
Text(context.locale.login)
```

---

All localization keys must be added to the corresponding `.arb` file.

Never leave visible strings hardcoded inside:

- Widgets
- Dialogs
- Bottom Sheets
- SnackBars
- Error Messages
- Empty States
- Buttons

---

After modifying any `.arb` file, regenerate the localization files before running the application.

```bash
flutter gen-l10n
```

or

```bash
dart run build_runner build --delete-conflicting-outputs
```

depending on the generator being used.

---

# Generated Files

The following directories contain generated source code.

```text
lib/generated/
```

These files are generated automatically.

Never modify generated files manually.

Any changes made to generated files will be lost the next time code generation is executed.

---

# Logging

The project uses a centralized logging system for debugging and development purposes.

Always use the centralized logger instead of `print()`.

## Allowed

Logging is allowed inside:

- Remote Data Sources
- Local Data Sources
- Repository Implementations
- BLoCs (only when debugging or logging important state transitions)

Example:

```dart
logger.i('Fetching player details');
logger.e('Failed to fetch rankings', error: exception);
```

## Not Allowed

Do not use logger inside:

- Models
- Entities
- Widgets
- Screens
- Domain Layer
- Extensions

Keeping logging inside the data layer prevents unnecessary logs from UI rendering and keeps business logic clean.

---

# Networking

All network requests must go through the centralized networking layer.

Never create new `Dio` instances.

Never call REST APIs directly from:

- Screens
- Widgets
- BLoCs
- Cubits

Always follow this flow:

```text
UI
↓
Bloc
↓
Repository
↓
Remote Data Source
↓
Api Client (Dio)
↓
REST API
```

The API client is responsible for:

- Base URL
- Headers
- Authentication
- Timeouts
- Interceptors
- Logging
- Error Mapping

---

# Local Storage

The application provides centralized local storage implementations.

Do not directly create new instances of:

- SharedPreferences
- Hive

Always use the storage layer provided by the project.

---

## SharedPreferences

Use SharedPreferences only for lightweight application preferences.

Examples:

- Selected Theme
- Selected Language
- Onboarding Status
- Feature Flags
- Simple Boolean or Integer Preferences

Do not store large or structured data inside SharedPreferences.

---

## Hive

Use Hive for application data that requires caching.

Examples:

- API Responses
- User Information
- Lists
- Cached Objects

Hive should only be accessed through repositories or local data sources.

Screens and BLoCs should never communicate with Hive directly.

---

# Error Handling

Avoid throwing generic exceptions.

❌ Don't

```dart
throw Exception("Something went wrong");
```

✅ Do

Use the centralized exception and failure classes defined in the project.

Errors should be mapped inside the Data layer and exposed to the Presentation layer as Failures.

This ensures consistent error handling across the application.

---

# Dependency Injection

All dependencies must be registered inside the project's Dependency Injection module.

Do not manually instantiate services or repositories using `new` or constructors throughout the application.

Instead, retrieve registered dependencies through the centralized DI container.

This keeps object creation centralized and simplifies testing.

---

# Models

Models should only represent data.

Models should not contain:

- Business Logic
- Network Calls
- Logging
- UI Logic

Their responsibility is serialization and deserialization only.

---

# Widgets

Widgets should only be responsible for rendering UI.

Avoid placing:

- API calls
- Business logic
- Complex calculations
- Local storage access

inside widgets.

If logic grows beyond simple UI behaviour, move it into the appropriate BLoC or Repository.

---

# BLoC Guidelines

A BLoC should coordinate business logic and state updates.

A BLoC should:

- Receive Events
- Coordinate with Repositories
- Emit States

A BLoC should not:

- Call Dio directly
- Access Hive directly
- Access SharedPreferences directly

---

# Repository Guidelines

Repositories are the single source responsible for deciding where data comes from.

They determine whether data should be loaded from:

- Remote APIs
- Local Cache

Presentation and Domain layers should never need to know where the data originated.

---

# Code Generation

Whenever models or localization resources are modified, regenerate the required source files.

```bash
dart run build_runner build --delete-conflicting-outputs
```

or

```bash
dart run build_runner watch --delete-conflicting-outputs
```

Generated files should never be edited manually.

---

# General Conventions

- Keep methods small and focused.
- Prefer composition over inheritance.
- Avoid duplicate code.
- Write self-explanatory method and variable names.
- Keep files focused on a single responsibility.
- Reuse existing components before creating new ones.
- Follow the existing architecture and coding conventions throughout the project.