# Create Firebase Projects in Console

Since the projects don't exist yet, let's create them directly in the Firebase Console.

## Step 1: Create momentum360-dev

1. Go to https://console.firebase.google.com/
2. Click **"Add project"** or **"Create a project"**
3. **Project name**: `momentum360-dev`
4. Click **Continue**
5. **Google Analytics**: Choose whether to enable (optional)
6. Click **Create project**
7. Wait for project creation (takes ~30 seconds)
8. Click **Continue**

## Step 2: Enable Services for momentum360-dev

**In the momentum360-dev project:**

### Authentication
1. Click **Authentication** in left menu
2. Click **Get started**
3. Click **Email/Password** → Toggle **Enable** → Click **Save**
4. Click **Google** → Toggle **Enable** → Click **Save**

### Firestore Database
1. Click **Firestore Database** in left menu
2. Click **Create database**
3. Select **Start in test mode** (we'll deploy rules)
4. Choose location: `us-central1` (or closest to you)
5. Click **Enable**

### Storage
1. Click **Storage** in left menu
2. Click **Get started**
3. Select **Start in test mode** (we'll deploy rules)
4. Use same location as Firestore
5. Click **Done**

### Register Web App
1. Click **Project Settings** (gear icon) → **General** tab
2. Scroll to **Your apps** section
3. Click **Web** icon (`</>`)
4. App nickname: `momentum360-web`
5. **Do NOT** check "Also set up Firebase Hosting"
6. Click **Register app**
7. **Copy the firebaseConfig object** (you'll need this later)

## Step 3: Create momentum360-prod

1. Go back to Firebase Console home
2. Click **"Add project"** again
3. **Project name**: `momentum360-prod`
4. Follow same steps as Step 1-2 above
5. Enable same services (Auth, Firestore, Storage)
6. Register web app

## Step 4: After Both Projects Created

Come back and tell me "projects created" and I'll:
- Configure the project aliases
- Deploy security rules
- Generate Flutter config

---

**Start with Step 1 now - create momentum360-dev first!**

