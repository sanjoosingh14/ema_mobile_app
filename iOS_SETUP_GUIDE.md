# 🚀 Flutter POC - iOS Setup Guide

## Problem
iOS platform files are missing or not properly configured.

## Solution

### Step 1: Regenerate iOS Project
```bash
cd /path/to/ema_mobile_app
flutter create --platforms=ios .
```

### Step 2: Clean Flutter
```bash
flutter clean
flutter pub get
```

### Step 3: Get iOS Pods
```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod repo update
pod install
cd ..
```

### Step 4: Run on iOS Simulator
```bash
# First, open simulator
open -a Simulator

# Then run
flutter run
```

### Step 5: If Still Issues, Try:
```bash
# Full clean rebuild
flutter clean
rm -rf ios/Pods
rm -rf ios/Podfile.lock
rm -rf build
flutter pub get
cd ios
pod install --repo-update
cd ..
flutter run -v
```

## Alternative: Use Xcode Directly
```bash
open ios/Runner.xcworkspace
# Select iPhone 15 simulator from top menu
# Press Play button
```

## Verify iOS Platform Exists
Check if these folders exist:
- ✅ `ios/` folder
- ✅ `ios/Runner.xcworkspace` (not just .xcodeproj)
- ✅ `ios/Podfile`

If missing, run: `flutter create --platforms=ios .`

## Common Fixes
1. **"No iOS SDK found"** → Install Xcode Command Line Tools: `xcode-select --install`
2. **Pod issues** → `sudo gem install cocoapods` then `pod repo update`
3. **Architecture mismatch** → Run on same architecture: Intel or Apple Silicon
4. **Deployment target too low** → Update in Xcode to iOS 11+

## Check Your Setup
```bash
flutter doctor -v
```

Look for:
- ✅ Xcode version
- ✅ CocoaPods version
- ✅ iOS deployment target

---

Need help? Run these in order and let me know the output of `flutter doctor -v`
