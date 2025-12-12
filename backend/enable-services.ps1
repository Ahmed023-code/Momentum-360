# Enable Firebase Services via Google Cloud APIs
# This script enables Firestore, Auth, and Storage APIs

param(
    [string]$ProjectId = "momentum360-dev-6358"
)

Write-Host "=== Enabling Firebase Services for $ProjectId ===" -ForegroundColor Cyan
Write-Host ""

# Check if gcloud is available
$gcloudAvailable = Get-Command gcloud -ErrorAction SilentlyContinue

if (-not $gcloudAvailable) {
    Write-Host "Google Cloud SDK (gcloud) is not installed." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To enable services automatically, install gcloud CLI:" -ForegroundColor Yellow
    Write-Host "  https://cloud.google.com/sdk/docs/install" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "OR enable services manually via these links:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Firestore API:" -ForegroundColor White
    Write-Host "  https://console.developers.google.com/apis/api/firestore.googleapis.com/overview?project=$ProjectId" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Identity Toolkit API (Auth):" -ForegroundColor White
    Write-Host "  https://console.developers.google.com/apis/api/identitytoolkit.googleapis.com/overview?project=$ProjectId" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Cloud Storage API:" -ForegroundColor White
    Write-Host "  https://console.developers.google.com/apis/api/storage-component.googleapis.com/overview?project=$ProjectId" -ForegroundColor Cyan
    Write-Host ""
    exit 1
}

Write-Host "Enabling APIs via gcloud..." -ForegroundColor Yellow

# Enable Firestore API
Write-Host "Enabling Firestore API..." -ForegroundColor Yellow
gcloud services enable firestore.googleapis.com --project=$ProjectId 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Firestore API enabled" -ForegroundColor Green
} else {
    Write-Host "⚠ Firestore API enable failed" -ForegroundColor Yellow
}

# Enable Identity Toolkit API (for Authentication)
Write-Host "Enabling Identity Toolkit API (Auth)..." -ForegroundColor Yellow
gcloud services enable identitytoolkit.googleapis.com --project=$ProjectId 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Identity Toolkit API enabled" -ForegroundColor Green
} else {
    Write-Host "⚠ Identity Toolkit API enable failed" -ForegroundColor Yellow
}

# Enable Cloud Storage API
Write-Host "Enabling Cloud Storage API..." -ForegroundColor Yellow
gcloud services enable storage-component.googleapis.com --project=$ProjectId 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Cloud Storage API enabled" -ForegroundColor Green
} else {
    Write-Host "⚠ Cloud Storage API enable failed" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Next Steps ===" -ForegroundColor Cyan
Write-Host "After APIs are enabled, you still need to:" -ForegroundColor Yellow
Write-Host "  1. Create Firestore database in Firebase Console" -ForegroundColor White
Write-Host "  2. Enable Authentication providers in Firebase Console" -ForegroundColor White
Write-Host "  3. Enable Storage in Firebase Console" -ForegroundColor White
Write-Host ""

