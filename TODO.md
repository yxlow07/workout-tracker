# Workout Tracker App - Implementation Checklist

> **Strict Rule:** All files must be **<300 lines**. Refactor immediately if this limit is approached.
> **Strict Rule:** Always read the entire file to ensure clarity.
> **Strict Rule:** Always use `package:workout_tracker/` to link files instead of using `../../` etc.
> **Strict Rule:** Throughout the project, if there's any exceptions print it out to the debug console too

## Phase 1: Project Setup & Core Infrastructure
- [ ] **Dependencies & Structure**
    - [ ] Create folder structure (`core`, `features`, `auth`, `workout`, etc.).
    - [ ] Add `flutter_bloc`, `equatable`, `go_router`, `firebase_core`.
    - [ ] Add `freezed`, `json_serializable`, `build_runner` (dev deps).
    - [ ] **Test:** Run `flutter pub get` and ensure no version conflicts.
- [ ] **Firebase Setup**
    - [ ] Run `flutterfire configure` (Project already exists).
    - [ ] Verify `firebase_options.dart` is generated.
    - [ ] **Test:** Initialize FirebaseApp in `main.dart` and run app to verify connection.
- [ ] **Core Module**
    - [ ] Implement `AppTheme` (Light/Dark modes).
    - [ ] Create `Router` configuration (`go_router`).
    - [ ] **Test:** Verify theme switching and basic navigation shell.

## Phase 2: Authentication & User Profile
- [ ] **Domain Layer**
    - [ ] Define `User` entity.
    - [ ] Define `IAuthRepository`.
    - [ ] Create `Login`, `Logout`, `CheckAuthStatus` use cases.
    - [ ] **Test:** Unit test Use Cases with mocked Repository.
- [ ] **Data Layer**
    - [ ] Implement `FirebaseAuthRepository`.
    - [ ] Create `UserModel` (DTO).
    - [ ] **Test:** Integration test `FirebaseAuthRepository` with Firebase Emulator (if available) or real dev project.
- [ ] **Presentation**
    - [ ] Create `AuthBloc` (Events: `LoginRequested`, `LogoutRequested`).
    - [ ] Create `LoginScreen` & `RegisterScreen`.
    - [ ] Build `ProfileScreen`.
    - [ ] **Test:** Widget test `LoginScreen` (verify inputs/buttons).
    - [ ] **Test:** Bloc test `AuthBloc` (verify state transitions).

## Phase 3: Workout Plans (CRUD)
- [ ] **Domain Layer**
    - [ ] Define `WorkoutPlan` and `Exercise` entities.
    - [ ] Define `IWorkoutRepository`.
    - [ ] **Test:** Unit test Use Cases (GetPlans, CreatePlan).
- [ ] **Data Layer**
    - [ ] Implement `FirestoreWorkoutRepository`.
    - [ ] Create `WorkoutPlanModel` & `ExerciseModel`.
    - [ ] Seed Firestore with "System Presets".
    - [ ] **Test:** Verify CRUD operations on Firestore.
- [ ] **Presentation**
    - [ ] Create `WorkoutBloc` (Events: `LoadPlans`, `CreatePlan`).
    - [ ] Create `PlanListScreen` (Tabs: My Plans / Presets).
    - [ ] Create `PlanDetailScreen`.
    - [ ] Create `CreatePlanScreen`.
    - [ ] **Test:** Bloc test `WorkoutBloc`.
    - [ ] **Test:** Widget test `PlanListScreen` rendering.

## Phase 4: Active Session & Tracking
- [ ] **Domain Layer**
    - [ ] Define `WorkoutSession` entity.
    - [ ] Create `SessionManager` logic (timer, set tracking).
    - [ ] **Test:** Unit test `SessionManager` logic (timer ticks, set completion).
- [ ] **Data Layer**
    - [ ] Implement `SessionRepository` (Save to Firestore).
    - [ ] Implement Local Caching (Hive).
    - [ ] **Test:** Verify offline caching and sync logic.
- [ ] **Presentation**
    - [ ] Create `SessionBloc` (Events: `StartSession`, `LogSet`, `PauseTimer`).
    - [ ] Create `ActiveSessionScreen`.
    - [ ] Implement `ExerciseCard` with Set/Rep inputs.
    - [ ] Add "Rest Timer" overlay.
    - [ ] **Test:** Bloc test `SessionBloc` (complex state flow).
    - [ ] **Test:** Widget test `ActiveSessionScreen` interactions.

## Phase 5: Media & Integrations
- [ ] **Video Player**
    - [ ] Create `ExerciseVideoPlayer` widget.
    - [ ] Integrate `chewie` for playback controls.
    - [ ] **Test:** Verify video loads and plays (manual test).
- [ ] **Music Integration**
    - [ ] Implement `MusicService`.
    - [ ] Add logic to launch music app intent on `SessionStart`.
    - [ ] **Test:** Verify external app launch (manual test).

## Phase 6: Social & Gamification
- [ ] **Backend (Cloud Functions)**
    - [ ] Write `onWorkoutComplete` trigger.
    - [ ] Implement Streak calculation logic.
    - [ ] **Test:** Deploy functions and verify trigger execution via logs.
- [ ] **Presentation**
    - [ ] Create `SocialBloc` (Events: `LoadLeaderboard`).
    - [ ] Create `LeaderboardScreen`.
    - [ ] **Test:** Bloc test `SocialBloc`.

## Phase 7: Polish & Release
- [ ] **Testing**
    - [ ] Run full Integration Test suite (`integration_test` package).
    - [ ] Verify accessibility (screen reader labels).
- [ ] **Optimization**
    - [ ] Check for memory leaks (dispose video players).
    - [ ] Optimize Firestore reads (indexes).
- [ ] **Deployment**
    - [ ] Build app bundle / IPA.
    - [ ] Release to internal test track.
