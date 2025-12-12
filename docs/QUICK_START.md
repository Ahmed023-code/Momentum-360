
# Quick Start - Firebase Login & Setup

## Step 1: Login to Firebase

Open PowerShell in the project root and run:

```powershell
cd backend
firebase login
```

This will:
1. Open your browser
2. Ask you to sign in with your Google account
3. Ask for permissions to access Firebase
4. Complete authentication

**After you complete the browser login, come back here and tell me to continue.**

## Step 2: After Login (I'll run this)

Once you're logged in, I'll run:
```powershell
.\setup-firebase.ps1
```

This will create both Firebase projects automatically.

## Step 3: Enable Services (You do this)

After projects are created, enable services in Firebase Console:
- Authentication (Email/Password + Google)
- Firestore Database
- Storage

See `docs/FIREBASE_SETUP_CLI.md` for detailed steps.

## Step 4: Deploy (I'll run this)

After services are enabled, I'll deploy everything.

---

**Run `firebase login` in your terminal now, then let me know when it's done!**

