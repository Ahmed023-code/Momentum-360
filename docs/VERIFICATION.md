# Verification Checklist

Use these commands to verify your setup after completing all phases.

## Prerequisites Check

```powershell
# Verify all tools
git --version
node --version
npm --version
flutter --version
firebase --version
java -version
```

## Flutter Setup

```powershell
cd apps/momentum360
flutter doctor
flutter pub get
flutter analyze
```

## Firebase Setup

```powershell
cd backend
firebase login
firebase projects:list
firebase use dev
firebase deploy --only firestore:rules,storage:rules
```

## Run Flutter App (Web)

```powershell
cd apps/momentum360
flutter run -d edge
# or
flutter run -d chrome
```

## Run Flutter App (Android)

```powershell
# Start an Android emulator first, then:
cd apps/momentum360
flutter run -d android
```

## Expected Results

### Flutter Doctor
- ✅ Flutter installed
- ✅ Windows Version OK
- ⚠️ Android toolchain (may need Android Studio for full setup)
- ⚠️ Chrome (Edge works as alternative)
- ✅ VS Code
- ✅ Connected devices

### Firebase
- ✅ Logged in
- ✅ Both projects visible (`momentum360-dev`, `momentum360-prod`)
- ✅ Can switch between dev/prod
- ✅ Rules deploy successfully

### App Runtime
- ✅ App launches
- ✅ Firebase initialized (green checkmark)
- ⚠️ Firestore test (will work after Firebase projects are created and configured)

## Next Steps After Firebase Projects Created

1. Run `flutterfire configure` in `apps/momentum360` to generate `firebase_options.dart`
2. Deploy backend: `cd backend && firebase use dev && firebase deploy`
3. Test app: `cd apps/momentum360 && flutter run -d edge`

