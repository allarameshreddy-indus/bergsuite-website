# Bergsuite Infotech — local build helper for Hostinger
Write-Host "Bergsuite — Hostinger deployment helper" -ForegroundColor Green
Write-Host "Repo: https://github.com/allarameshreddy-indus/bergsuite-website" -ForegroundColor Cyan
Write-Host ""

Write-Host "Step 1: Building..." -ForegroundColor Yellow
try {
    npm run build
    Write-Host "Build completed." -ForegroundColor Green
} catch {
    Write-Host "Build failed: $_" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "dist")) {
    Write-Host "Error: dist/ not found after build." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 2: dist/ contents:" -ForegroundColor Yellow
Get-ChildItem -Path "dist" -Recurse | ForEach-Object {
    Write-Host "   $($_.FullName.Replace((Get-Location).Path + '\dist\', ''))" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Step 3: Upload to Hostinger File Manager" -ForegroundColor Yellow
Write-Host "1. Hostinger → Websites → your site → File Manager" -ForegroundColor Cyan
Write-Host "2. Open public_html/" -ForegroundColor Cyan
Write-Host "3. Backup/remove old files inside public_html/" -ForegroundColor Cyan
Write-Host "4. Upload the CONTENTS of dist/ (index.html, .htaccess, assets/) into public_html/" -ForegroundColor Cyan
Write-Host "5. Enable SSL for the domain, then test /about and /contact" -ForegroundColor Cyan

Write-Host ""
Write-Host "Done. Do not upload the dist folder itself — only its contents." -ForegroundColor Green
