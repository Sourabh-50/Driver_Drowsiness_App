# DrowsyGuard - Setup & Deployment Guide

## Prerequisites

- **Flutter SDK** 3.16+ ([Install Flutter](https://docs.flutter.dev/get-started/install))
- **Dart SDK** 3.0+
- **Node.js** 18+ (for Firebase Functions)
- **Firebase CLI** (`npm install -g firebase-tools`)
- **Android Studio** or **VS Code** with Flutter extensions

---

## Project Structure

```
drowsiness_detection/
├── apps/
│   ├── driver_app/         # Flutter mobile app
│   └── admin_dashboard/    # Flutter web dashboard
├── packages/
│   ├── shared_models/      # Shared data models
│   ├── device_protocol/    # BLE communication
│   ├── auth_service/       # Authentication
│   └── sync_engine/        # Offline sync
├── backend/
│   ├── functions/          # Cloud Functions
│   └── firestore.rules     # Security rules
└── docs/
    └── api_contracts.md    # API documentation
```

---

## Quick Start

### 1. Clone & Install Dependencies

```bash
cd drowsiness_detection

# Install shared packages first
cd packages/shared_models && flutter pub get && cd ../..
cd packages/device_protocol && flutter pub get && cd ../..

# Install app dependencies
cd apps/driver_app && flutter pub get && cd ../..
cd apps/admin_dashboard && flutter pub get && cd ../..
```

### 2. Generate Code (Freezed/JSON)

```bash
# In driver_app
cd apps/driver_app
dart run build_runner build --delete-conflicting-outputs
```

### 3. Firebase Setup

```bash
# Login to Firebase
firebase login

# Initialize Firebase in project root
firebase init

# Select:
# - Firestore
# - Functions
# - Hosting (for web dashboard)

# Deploy security rules
firebase deploy --only firestore:rules
```

### 4. Run Mobile App

```bash
cd apps/driver_app
flutter run
```

### 5. Run Web Dashboard

```bash
cd apps/admin_dashboard
flutter run -d chrome
```

---

## Firebase Configuration

### Android (`apps/driver_app/android/app/`)

1. Download `google-services.json` from Firebase Console
2. Place in `android/app/google-services.json`

### iOS (`apps/driver_app/ios/`)

1. Download `GoogleService-Info.plist` from Firebase Console
2. Place in `ios/Runner/GoogleService-Info.plist`

### Web (`apps/admin_dashboard/web/`)

Add Firebase config to `index.html`:
```html
<script src="https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js"></script>
<script>
  const firebaseConfig = {
    // Your config here
  };
  firebase.initializeApp(firebaseConfig);
</script>
```

---

## Environment Variables

Create `.env` file in each app:
```
FIREBASE_PROJECT_ID=your-project-id
ENVIRONMENT=development
```

---

## Testing

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test/
```

### Firebase Emulator
```bash
firebase emulators:start
```

---

## Building for Production

### Android APK
```bash
cd apps/driver_app
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### Web Dashboard
```bash
cd apps/admin_dashboard
flutter build web --release
firebase deploy --only hosting
```

---

## Hardware Integration Notes

### BLE Service UUID
```
0000FFF0-0000-1000-8000-00805F9B34FB
```

### Required Android Permissions
Already configured in `AndroidManifest.xml`:
- `BLUETOOTH`
- `BLUETOOTH_ADMIN`
- `BLUETOOTH_SCAN`
- `BLUETOOTH_CONNECT`
- `ACCESS_FINE_LOCATION`
- `FOREGROUND_SERVICE`

### iOS Info.plist Keys
- `NSBluetoothAlwaysUsageDescription`
- `NSBluetoothPeripheralUsageDescription`
- `UIBackgroundModes: bluetooth-central`

---

## Troubleshooting

### BLE Connection Issues
1. Ensure Bluetooth is enabled
2. Check location permissions (required for BLE on Android)
3. Verify device is in pairing mode

### Firebase Issues
1. Verify `google-services.json` is in correct location
2. Check Firebase project settings match app ID
3. Ensure SHA-1 fingerprint is registered

### Build Errors
```bash
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

---

## Support

For issues, contact: support@drowsyguard.com
