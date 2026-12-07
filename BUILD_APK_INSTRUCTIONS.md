# FinLLM-India — Android APK Build Guide

## Prerequisites
- **Node.js** (v18+)
- **Android Studio** (with Android SDK installed)

## Step 1: Extract & Optional 100% Offline Bundle
Extract this ZIP into a folder (e.g. `finllm-india-apk`).

If you want the APK to work **100% offline** (without needing internet for Tailwind, Excel export, or PDF parsing), run once inside the folder:
- **Windows (PowerShell):** `.\make-offline.ps1`
- **Mac / Linux:** `bash make-offline.sh`

## Step 2: Generate the Android Project
```bash
npm run setup
```
(This runs `npm install`, `npx cap add android`, and `npx cap sync`.)

## Step 3: Build the APK
```bash
npx cap open android
```
In Android Studio:
1. Wait for Gradle sync to complete.
2. Click **Build -> Build Bundle(s) / APK(s) -> Build APK(s)**.
3. Copy `android/app/build/outputs/apk/debug/app-debug.apk` to your Android phone and install.

## Included Features in This Package
- `www/index.html`: Latest FinLLM-India v3.1 (including AFM, AS, Ind AS, CGST, SAs, IT 61/25, Companies Act, GST Reco, Tally XML, and Bank Statement PDF -> Excel) + built-in Capacitor native download/share bridge so Excel/CSV/XML exports save cleanly on Android.
- `www/manifest.json`: Ready for PWA installation if you host `www/` on GitHub Pages or Netlify.
