#!/bin/bash

# Build React Native Bundle Script
# Builds RN bundle from rn_modules/profile_module

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RN_MODULE_DIR="$PROJECT_ROOT/rn_modules/profile_module"
HOST_APP_IOS="$PROJECT_ROOT/host_app/ios"
HOST_APP_ANDROID="$PROJECT_ROOT/host_app/android"

echo "🔨 Building React Native Profile Module Bundle..."

# Check if RN module exists
if [ ! -d "$RN_MODULE_DIR" ]; then
    echo "❌ Error: RN module not found at $RN_MODULE_DIR"
    exit 1
fi

cd "$RN_MODULE_DIR"

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing RN dependencies..."
    npm install
fi

# Build iOS bundle
echo "📱 Building iOS bundle..."
npm run build:ios

# Copy bundle to host app
if [ -f "ios/ProfileModule.bundle" ]; then
    mkdir -p "$HOST_APP_IOS/ProfileModule.bundle"
    cp -r ios/ProfileModule.bundle "$HOST_APP_IOS/" 2>/dev/null || cp ios/ProfileModule.bundle "$HOST_APP_IOS/"
    echo "✅ iOS bundle copied to host_app/ios/"
else
    echo "⚠️  iOS bundle not found"
fi

# Build Android bundle
echo "🤖 Building Android bundle..."
npm run build:android

# Copy bundle to host app
if [ -f "android/app/src/main/assets/ProfileModule.bundle" ]; then
    mkdir -p "$HOST_APP_ANDROID/app/src/main/assets"
    cp android/app/src/main/assets/ProfileModule.bundle "$HOST_APP_ANDROID/app/src/main/assets/" 2>/dev/null || true
    echo "✅ Android bundle copied to host_app/android/app/src/main/assets/"
else
    echo "⚠️  Android bundle not found"
fi

echo "✅ RN Bundle build complete!"

