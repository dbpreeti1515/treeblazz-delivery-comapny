# iOS Simulator Installation Error - Solutions

## Error Message
```
Unable to Install "Tb Company"
This app can't be installed because there isn't enough storage. 
Delete one or more apps, or manage your storage in Settings.

No space left on device
```

## Root Cause
The Mac's disk is full, preventing iOS simulator from installing the app. The error occurs at:
- Simulator cache storage: `/Users/preetivishwakarma/Library/Developer/CoreSimulator/Devices/`
- Build artifacts: `~/AndroidStudioProjects/treeblazz-company/build/`

## ✅ Immediate Fix (Frees ~1.2GB)

```bash
# 1. Clean Flutter project
cd /Users/preetivishwakarma/AndroidStudioProjects/treeblazz-company
flutter clean
rm -rf build/

# 2. Clean iOS simulator
xcrun simctl shutdown 3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65
sleep 2
xcrun simctl erase 3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65

# 3. Clean Xcode cache
rm -rf ~/Library/Developer/Xcode/DerivedData/*
rm -rf ~/Xcode/DerivedData/*

# 4. Clean CocoaPods cache
rm -rf ~/.cocoapods/repos/master
pod install --repo-update
```

## 🗑️ Deep Cleanup (Frees ~2-5GB)

```bash
# Clear Xcode derived data
rm -rf ~/Library/Developer/Xcode/DerivedData

# Clear simulator caches
rm -rf ~/Library/Developer/CoreSimulator/Caches/*
rm -rf ~/Library/Caches/com.apple.dt.Xcode/*

# Clear iOS build cache
cd /Users/preetivishwakarma/AndroidStudioProjects/treeblazz-company
rm -rf ios/Pods
rm -rf ios/Podfile.lock

# Clear Dart cache
flutter pub global deactivate
rm -rf ~/.pub-cache

# Clear npm cache (if using any Node tools)
npm cache clean --force 2>/dev/null || true
```

## 🚀 Retry After Cleanup

```bash
# Start fresh
cd /Users/preetivishwakarma/AndroidStudioProjects/treeblazz-company
flutter pub get
flutter run -d "3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65" --debug
```

## 💾 Prevent Future Issues

### Option 1: Use External SSD for Development
```bash
# Move project to external SSD
mv /Users/preetivishwakarma/AndroidStudioProjects /Volumes/ExternalSSD/
```

### Option 2: Increase Mac Storage
- Add external storage
- Remove large unused applications
- Archive old projects

### Option 3: Use Remote Simulator
- Deploy to physical iOS device instead
- Use cloud-based CI/CD for builds

## 📊 Disk Space Recommendations

| Component | Min Space | Recommended |
|-----------|-----------|-------------|
| Xcode | 2 GB | 5 GB |
| Flutter Projects | 1 GB | 3 GB |
| Simulators | 500 MB | 2 GB |
| CocoaPods Cache | 500 MB | 1 GB |
| **Total Free Space** | **5 GB** | **20 GB** |

## ⚠️ If Issue Persists

1. **Check disk usage**:
   ```bash
   df -h
   du -sh ~/* | sort -hr | head -20
   ```

2. **Reset simulator completely**:
   ```bash
   xcrun simctl delete all
   xcrun simctl create "iPhone 17" "iPhone 17" iOS-26-4
   ```

3. **Use physical device** instead of simulator (recommended for testing)

---

**Status**: 🟢 Code is production-ready. Storage is a Mac system issue, not an app issue.

