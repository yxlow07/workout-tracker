# Firebase Firestore Setup Guide

## Collections and Document Structure

### 1. **users** Collection
Store user profile information.

**Document ID:** `{uid}` (Firebase Auth UID)

**Fields:**
```
{
  "uid": "user123abc",
  "displayName": "John Doe",
  "email": "john@example.com",
  "photoUrl": "https://...",  // Optional profile picture
  "currentStreak": 0,
  "bestStreak": 0,
  "totalWorkouts": 0,
  "totalVolume": 0.0,
  "createdAt": Timestamp,
  "lastWorkoutDate": Timestamp  // Optional
}
```

---

### 2. **exercises** Collection (Global Catalog)
Pre-loaded exercise database.

**Document ID:** Auto-generated or custom IDs

**Fields:**
```
{
  "id": "bench-press",
  "name": "Bench Press",
  "muscleGroup": "chest",
  "equipment": "barbell",
  "videoUrl": "https://storage.../bench-press.mp4",
  "instructions": "Lie on bench, grip barbell, lower to chest, press up."
}
```

**Muscle Groups:**
- chest, back, shoulders, biceps, triceps, forearms
- quadriceps, hamstrings, glutes, calves
- abs, core

---

### 3. **workout_plans** Collection
User-created and system preset workout plans.

**Document ID:** Auto-generated

**Fields:**
```
{
  "id": "plan123",
  "creatorId": "system" or "user123abc",  // "system" for presets
  "name": "Push Day PPL",
  "description": "Chest, shoulders, triceps focus",
  "tags": ["strength", "ppl", "3-day"],
  "createdAt": Timestamp,
  "exercises": [
    {
      "exerciseId": "bench-press",
      "orderIndex": 0,
      "targetSets": 4,
      "targetReps": "8-10",
      "restSeconds": 120
    },
    {
      "exerciseId": "incline-dumbbell-press",
      "orderIndex": 1,
      "targetSets": 3,
      "targetReps": "10-12",
      "restSeconds": 90
    }
  ]
}
```

---

### 4. **workout_sessions** Collection (History)
Records of completed workouts.

**Document ID:** Auto-generated

**Fields:**
```
{
  "id": "session123",
  "userId": "user123abc",
  "planId": "plan123",
  "startTime": Timestamp,
  "endTime": Timestamp,
  "durationSeconds": 3600,
  "totalVolume": 12000.0,  // (weight × reps) sum
  "exercises": [
    {
      "exerciseId": "bench-press",
      "name": "Bench Press",
      "sets": [
        {
          "reps": 8,
          "weight": 185.0,
          "isCompleted": true
        },
        {
          "reps": 8,
          "weight": 185.0,
          "isCompleted": true
        }
      ]
    }
  ]
}
```

---

### 5. **leaderboards** Collection (Optional)
Aggregated leaderboards (updated by Cloud Functions).

**Document ID:** `{type}_{period}` (e.g., `weekly_volume_2025-W47`)

**Fields:**
```
{
  "type": "weekly_volume",  // or "streak", "total_workouts"
  "period": "2025-W47",
  "entries": [
    {
      "userId": "user123abc",
      "displayName": "John Doe",
      "score": 50000.0,
      "rank": 1
    }
  ]
}
```

---

## Firestore Rules (Security)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own profile
    match /users/{uid} {
      allow read, write: if request.auth.uid == uid;
    }

    // Everyone can read exercises
    match /exercises/{document=**} {
      allow read: if true;
    }

    // Users can read all plans, write only their own
    match /workout_plans/{document=**} {
      allow read: if true;
      allow write: if request.auth.uid == resource.data.creatorId;
    }

    // Users can read/write only their own sessions
    match /workout_sessions/{document=**} {
      allow read, write: if request.auth.uid == resource.data.userId;
    }

    // Everyone can read leaderboards
    match /leaderboards/{document=**} {
      allow read: if true;
    }
  }
}
```

---

## Steps to Setup in Firebase Console

1. Go to **Firebase Console** → Your Project
2. Click **Firestore Database** → Create Database
3. Select **Start in Production Mode**
4. Choose a region (e.g., `us-central1`)
5. Click **Create**
6. Go to **Rules** tab and paste the security rules above
7. Create the collections manually or they'll auto-create when you add documents

---

## Seed Data (Sample Exercises)

Use the **Firebase Console** to manually add these exercises to the `exercises` collection:

```
1. Bench Press
   - muscleGroup: chest
   - equipment: barbell
   
2. Incline Dumbbell Press
   - muscleGroup: chest
   - equipment: dumbbell
   
3. Barbell Rows
   - muscleGroup: back
   - equipment: barbell
   
4. Deadlifts
   - muscleGroup: back
   - equipment: barbell
   
... (add more as needed)
```

Or use a **Cloud Function** to bulk import exercises on app startup.

---

## Testing with Emulator

To test locally without using production Firebase:

```bash
firebase emulators:start
```

Then in your app, point to the emulator (in `main.dart` during development).
