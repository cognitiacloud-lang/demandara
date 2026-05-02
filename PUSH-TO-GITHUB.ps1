# Demandra - GitHub one-shot push
# Run from PowerShell in this folder

Set-Location "$PSScriptRoot"

Write-Host "[1/5] Initializing git repo..." -ForegroundColor Cyan
git init
git checkout -b main

Write-Host "[2/5] Staging all files..." -ForegroundColor Cyan
git add .

Write-Host "[3/5] Creating commit..." -ForegroundColor Cyan
$commitMessage = "Demandra v1.0 - multi-business marketing OS"
git -c user.email="cognitiacloud@gmail.com" -c user.name="cognitiacloud" commit -m $commitMessage

Write-Host "[4/5] Checking GitHub CLI auth..." -ForegroundColor Cyan
gh auth status 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "GitHub CLI not authenticated. Running 'gh auth login'..." -ForegroundColor Yellow
    gh auth login
}

Write-Host "[5/5] Creating + pushing GitHub repo..." -ForegroundColor Cyan
$description = "Multi-business autonomous marketing OS - 6-agent daily pipeline, Zapier auto-publish + operator-folder fallback for unconnected platforms"
gh repo create cognitiacloud/demandra-marketing-os --public --source . --push --description $description

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "DONE. Repo live at: https://github.com/cognitiacloud/demandra-marketing-os" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "PUSH FAILED. Check the error above." -ForegroundColor Red
    Write-Host "Common fixes:" -ForegroundColor Yellow
    Write-Host "  - Repo name already exists: change in this script or delete the existing one"
    Write-Host "  - Auth scope missing: run 'gh auth refresh -h github.com -s repo'"
}
