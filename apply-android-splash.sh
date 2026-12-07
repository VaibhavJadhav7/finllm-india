#!/usr/bin/env bash
set -e
if [ -d "android/app/src/main/res" ]; then
  mkdir -p android/app/src/main/res/drawable android/app/src/main/res/values
  cp android-splash/drawable/splash_logo.xml android/app/src/main/res/drawable/splash_logo.xml
  cp android-splash/values/styles.xml android/app/src/main/res/values/styles.xml
  echo "Applied Android 12+ SplashScreen API (#5338e8 + balance-scale logo)."
fi
