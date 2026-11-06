# DropVolley

A DropVolley is an application to see tennis fixtures, see live scores, follow tournaments and players to stay updated with tennis sport.

---

## Features

- Authentication
- Player Profiles
- Rankings
- Match Discovery
- Tournaments
- Clubs
- Following Players & Tournaments
- Live Scores
- Settings
- Multi-language Support
- Light & Dark Themes

---

## Tech Stack

| Category | Technology |
|----------|------------|
| Framework | Flutter |
| Language | Dart |
| Architecture | Feature First + Clean Architecture |
| State Management | flutter_bloc |
| Routing | GoRouter |
| Dependency Injection | get_it |
| Networking | Dio |
| Backend | Firebase |
| Local Storage | SharedPreferences, Hive |
| Localization | Flutter Intl (.arb) |
| Design System | flutter_screenutil |
| JSON Serialization | json_serializable |
| Image Caching | cached_network_image |
| Logging | logger |

---

## Project Architecture

The project follows a **Feature First + Clean Architecture** approach.

- **Feature First** keeps all files related to a feature together, making the project easier to navigate and maintain.
- **Clean Architecture** separates Presentation, Domain, and Data layers to ensure a clear separation of responsibilities.

Shared infrastructure such as networking, dependency injection, theming, localization, logging, storage, and reusable UI components are placed inside the `core` module and reused throughout the application.

For detailed architecture documentation, refer to:

- `docs/architecture.md`

---

## Project Structure

```text
lib/
├── app/
│   ├── config/           # Application initialization and startup configuration
│   ├── localization/     # Localization configuration
│   ├── router/           # GoRouter configuration
│   └── theme/            # Theme configuration
│
├── core/
│   ├── constants/        # Global constants
│   ├── design_system/    # App dimensions, spacing, radius, typography, icon sizes
│   ├── di/               # Dependency Injection
│   ├── errors/           # Exceptions and Failures
│   ├── extensions/       # Global extensions
│   ├── logger/           # Centralized logging
│   ├── network/          # Dio client and API configuration
│   ├── presentation/     # Shared widgets, dialogs and bottom sheets
│   ├── settings/         # App level settings (Theme, Locale)
│   └── storage/          # Local storage implementation
│
├── features/             # Application features
│
├── generated/
│   └── l10n/             # Generated localization files
│
└── l10n/                 # ARB localization files
```

Every user-facing functionality is implemented inside the `features` directory. Shared implementations that can be reused across multiple features belong inside the `core` module.

---

## Prerequisites

The following tool versions are verified to work with this project.

| Tool | Version |
|------|---------|
| Flutter | 3.47.2 |
| Dart SDK | 3.13.2 |
| Xcode | 26.6 |
| Android Studio | Latest Stable (Recommended) |
| Android SDK | Installed via Android Studio |
| CocoaPods | Latest Stable |
| Git | Latest Stable |
| Firebase CLI | Latest Stable |
| FlutterFire CLI | Latest Stable |

Before proceeding, ensure Flutter is correctly configured.

```bash
flutter doctor
```

Resolve any reported issues before running the project.

---

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/SohamShedale/drop_volley.git
cd drop_volley
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Install the FlutterFire CLI if it is not already installed.

```bash
dart pub global activate flutterfire_cli
```

Login to Firebase.

```bash
firebase login
```

Configure the Flutter project.

```bash
flutterfire configure
```

This command generates the required `firebase_options.dart` file for the selected Firebase project.

> Ensure you select the correct Firebase project (Development, Staging, or Production) during configuration.

---

## Running the Project

Run the application using:

```bash
flutter run
```

For a specific device:

```bash
flutter run -d <device-id>
```

List available devices:

```bash
flutter devices
```

---

## Code Generation

The project uses code generation for localization and JSON serialization.

Generate all required files using:

```bash
dart run build_runner build --delete-conflicting-outputs
```

During development, you can continuously watch for changes:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

## Build Commands

DropVolley supports multiple flavors (`dev` and `prod`). Use the following commands to generate platform-specific release and development binaries.

### Android Builds

- **Production App Bundle (Google Play Store)**
  Builds an Android App Bundle (`.aab`) for production. This format is optimized for Google Play Store publishing with dynamic feature delivery and smaller download sizes.
  ```bash
  flutter build appbundle --flavor prod
  ```

- **Production Release APK (Direct Distribution / Production Testing)**
  Builds a standalone release APK (`.apk`) using the production flavor. Useful for local testing of release builds, manual device verification, or direct sideloading.
  ```bash
  flutter build apk --release --flavor prod
  ```

- **Development Release APK (QA / Staging Testing)**
  Builds a release-mode APK configured with the development flavor. Recommended for QA testers and internal stakeholders to test realistic release-mode performance against dev services.
  ```bash
  flutter build apk --release --flavor dev
  ```

- **Development Debug APK (Local Testing / Troubleshooting)**
  Builds a debug-mode APK configured with the development flavor. Allows installing and inspecting a development build directly on physical test devices without an active IDE session.
  ```bash
  flutter build apk --debug --flavor dev
  ```

### iOS Builds

- **Production App Store Package (IPA)**
  Generates an iOS App Store archive and `.ipa` file using the production flavor, suitable for App Store submission or TestFlight distribution.
  ```bash
  flutter build ipa --flavor prod
  ```

- **Production App Store Package with Custom Export Options**
  Builds the production `.ipa` utilizing a custom export options plist (`ios/ExportOptions.plist`) for specific signing identities, provisioning profiles, or distribution methods (e.g. ad-hoc, enterprise, or App Store).
  ```bash
  flutter build ipa --flavor prod --export-options-plist=ios/ExportOptions.plist
  ```

- **Development IPA (Internal Testing / TestFlight Dev)**
  Generates an `.ipa` package using the development flavor for distributing dev builds via TestFlight or internal testing channels.
  ```bash
  flutter build ipa --flavor dev
  ```

- **Production iOS Build without Code Signing (CI/CD Pipelines)**
  Compiles the iOS release `.app` bundle for the production flavor without performing code signing. Typically used in CI/CD environments where signing is handled in a downstream step (e.g., via Fastlane or custom signing certificates).
  ```bash
  flutter build ios --flavor prod --no-codesign
  ```

---

## Useful Commands

### Analyze Project

```bash
flutter analyze
```

### Run Tests

```bash
flutter test
```

### Format Code

```bash
bash tool/format.sh
```

### Clean Build Files

```bash
flutter clean
```

### Upgrade Dependencies

```bash
flutter pub upgrade
```

### Get Packages

```bash
flutter pub get
```

---

## Documentation

Project-specific documentation is available inside the `docs` directory.

| Document | Description |
|----------|-------------|
| `docs/architecture.md` | Project architecture, data flow and dependency rules |
| `docs/development_guide.md` | Development conventions, coding guidelines and best practices |

Please read these documents before contributing to the project.