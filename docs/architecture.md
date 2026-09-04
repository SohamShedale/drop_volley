# Architecture

This document describes the overall architecture followed throughout the DropVolley application.

The primary goal of the architecture is to:

- Keep the codebase scalable.
- Keep features isolated.
- Separate responsibilities.
- Improve maintainability.
- Make testing easier.
- Ensure every feature follows the same implementation pattern.

---

# Architecture Overview

The project follows:

- Feature First Architecture
- Clean Architecture
- Repository Pattern
- BLoC State Management

The overall dependency flow is:

```text
Presentation
        ↓
     Domain
        ↓
       Data
```

Each layer has a single responsibility and should only communicate with the layer directly below it.

---

# Feature First

Every user-facing functionality belongs inside the `features` directory.

Example:

```text
features/
│
├── auth/
├── home/
├── matches/
├── rankings/
├── profile/
├── tournaments/
├── settings/
└── following/
```

Each feature is completely isolated from the others.

A feature should contain everything required for its implementation.

---

# Feature Structure

Each feature follows the same folder structure.

```text
features/
└── auth/
    ├── presentation/
    ├── domain/
    └── data/
```

---

## Presentation Layer

Responsible for everything related to the user interface.

Contains:

- Screens
- Widgets
- BLoCs
- Events
- States

Presentation should only communicate with the Domain layer.

Presentation must never know:

- REST APIs
- Dio
- Hive
- SharedPreferences
- Firebase implementation details

Its responsibility is only to display data and react to user interaction.

---

## Domain Layer

The Domain layer contains the business rules of the application.

It is independent from Flutter and third-party libraries.

Typical contents:

- Entities
- Repository Contracts
- Use Cases (if required)

The Domain layer knows nothing about:

- Dio
- Hive
- Firebase
- JSON
- Widgets

It only defines what the application should do.

---

## Data Layer

The Data layer contains all implementation details.

It is responsible for:

- Repository Implementations
- Remote Data Sources
- Local Data Sources
- Model Serialization
- API Calls
- Local Storage
- Data Mapping

This is the only layer that knows where data actually comes from.

---

# Shared Infrastructure

Anything that is reused across multiple features belongs inside the `core` module.

Examples:

- Networking
- Dependency Injection
- Storage
- Logging
- Localization
- Theme
- Shared Widgets
- Error Handling

Features should never duplicate these implementations.

---

# Dependency Rules

Always follow this dependency direction.

```text
Presentation
      ↓
Domain
      ↓
Data
```

Never reverse the dependency.

Examples:

✅ Presentation → Domain

✅ Domain → Repository Contract

✅ Data → Repository Implementation

❌ Data → Presentation

❌ Domain → Widgets

❌ Presentation → Dio

❌ Presentation → Hive

Following these rules keeps the application modular and prevents tight coupling between layers.

---

# Data Flow

Every feature follows the same request flow.

```text
User Action
      │
      ▼
UI (Screen)
      │
      ▼
Bloc
      │
      ▼
Repository
     ╱ ╲
    ╱   ╲
Local   Remote
Data     Data
Source   Source
    ╲   ╱
     ╲ ╱
      ▼
 Repository
      │
      ▼
    Bloc
      │
      ▼
      UI
```

Each layer has a specific responsibility.

---

# Request Flow

Let's understand the complete lifecycle of an API request.

Suppose the user opens the Rankings screen.

### Step 1

The screen dispatches an event.

```dart
context.read<RankingsBloc>().add(
  RankingsRequested(),
);
```

---

### Step 2

The BLoC receives the event.

The BLoC does **not** know where the data comes from.

It simply requests data from the repository.

```text
RankingsBloc
        │
        ▼
RankingsRepository
```

---

### Step 3

The repository decides where the data should come from.

It can:

- Read from local cache
- Fetch from the server
- Combine both

The BLoC is unaware of this decision.

---

### Step 4

If required, the repository asks the Remote Data Source to make an API request.

```text
Repository
      │
      ▼
Remote Data Source
      │
      ▼
Api Client (Dio)
      │
      ▼
REST API
```

The Remote Data Source is responsible only for network communication.

It should not contain business logic.

---

### Step 5

The API response is converted into models.

```text
JSON
   │
   ▼
Model
```

The Data layer is responsible for serialization and deserialization.

Presentation and Domain should never deal with raw JSON.

---

### Step 6

The repository may store the received data locally.

```text
REST API
      │
      ▼
Repository
      │
      ▼
Local Data Source
      │
      ▼
Hive
```

Caching is handled entirely by the repository.

---

### Step 7

The repository returns Domain objects back to the BLoC.

```text
Repository
      │
      ▼
Bloc
```

---

### Step 8

The BLoC emits a new state.

```text
Loading
      │
      ▼
Success
```

or

```text
Loading
      │
      ▼
Failure
```

---

### Step 9

The UI rebuilds itself according to the latest state.

The UI never knows whether the data came from:

- REST API
- Hive
- Cache
- Memory

Its only responsibility is rendering the current state.

---

# Repository Pattern

The repository acts as the single source responsible for retrieving application data.

It hides implementation details from the rest of the application.

Without a repository:

```text
Bloc
   │
   ├── Dio
   ├── Hive
   ├── Firebase
   └── SharedPreferences
```

The BLoC becomes tightly coupled to multiple data sources.

With a repository:

```text
Bloc
    │
    ▼
Repository
   ╱ ╲
  ╱   ╲
Local Remote
```

The BLoC communicates with only one component.

This makes features easier to maintain and test.

---

# Remote Data Source

The Remote Data Source is responsible only for interacting with REST APIs.

Responsibilities include:

- Sending HTTP requests
- Receiving responses
- Mapping API errors to exceptions
- Returning Models

