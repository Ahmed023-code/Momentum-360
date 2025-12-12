# Next Steps - Momentum 360 Setup

## 🎯 Current Status

✅ All code is set up and ready  
✅ Git repository initialized  
✅ Flutter app scaffold created  
✅ Firebase backend structure ready  
✅ GitHub Actions configured  

## 📋 Action Required: Create Firebase Projects

**This is the only manual step you need to do in the browser.**

### Quick Summary

1. Create `momentum360-dev` project in Firebase Console
2. Create `momentum360-prod` project in Firebase Console
3. Enable Auth, Firestore, and Storage for both projects
4. Register web apps in both projects

**Detailed instructions:** See `docs/FIREBASE_SETUP.md`

**Time required:** ~10-15 minutes

---

## 🚀 After Firebase Projects Are Created

Once you've created both Firebase projects, tell me and I'll run these commands for you:

### Step 1: Firebase CLI Setup
```powershell
cd backend
firebase login
firebase use --add  # Select momentum360-dev, alias as "dev"
firebase use --add  # Select momentum360-prod, alias as "prod"
firebase use dev
```

### Step 2: Deploy Backend
```powershell
firebase deploy --only firestore:rules,storage:rules,functions,hosting
```

### Step 3: Generate Flutter Firebase Config
```powershell
cd ../apps/momentum360
flutter pub global activate flutterfire_cli
flutterfire configure
# Select: momentum360-dev for default, then add momentum360-prod
```

### Step 4: Test the App
```powershell
flutter run -d edge
```

---

## 📦 Optional: GitHub Repository

If you want to push to GitHub:

1. Create a new repository on GitHub (don't initialize with README)
2. Run:
   ```powershell
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   git push -u origin dev
   git push -u origin main
   ```

---

## ✅ Verification

After completing Firebase setup, verify everything works:

```powershell
# Check Firebase projects
cd backend
firebase projects:list
firebase use dev
firebase deploy --only firestore:rules

# Test Flutter app
cd ../apps/momentum360
flutter run -d edge
```

The app should show:
- ✅ Firebase Initialized (green checkmark)
- ✅ Firestore Reachable (green checkmark after config)

---

## 🎉 You're Ready When...

- [ ] Both Firebase projects created (`momentum360-dev`, `momentum360-prod`)
- [ ] Auth, Firestore, Storage enabled in both projects
- [ ] Web apps registered in both projects
- [ ] Firebase CLI logged in and projects linked
- [ ] Backend deployed (rules, functions, hosting)
- [ ] Flutter Firebase config generated
- [ ] App runs and shows Firebase status

**Once you complete the Firebase Console steps, let me know and I'll handle the rest!**

