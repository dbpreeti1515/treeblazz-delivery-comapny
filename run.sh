#!/bin/bash
# TreeBlazz Company - Quick Start Commands

PROJECT_PATH="/Users/preetivishwakarma/AndroidStudioProjects/treeblazz-company"

echo "🚀 TreeBlazz Company - Project Runner"
echo "======================================"
echo ""
echo "Available Commands:"
echo ""
echo "1. Clean & Setup"
echo "   ./run.sh clean"
echo ""
echo "2. Run on iOS Simulator"
echo "   ./run.sh ios-sim"
echo ""
echo "3. Run on iOS Device"
echo "   ./run.sh ios-device"
echo ""
echo "4. Run on macOS"
echo "   ./run.sh macos"
echo ""
echo "5. Run on Android"
echo "   ./run.sh android"
echo ""
echo "6. Analyze Code Quality"
echo "   ./run.sh analyze"
echo ""
echo "7. Build for iOS Production"
echo "   ./run.sh build-ios"
echo ""
echo "8. Fix Disk Space Issues"
echo "   ./run.sh free-space"
echo ""
echo "9. Full Status Report"
echo "   ./run.sh status"
echo ""

# Parse command
case "$1" in
  clean)
    echo "🧹 Cleaning project..."
    cd "$PROJECT_PATH"
    flutter clean
    rm -rf build/ ios/Pods ios/Podfile.lock
    echo "✅ Clean complete"
    ;;

  ios-sim)
    echo "📱 Running on iOS Simulator..."
    cd "$PROJECT_PATH"
    flutter pub get
    flutter run -d "3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65" --debug
    ;;

  ios-device)
    echo "📱 Running on iOS Device..."
    cd "$PROJECT_PATH"
    echo "Available devices:"
    flutter devices
    echo ""
    read -p "Enter device ID: " device_id
    flutter run -d "$device_id" --debug
    ;;

  macos)
    echo "💻 Running on macOS..."
    cd "$PROJECT_PATH"
    flutter run -d macos --debug
    ;;

  android)
    echo "🤖 Running on Android..."
    cd "$PROJECT_PATH"
    flutter devices
    read -p "Enter device ID: " device_id
    flutter run -d "$device_id" --debug
    ;;

  analyze)
    echo "🔍 Analyzing code quality..."
    cd "$PROJECT_PATH"
    flutter analyze
    ;;

  build-ios)
    echo "🏗️  Building for iOS Production..."
    cd "$PROJECT_PATH"
    flutter build ios --release --no-codesign
    echo ""
    echo "✅ Build complete: build/ios/iphoneos/Runner.app"
    ;;

  free-space)
    echo "🗑️  Freeing disk space..."
    echo "Clearing Xcode cache..."
    rm -rf ~/Library/Developer/Xcode/DerivedData/*

    echo "Clearing CocoaPods cache..."
    rm -rf ~/.cocoapods/repos/master

    echo "Clearing Flutter cache..."
    flutter clean

    echo "Erasing simulator..."
    xcrun simctl shutdown 3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65 2>/dev/null || true
    sleep 2
    xcrun simctl erase 3137F3D8-ACF0-4FAD-ACB0-85BF9A776B65 2>/dev/null || true

    echo "✅ Freed up space. Now run: ./run.sh ios-sim"
    ;;

  status)
    echo "📊 Project Status Report"
    echo ""
    cd "$PROJECT_PATH"

    echo "✅ Dart Files:"
    find lib -name "*.dart" | wc -l

    echo ""
    echo "✅ Build Status:"
    flutter pub get 2>/dev/null

    echo ""
    echo "✅ Code Analysis:"
    flutter analyze 2>/dev/null | tail -1

    echo ""
    echo "✅ Available Devices:"
    flutter devices | grep -E "^\s*(•|[a-zA-Z])" | head -10

    echo ""
    echo "✅ Disk Space:"
    df -h | grep -E "(Filesystem|Macintosh)"
    ;;

  *)
    echo "Usage: $0 {clean|ios-sim|ios-device|macos|android|analyze|build-ios|free-space|status}"
    exit 1
    ;;
esac

