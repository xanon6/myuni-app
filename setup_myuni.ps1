$ErrorActionPreference = 'Stop'

Write-Host '=== MyUni Setup ===' -ForegroundColor Cyan
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
  Write-Host 'Flutter was not found. Install Flutter first:' -ForegroundColor Yellow
  Write-Host 'https://docs.flutter.dev/get-started/install/windows/mobile'
  exit 1
}

$projectPath = Join-Path (Get-Location) 'myuni'
if (Test-Path $projectPath) {
  Write-Host "The folder '$projectPath' already exists. Rename or remove it, then run this script again." -ForegroundColor Yellow
  exit 1
}

flutter create $projectPath
if ($LASTEXITCODE -ne 0) { throw 'flutter create failed.' }

Copy-Item (Join-Path $PSScriptRoot 'lib') $projectPath -Recurse -Force
Copy-Item (Join-Path $PSScriptRoot 'pubspec.yaml') $projectPath -Force
Copy-Item (Join-Path $PSScriptRoot 'README.md') $projectPath -Force

Push-Location $projectPath
try {
  flutter pub get
  if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed.' }
} finally {
  Pop-Location
}

Write-Host ''
Write-Host 'MyUni project created successfully!' -ForegroundColor Green
Write-Host "Project folder: $projectPath"
Write-Host 'Next: cd myuni, connect your Android phone (or start an emulator), then run flutter run.' -ForegroundColor Cyan
