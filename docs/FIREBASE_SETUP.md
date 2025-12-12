# Firebase Project Setup Guide

## Required Browser Steps

You need to create two Firebase projects in the Firebase Console. Follow these steps:

### Step 1: Create Dev Project (`momentum360-dev`)

1. Go to https://console.firebase.google.com/
2. Click **"Add project"** or **"Create a project"**
3. Project name: `momentum360-dev`
4. Click **Continue**
5. **Disable** Google Analytics (or enable if you want it)
6. Click **Create project**
7. Wait for project creation to complete
8. Click **Continue**

### Step 2: Enable Services for Dev Project

In the `momentum360-dev` project:

1. **Authentication:**
   - Go to **Authentication** → **Get started**
   - Enable **Email/Password** provider
   - Enable **Google** provider (configure OAuth consent screen if needed)
   - Click **Save**

2. **Firestore Database:**
   - Go to **Firestore Database** → **Create database**
   - Start in **test mode** (we'll deploy rules later)
   - Choose a location (e.g., `us-central1`)
   - Click **Enable**

3. **Storage:**
   - Go to **Storage** → **Get started**
   - Start in **test mode** (we'll deploy rules later)
   - Use the same location as Firestore
   - Click **Done**

### Step 3: Create Prod Project (`momentum360-prod`)

Repeat Steps 1-2 for `momentum360-prod`:
- Project name: `momentum360-prod`
- Enable the same services (Auth, Firestore, Storage)

### Step 4: Get Web App Configuration

For **each project** (`momentum360-dev` and `momentum360-prod`):

1. Go to **Project Settings** (gear icon) → **General**
2. Scroll to **Your apps** section
3. Click **Web** icon (`</>`) to add a web app
4. App nickname: `momentum360-web` (or any name)
5. **Do NOT** check "Also set up Firebase Hosting"
6. Click **Register app**
7. Copy the `firebaseConfig` object (you'll need this for FlutterFire CLI)

### Step 5: After Projects Are Created

Once both projects are created and services enabled, return here and we'll:
1. Configure Firebase CLI to use both projects
2. Deploy security rules and functions
3. Generate Flutter Firebase configuration files

## Next Steps

After completing the above steps, run:

```powershell
cd backend
firebase login
firebase use --add  # Select momentum360-dev, alias as "dev"
firebase use --add  # Select momentum360-prod, alias as "prod"
firebase use dev    # Switch to dev
```

Then we'll deploy the initial backend configuration.

