# MyUni Starter v0.2.0

A personal university-life companion app built with Flutter.

## Included in this starter
- Bengali-first welcome screen with Assalamu Alaikum greeting
- Founder & Maker credit: Abdullah Mohammad Taher
- Bengali / English interface switch
- Dark / Light theme switch
- Dashboard, Academic, AI Academy, Smart Tools and Profile sections
- PDF & Documents library section in the academic plan
- MyUni purpose story in Profile (Bengali and English)
- Exit confirmation with thanks and farewell greeting

## Important status
The app now includes an offline-first local data foundation, encrypted local storage, PIN and biometric app locking, account data deletion, PDF/document import, AI provider configuration, YouTube search, academic tools, finance, planner and event workflows.

AI and YouTube require API keys. Add them under **Profile, PIN & API** in the app; keys are stored only in local encrypted app data and are never committed to the repository.

Notification scheduling, cloud sync and a secure production backend are infrastructure features that still require provider configuration and device-level testing.

## Requirements
- Flutter SDK (stable)
- Android Studio (Android SDK + platform tools)
- Windows 10/11

## Setup
1. Extract this folder.
2. Open PowerShell in the `myuni_starter` folder.
3. Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup_myuni.ps1
cd myuni
flutter doctor
flutter run
```

Connect an Android phone with USB debugging enabled. With an 8 GB RAM laptop, using a real Android phone is recommended over running a heavy emulator. Close other apps while building.

## Build APK
```powershell
flutter build apk --release
```
Output: `build\app\outputs\flutter-apk\app-release.apk`

## Free-first approach
We will prioritize offline/local features first. Optional cloud and AI services may have free-tier limits and should not be assumed unlimited. Never place private API keys directly in the mobile app.
