# Workout Tracker App - Architecture Plan

## 1. App Overview & Goals
**Goal:** Build a scalable, production-ready workout tracker in Flutter using Clean Architecture. The app will help users manage workouts, track progress, and stay motivated through gamification (streaks/leaderboards).

**Core Principles:**
- **Clean Architecture:** Strict separation of concerns (Domain -> Data -> Presentation).
- **Modularity:** Feature-based organization. **Strict Rule:** All files must be **<300 lines**. Large widgets/classes must be broken down.
- **Scalability:** Firebase backend for real-time data, media hosting, and serverless logic.
- **UX First:** Smooth animations, intuitive tracking, and media integration.

---

## 2. Architecture: Flutter Clean Architecture
We will use a standard 3-layer Clean Architecture, enforced via folder structure and dependency injection.

### **Layers**
1.  **Domain Layer (Inner Circle)**
    *   *Pure Dart code. No Flutter dependencies (mostly).*
    *   **Entities:** Core business objects (e.g., `Workout`, `Exercise`, `User`).
    *   **Repositories (Interfaces):** Abstract definitions of data operations (e.g., `IWorkoutRepository`).
    *   **Use Cases:** Specific business logic encapsulating single actions (e.g., `StartWorkout`, `LogSet`, `CalculateStreak`).

2.  **Data Layer (Middle Circle)**
    *   *Implementation of Domain interfaces.*
    *   **Data Sources:**
        *   *Remote:* Firebase Firestore, Storage, Cloud Functions.
        *   *Local:* Hive or Isar for offline caching.
    *   **Models:** Data Transfer Objects (DTOs) that extend Entities, handling JSON/Firestore serialization (`fromJson`, `toJson`).
    *   **Repositories (Implementation):** Concrete classes implementing Domain repositories, coordinating between Remote and Local data sources.

3.  **Presentation Layer (Outer Circle)**
    *   *UI and State Management.*
    *   **State Management:** **Bloc / Cubit** (flutter_bloc).
        *   Use `Cubit` for simple states (e.g., Toggle Theme).
        *   Use `Bloc` for complex event-driven logic (e.g., Workout Session, Auth).
    *   **Widgets:** Reusable UI components.
    *   **Pages/Screens:** Composition of widgets.

---

## 3. Folder Structure
The project will be organized by **features** first, then layers, to ensure modularity and keep file sizes down.

```text
lib/
├── core/                       # Shared kernel
│   ├── constants/              # App-wide constants (colors, strings, firebase paths)
│   ├── error/                  # Failure classes, exceptions
│   ├── theme/                  # Theme data (light/dark)
│   ├── utils/                  # Date formatters, validators
│   ├── widgets/                # Generic reusable widgets (buttons, inputs)
│   └── services/               # Third-party wrappers (AudioService, AnalyticsService)
├── features/
│   ├── auth/                   # Authentication Feature
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── bloc/           # AuthBloc
│   │       ├── pages/
│   │       └── widgets/
│   ├── workout/                # Core Workout Management (Plans, Exercises)
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── bloc/           # WorkoutBloc
│   │       ├── pages/
│   │       └── widgets/
│   ├── session/                # Active Workout Session (Tracking, Timer)
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── bloc/           # SessionBloc
│   │       ├── pages/
│   │       └── widgets/
│   ├── social/                 # Leaderboards, Streaks, Profile
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       ├── bloc/           # SocialBloc
│   │       ├── pages/
│   │       └── widgets/
│   └── media/                  # Video Player, Music Integration
│       ├── data/
│       ├── domain/
│       └── presentation/
│           ├── bloc/           # MediaBloc
│           ├── pages/
│           └── widgets/
├── main.dart
└── router.dart                 # GoRouter configuration
```

---

## 4. Data Models (Firestore Schema)

### **Collections**

#### `users`
*   `uid` (string)
*   `displayName` (string)
*   `email` (string)
*   `photoUrl` (string)
*   `currentStreak` (int)
*   `bestStreak` (int)
*   `totalWorkouts` (int)
*   `totalVolume` (double)
*   `createdAt` (timestamp)
*   `lastWorkoutDate` (timestamp)

#### `workout_plans` (Global & User-specific)
*   `id` (string)
*   `creatorId` (string) - 'system' for presets, 'uid' for custom.
*   `name` (string) - e.g., "Push Day", "Leg Blaster".
*   `description` (string)
*   `tags` (array) - ["strength", "hypertrophy", "ppl"]
*   `exercises` (sub-collection or array of objects)
    *   `exerciseId` (string)
    *   `orderIndex` (int)
    *   `targetSets` (int)
    *   `targetReps` (string/range) - "8-12"
    *   `restSeconds` (int)

