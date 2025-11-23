# Firestore Security Rules

The `permission-denied` error indicates that your Firestore security rules are blocking the application from writing data. You need to update these rules in the Firebase Console.

## How to Update Rules

1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Select your project.
3.  Navigate to **Firestore Database** > **Rules**.
4.  Replace the existing rules with the following configuration:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // helper function to check if user is signed in
    function isSignedIn() {
      return request.auth != null;
    }
    
    // helper function to check if user is owner of the data
    function isOwner(userId) {
      return request.auth.uid == userId;
    }

    // Users collection
    match /users/{userId} {
      allow read, write: if isSignedIn() && isOwner(userId);
    }

    // Workout Plans collection
    match /workout_plans/{planId} {
      // Allow reading if the user is the creator
      allow read: if isSignedIn() && (resource.data.creatorId == request.auth.uid);
      
      // Allow creating if the user sets themselves as creator
      allow create: if isSignedIn() && request.resource.data.creatorId == request.auth.uid;
      
      // Allow updating/deleting if the user is the creator
      allow update, delete: if isSignedIn() && resource.data.creatorId == request.auth.uid;
    }

    // Exercises collection (Read-only for users, assuming system defined)
    match /exercises/{exerciseId} {
      allow read: if isSignedIn();
      allow write: if false; // Only allow admin writes (via Console)
    }
  }
}
```

5.  Click **Publish**.

## Explanation

*   **Users**: Users can only read and write their own profile data.
*   **Workout Plans**: Users can create plans where they are the `creatorId`. They can only read, update, or delete plans they created.
*   **Exercises**: Authenticated users can read exercises, but cannot modify them (preventing accidental deletion of system data).
