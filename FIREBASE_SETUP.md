# Firebase Setup Instructions

This project uses Firebase for authentication and Firestore database. Follow these steps to configure Firebase for your own instance:

## Prerequisites

- Flutter SDK installed
- Firebase account created at [firebase.google.com](https://firebase.google.com)
- Firebase CLI installed (`npm install -g firebase-tools`)
- FlutterFire CLI installed (`dart pub global activate flutterfire_cli`)

## Setup Steps

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" and follow the setup wizard
3. Enable Google Analytics (optional)

### 2. Configure Firebase for Flutter

Run the FlutterFire configuration command in your project directory:

```bash
flutterfire configure
```

This will:
- Create `firebase_options.dart` with your Firebase configuration
- Set up Firebase for all platforms (Android, iOS, Web, etc.)
- Generate platform-specific configuration files

### 3. Download Configuration Files

#### For Android:
1. In Firebase Console, go to Project Settings
2. Add an Android app
3. Download `google-services.json`
4. Place it in `android/app/google-services.json`

#### For iOS:
1. In Firebase Console, add an iOS app
2. Download `GoogleService-Info.plist`
3. Place it in `ios/Runner/GoogleService-Info.plist`

### 4. Enable Firebase Services

In the Firebase Console, enable:

1. **Authentication**
   - Go to Authentication → Sign-in method
   - Enable Email/Password authentication

2. **Cloud Firestore**
   - Go to Firestore Database
   - Create database (start in test mode for development)
   - Set up security rules as needed

### 5. Security Rules (Important!)

Update your Firestore security rules in the Firebase Console:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Customize these rules based on your needs
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 6. Verify Setup

Run the app to verify Firebase is configured correctly:

```bash
flutter run
```

## Troubleshooting

- If you get build errors, run `flutter clean` and `flutter pub get`
- Ensure all configuration files are in the correct locations
- Check that the package name in `google-services.json` matches your app's package name
- Verify Firebase services are enabled in the Firebase Console

## Additional Resources

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [Firebase CLI Reference](https://firebase.google.com/docs/cli)