#### `exercises` (Global Catalog)
*   `id` (string)
*   `name` (string)
*   `muscleGroup` (string)
*   `equipment` (string)
*   `videoUrl` (string) - Firebase Storage URL.
*   `instructions` (string)

#### `workout_sessions` (History)
*   `id` (string)
*   `userId` (string)
*   `planId` (string)
*   `startTime` (timestamp)
*   `endTime` (timestamp)
*   `durationSeconds` (int)
*   `exercises` (array)
    *   `exerciseId` (string)
    *   `sets` (array)
        *   `reps` (int)
        *   `weight` (double)
        *   `isCompleted` (bool)

#### `leaderboards` (Aggregated via Cloud Functions)
*   `type` (string) - "weekly_volume", "streak"
*   `period` (string) - "2023-W45"
*   `entries` (sub-collection)
    *   `userId` (string)
    *   `score` (double)
    *   `rank` (int)

---

## 5. State Management & Navigation

### **State Management: Flutter Bloc**
*   **Pattern:** BLoC (Business Logic Component).
*   **Events:** Define explicit user actions (e.g., `LoginButtonPressed`, `SetCompleted`).
*   **States:** Define UI states (e.g., `AuthLoading`, `AuthAuthenticated`, `SessionInProgress`).
*   **Dependency Injection:** `get_it` + `injectable` (optional) or `RepositoryProvider` from `flutter_bloc`.

### **Navigation: GoRouter**
*   **Routes:**
    *   `/splash`
    *   `/login`
    *   `/home` (Bottom Nav Shell)
        *   `/dashboard`
        *   `/plans` -> `/plans/create` | `/plans/:id`
        *   `/social` (Leaderboards)
        *   `/profile`
    *   `/session/:planId` (Full screen, active workout)

---

## 6. Feature Implementation Details

### **1. Workout Plans & Exercises**
*   **Logic:** Users can clone system plans or create from scratch.
*   **UI:** Reorderable list for exercises. Filterable exercise picker.

### **2. Set Tracking (Active Session)**
*   **Logic:**
    *   `SessionBloc` handles timer, current exercise index, and set logging.
    *   **Auto-advance:** Configurable boolean `autoAdvanceOnSetComplete`.
*   **UI:** Large input fields for Reps/Weight. "Finish Set" button. Rest timer overlay.

### **3. Embedded Videos**
*   **Tech:** `video_player` + `chewie` for controls.
*   **Optimization:** Cache videos using `flutter_cache_manager` to save bandwidth.
*   **UX:** Auto-play muted on exercise detail; tap to expand.

### **4. Music Integration**
*   **Tech:** `audio_service` for background audio control.
*   **Integration:**
    *   **Direct:** Use platform channels to send "Play" intent to Spotify/Apple Music (limited control).
    *   **Fallback:** In-app player if user has local files (optional, but stick to external control for simplicity).
*   **Automation:** Trigger "Play Playlist" intent when `StartWorkout` use case is executed.

### **5. Streaks & Leaderboards**
*   **Cloud Functions:**
    *   `onWorkoutComplete`: Trigger function to update `users/{uid}.currentStreak` and `leaderboards`.
    *   **Logic:** Check `lastWorkoutDate`. If yesterday, `streak++`. If today, ignore. Else `streak = 1`.
*   **UI:** Gold/Silver/Bronze badges. Friend list filter.

### **6. Offline Caching**
*   **Tech:** `hive` or `shared_preferences` for simple settings. `firestore_cache` package or custom repository logic to read from local DB if offline.
*   **Sync:** Queue completed sessions locally; upload when online.

---

## 7. Tech Stack & Packages

| Feature | Package | Justification |
| :--- | :--- | :--- |
| **Core** | `flutter`, `dart` | |
| **State** | `flutter_bloc`, `equatable` | Robust, event-driven state management. |
| **Nav** | `go_router` | Deep linking, declarative routing. |
| **Data** | `cloud_firestore`, `firebase_auth` | Backend as a Service. |
| **Local DB** | `hive_flutter` | Fast key-value storage for offline cache. |
| **Video** | `video_player`, `chewie` | Standard video playback. |
| **Music** | `url_launcher` (intents), `audio_session` | Control external apps. |
| **Utils** | `uuid`, `intl`, `equatable` | Helpers. |
| **UI** | `google_fonts`, `flutter_animate` | Aesthetics. |

---

## 8. Scalability & Security
*   **Security Rules:**
    *   `users`: Read public profile; Write own only.
    *   `workout_plans`: Read all; Write own only.
    *   `sessions`: Read/Write own only.
*   **Indexes:** Composite indexes for Leaderboard queries (e.g., `orderBy('score', desc)`).
*   **Functions:** Offload heavy aggregation logic to Node.js Cloud Functions to keep client light.
