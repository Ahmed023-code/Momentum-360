# Momentum 360

Trainer app remake with Flutter and Firebase.

## Tech Stack

- **Frontend**: Flutter (Web, Android, iOS, Windows)
- **Backend**: Firebase (Auth, Firestore, Storage, Functions, Hosting)
- **State Management**: Riverpod
- **Routing**: GoRouter
- **Offline-first**: Cloud Firestore with offline persistence

## Firebase Projects

- **Dev**: `momentum360-dev`
- **Prod**: `momentum360-prod`

## Local Development

### Prerequisites

- Flutter SDK (3.24.5+)
- Node.js (v24+)
- Firebase CLI
- Java JDK (for Android development)
- Xcode (for iOS development - macOS only)
- Visual Studio with C++ workload (for Windows desktop development)

### Setup

1. **Clone and install dependencies:**
   ```powershell
   git clone https://github.com/Ahmed023-code/Momentum-360.git
   cd Momentum-360
   cd apps/momentum360
   flutter pub get
   ```

2. **Run Flutter app:**
   ```powershell
   # Web (Edge/Chrome)
   flutter run -d edge
   
   # Android (requires emulator or device)
   flutter run -d android
   
   # iOS (requires macOS + Xcode, and iOS Simulator or device)
   flutter run -d ios
   
   # Windows (requires Visual Studio with C++ workload)
   flutter run -d windows
   ```

3. **Firebase setup:**
   ```powershell
   cd backend
   firebase use dev  # or 'prod'
   firebase emulators:start  # for local testing
   ```

## Deployment

### Deploy to Dev

```powershell
cd backend
firebase use dev
firebase deploy
```

### Deploy to Prod

```powershell
cd backend
firebase use prod
firebase deploy
```

## Project Structure

```
/
├── apps/
│   └── momentum360/     # Flutter app
├── backend/              # Firebase config (Firestore, Functions, Hosting)
└── docs/                 # Documentation
```

## Development Workflow

1. Work on `dev` branch
2. Create feature branches from `dev`
3. Merge to `main` for production releases
4. Firebase projects: use `dev` for testing, `prod` for releases

