# Firebase Project Setup Script
# This script automates Firebase project creation via CLI

Write-Host "=== Firebase Project Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if logged in
Write-Host "Checking Firebase authentication..." -ForegroundColor Yellow
$loggedIn = firebase projects:list 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "Please log in to Firebase first:" -ForegroundColor Red
    Write-Host "  firebase login" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "After logging in, run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Firebase CLI authenticated" -ForegroundColor Green
Write-Host ""

# Create dev project
Write-Host "Creating momentum360-dev project..." -ForegroundColor Yellow
firebase projects:create momentum360-dev --display-name "Momentum 360 Dev"
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ momentum360-dev created" -ForegroundColor Green
} else {
    Write-Host "⚠ momentum360-dev may already exist or creation failed" -ForegroundColor Yellow
}
Write-Host ""

# Create prod project
Write-Host "Creating momentum360-prod project..." -ForegroundColor Yellow
firebase projects:create momentum360-prod --display-name "Momentum 360 Prod"
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ momentum360-prod created" -ForegroundColor Green
} else {
    Write-Host "⚠ momentum360-prod may already exist or creation failed" -ForegroundColor Yellow
}
Write-Host ""

# Configure project aliases
Write-Host "Configuring project aliases..." -ForegroundColor Yellow
firebase use --add momentum360-dev dev 2>&1 | Out-Null
firebase use --add momentum360-prod prod 2>&1 | Out-Null
Write-Host "✓ Project aliases configured" -ForegroundColor Green
Write-Host ""

# Create web apps
Write-Host "Creating web apps..." -ForegroundColor Yellow
firebase use dev
firebase apps:create web "momentum360-web" --project momentum360-dev 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Web app created for dev" -ForegroundColor Green
} else {
    Write-Host "⚠ Web app may already exist for dev" -ForegroundColor Yellow
}

firebase use prod
firebase apps:create web "momentum360-web" --project momentum360-prod 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Web app created for prod" -ForegroundColor Green
} else {
    Write-Host "⚠ Web app may already exist for prod" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "=== Manual Steps Required ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "The following services need to be enabled in Firebase Console:" -ForegroundColor Yellow
Write-Host "  1. Authentication (Email/Password + Google)" -ForegroundColor White
Write-Host "  2. Firestore Database" -ForegroundColor White
Write-Host "  3. Storage" -ForegroundColor White
Write-Host ""
Write-Host "For each project (momentum360-dev and momentum360-prod):" -ForegroundColor Yellow
Write-Host "  - Go to: https://console.firebase.google.com/" -ForegroundColor White
Write-Host "  - Select the project" -ForegroundColor White
Write-Host "  - Enable the services listed above" -ForegroundColor White
Write-Host ""
Write-Host "After enabling services, run:" -ForegroundColor Cyan
Write-Host "  firebase use dev" -ForegroundColor White
Write-Host "  firebase deploy --only firestore:rules,storage:rules" -ForegroundColor White
Write-Host ""

