# Firebase Setup via CLI (Automated)

This guide uses Firebase CLI to automate project creation. Some services still need to be enabled in the console.

## Step 1: Login to Firebase

```powershell
cd backend
firebase login
```

This will open your browser for authentication. Complete the login process.

## Step 2: Run Automated Setup Script

```powershell
cd backend
.\setup-firebase.ps1
```

This script will:
- ✅ Create `momentum360-dev` project
- ✅ Create `momentum360-prod` project
- ✅ Configure project aliases (dev/prod)
- ✅ Create web apps in both projects

## Step 3: Enable Services in Console (Manual)

**You still need to enable these services in Firebase Console:**

For **each project** (`momentum360-dev` and `momentum360-prod`):

1. Go to https://console.firebase.google.com/
2. Select the project
3. Enable these services:

   **Authentication:**
   - Go to **Authentication** → **Get started**
   - Enable **Email/Password** provider
   - Enable **Google** provider
   - Click **Save**

   **Firestore Database:**
   - Go to **Firestore Database** → **Create database**
   - Start in **test mode** (we'll deploy rules)
   - Choose location (e.g., `us-central1`)
   - Click **Enable**

   **Storage:**
   - Go to **Storage** → **Get started**
   - Start in **test mode** (we'll deploy rules)
   - Use same location as Firestore
   - Click **Done**

## Step 4: Deploy Backend

After enabling services, deploy the security rules:

```powershell
cd backend
firebase use dev
firebase deploy --only firestore:rules,storage:rules,functions,hosting
```

## Step 5: Generate Flutter Firebase Config

```powershell
cd ../apps/momentum360
flutter pub global activate flutterfire_cli
flutterfire configure
```

When prompted:
- Select `momentum360-dev` as default
- Add `momentum360-prod` as additional project
- Select platforms: web, android, ios, windows

## Step 6: Test the App

```powershell
flutter run -d edge
```

The app should show Firebase initialized and Firestore reachable.

---

## Alternative: Manual Setup

If you prefer the manual approach, see `FIREBASE_SETUP.md` for step-by-step browser instructions.