It should not:

- Cache data
- Read Hive
- Read SharedPreferences
- Contain business rules

---

# Local Data Source

The Local Data Source is responsible only for local persistence.

Responsibilities include:

- Reading cached data
- Writing cached data
- Deleting cached data

It should not:

- Call REST APIs
- Make business decisions
- Perform UI logic

---

# Caching Strategy

The application uses local storage as a cache to improve startup time, reduce unnecessary network requests, and provide a better user experience.

The repository is solely responsible for deciding whether cached data should be used.

The Presentation layer should never know whether the returned data came from the server or from local storage.

---

## Cache Flow

```text
Repository
      │
      ▼
Is cached data available?
      │
 ┌────┴────┐
 │         │
Yes        No
 │         │
 ▼         ▼
Return    Fetch API
Cache        │
 │           ▼
 │      Save Cache
 │           ▼
 └──────────►Return Data
```

---

## Cache First

Suitable for data that changes infrequently.

Examples:

- Player Profiles
- Tournament Details
- Clubs
- App Configuration

Flow:

```text
Cache
   │
Found?
   │
Yes ─────────► Return Cached Data
   │
No
   │
▼
REST API
   │
▼
Update Cache
   │
▼
Return Data
```

---

## Network First

Suitable for data that should remain fresh.

Examples:

- Rankings
- User Profile
- Notifications

Flow:

```text
REST API
    │
Success?
    │
Yes ───────► Update Cache
    │
No
    │
▼
Return Cached Data (if available)
```

---

## No Cache

Some information should always be fetched from the server.

Examples:

- Authentication
- Payments
- Session Validation

These should never rely on cached values.

---

# Local Storage Responsibilities

The project uses different storage solutions for different purposes.

## SharedPreferences

Used only for lightweight application preferences.

Examples:

- Selected Theme
- Selected Language
- First Launch Status

---

## Hive

Used as the application's local cache.

Examples:

- Cached API Responses
- User Information
- Lists
- Frequently Used Objects

Repositories are responsible for reading and writing cached data.

No other layer should access Hive directly.

---

# Feature Development Flow

Every feature should follow the same implementation flow.

```text
User Action
      │
      ▼
Presentation
      │
      ▼
Bloc
      │
      ▼
Repository
     ╱ ╲
    ╱   ╲
Local   Remote
      │
      ▼
Repository
      │
      ▼
Bloc
      │
      ▼
Presentation
```

Following the same flow for every feature keeps the project predictable and easy to maintain.

---

# Creating a New Feature

Every new feature should follow the same folder structure.

Example:

```text
features/
└── rankings/
    ├── presentation/
    ├── domain/
    └── data/
```

---

## Presentation Layer

Responsible for:

- Screens
- Widgets
- Bloc
- Events
- States

Presentation should only display data and react to user interaction.

It should never contain:

- API Calls
- Local Storage
- Business Logic

---

## Domain Layer

Responsible for defining business rules.

Typical contents:

- Repository Contracts
- Entities
- Use Cases (if required)

Keep this layer independent from Flutter and implementation details.

---

## Data Layer

Responsible for implementation.

Typical contents:

- Models
- Repository Implementations
- Remote Data Sources
- Local Data Sources

The Data layer is the only layer allowed to communicate with external systems.

---

# Feature Development Checklist

When implementing a new feature, follow this order.

## Step 1

Create the feature folder.

```text
features/
    rankings/
```

---

## Step 2

Create the Presentation layer.

Example:

```text
presentation/

rankings_page.dart

widgets/

bloc/
```

---

## Step 3

Create the Domain layer.

Example:

```text
domain/

entities/

repositories/

usecases/
```

Create only the classes that are actually required.

Avoid unnecessary boilerplate.

---

## Step 4

Create the Data layer.

Example:

```text
data/

models/

repositories/

datasources/
```

---

## Step 5

Implement the Remote Data Source.

The Remote Data Source should only communicate with the REST API.

---

## Step 6

Implement the Local Data Source (if caching is required).

Not every feature requires local storage.

Only create a Local Data Source when the feature benefits from caching or offline access.

---

## Step 7

Implement the Repository.

The repository coordinates:

- Remote Data Source
- Local Data Source

It decides where data should come from.

---

## Step 8

Connect the Repository to the Bloc.

The Bloc should never communicate with data sources directly.

---

## Step 9

Build the UI.

The UI should only react to Bloc states.

---

# Dependency Injection

Every new dependency must be registered inside the Dependency Injection module.

Typical registrations include:

- Repository
- Remote Data Source
- Local Data Source
- Services

Never manually instantiate these classes throughout the application.

---

# Shared Code

Before creating a new class inside a feature, determine whether it belongs in `core`.

Move code to `core` only if it is reusable by multiple features.

Examples:

- Shared Widgets
- Dialogs
- Bottom Sheets
- Utilities
- Extensions
- Network Components
- Storage Components

Avoid moving code into `core` prematurely.

Code should be shared because multiple features require it, not because it might be reused in the future.

---

# Feature Isolation

Features should remain independent.

Avoid importing implementation classes from another feature.

Good example:

```text
Feature A
        │
        ▼
core/
```

Avoid:

```text
Feature A
        │
        ▼
Feature B
```

If multiple features require the same functionality, extract it into the `core` module.

---

# Architecture Goals

This architecture aims to provide:

- Consistent project structure
- Clear separation of responsibilities
- Predictable data flow
- Centralized networking
- Centralized error handling
- Reusable infrastructure
- Easier testing
- Better scalability
- Improved maintainability

Following these principles ensures every feature is implemented in a consistent way and allows the project to grow without introducing unnecessary complexity.