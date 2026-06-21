# Notes Manager App

A robust, clean-architecture Notes Management application built with Flutter 3.x and Firebase. 

## 🚀 Features

### Authentication
* **Signup & Login:** Secure authentication using Firebase Auth.
* **Smart Display Names:** Fallback handling to extract user names from emails.
* **Validation:** Strict form validation (required fields, valid email format, 6+ character passwords, matching confirmation).
* **Logout:** Safe sign-out routing.

### Notes Management
* **Personalized Dashboard:** A welcoming dashboard displaying the user's name and total notes count.
* **CRUD Operations:** Create, Read, Edit, and Delete notes.
* **Real-time Sync:** Uses Riverpod Streams to instantly sync data with Cloud Firestore.
* **Security:** Users can only view, edit, and delete their own notes.

### UI / UX
* **Responsive Design:** Adapts smoothly to different screen sizes.
* **Premium Theme:** Beautifully designed Light and Dark modes with custom typography (Outfit font), subtle shadows, and crisp contrast.
* **State Management:** Powered by Riverpod (v3).

---

## 🛠 Tech Stack

* **Framework:** Flutter 3.x
* **Language:** Dart (Null Safety enabled)
* **Backend:** Firebase (Authentication & Cloud Firestore)
* **State Management:** flutter_riverpod
* **Architecture:** Clean Architecture (Domain, Data, Presentation layers)

---

## 🔥 Firebase Configuration Instructions

To run this project locally, you must connect it to your own Firebase project.

### 1. Create a Firebase Project
1. Go to the [Firebase Console](https://console.firebase.google.com/).
2. Click **Add Project** and follow the setup wizard.
3. Once created, go to **Build > Authentication** and enable the **Email/Password** sign-in method.
4. Go to **Build > Firestore Database** and click **Create database**. Start in **Test Mode** (or configure secure rules).

### 2. Firestore Security Rules (Recommended)
If moving out of test mode, use these rules to ensure users can only access their own notes:
```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /notes/{noteId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null;
    }
  }
}
```

### 3. Connect the App (FlutterFire CLI)
The easiest way to configure Firebase is using the FlutterFire CLI.
1. Install the Firebase CLI and login: `firebase login`
2. Install the FlutterFire CLI: `dart pub global activate flutterfire_cli`
3. Run the configuration command at the root of the project:
   ```bash
   flutterfire configure
   ```
4. Select the Firebase project you just created, and choose the platforms (Android/iOS/Web) you want to support.
5. This will automatically generate the `lib/firebase_options.dart` file and update your `android/app/build.gradle` and `google-services.json` files.

---

## 📦 Building the APK

To generate a release APK for Android devices:

```bash
flutter build apk --release
```
The generated APK will be located at:
`build/app/outputs/flutter-apk/app-release.apk`
