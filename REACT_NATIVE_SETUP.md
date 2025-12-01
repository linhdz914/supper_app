# React Native Module Setup - Triển khai chuẩn

## 📋 Tổng quan

Hướng dẫn triển khai load React Native module từ `rn_modules/profile_module` vào Flutter Super App.

## 🎯 Kiến trúc

```
rn_modules/profile_module/
    ↓ (build bundle)
ProfileModule.bundle
    ↓ (load via bridge)
ReactNativeBridge
    ↓ (create RCTRootView)
RNProfileViewFactory
    ↓ (embed via PlatformView)
Flutter RNProfilePage
```

## 📦 Bước 1: Setup Dependencies

### iOS - Podfile

Thêm React Native dependencies vào `host_app/ios/Podfile`:

```ruby
target 'Runner' do
  # ... existing code ...
  
  # React Native dependencies
  pod 'React', :path => '../node_modules/react-native'
  pod 'React-Core', :path => '../node_modules/react-native/React'
  pod 'React-RCTAppDelegate', :path => '../node_modules/react-native/React-RCTAppDelegate'
  pod 'React-CoreModules', :path => '../node_modules/react-native/React-CoreModules'
  pod 'React-RCTFabric', :path => '../node_modules/react-native/React-RCTFabric'
  pod 'React-RCTImage', :path => '../node_modules/react-native/Libraries/Image'
  pod 'React-RCTText', :path => '../node_modules/react-native/Libraries/Text'
  pod 'React-RCTNetwork', :path => '../node_modules/react-native/Libraries/Network'
  # ... other RN pods as needed
end
```

### Android - build.gradle.kts

Thêm React Native dependencies vào `host_app/android/app/build.gradle.kts`:

```kotlin
dependencies {
    // React Native
    implementation("com.facebook.react:react-native:+")
    implementation("com.facebook.react:hermes-android:+")
    // ... other dependencies
}
```

## 🔨 Bước 2: Build RN Bundle

### Cách 1: Sử dụng script (Khuyến nghị)

```bash
./scripts/build_rn_bundle.sh
```

### Cách 2: Build thủ công

```bash
cd rn_modules/profile_module
npm install
npm run build:ios
npm run build:android
```

## 📱 Bước 3: Setup iOS Bridge

### 3.1. Cập nhật ReactNativeBridge.swift

Uncomment code trong `host_app/ios/Runner/ReactNativeBridge.swift`:

```swift
import React

class ReactNativeBridge {
    private var bridge: RCTBridge?
    
    func initialize() {
        let jsCodeLocation: URL
        #if DEBUG
        jsCodeLocation = URL(string: "http://localhost:8081/index.bundle?platform=ios&dev=true")!
        #else
        if let bundlePath = Bundle.main.path(forResource: "ProfileModule", ofType: "bundle") {
            jsCodeLocation = URL(fileURLWithPath: bundlePath)
        } else {
            fatalError("ProfileModule.bundle not found")
        }
        #endif
        bridge = RCTBridge(bundleURL: jsCodeLocation, moduleProvider: nil, launchOptions: nil)
    }
    
    func createRootView(moduleName: String, props: [String: Any]?) -> RCTRootView? {
        guard let bridge = getBridge() else { return nil }
        return RCTRootView(
            bridge: bridge,
            moduleName: moduleName, // "ProfileModule"
            initialProperties: props
        )
    }
}
```

### 3.2. Cập nhật AppDelegate.swift

Thêm initialization:

```swift
override func application(...) -> Bool {
    // Initialize RN bridge
    ReactNativeBridge.shared.initialize()
    
    // ... rest of code
}
```

## 🤖 Bước 4: Setup Android Bridge

### 4.1. Tạo Application Class

Tạo `host_app/android/app/src/main/kotlin/com/example/host_app/MainApplication.kt`:

```kotlin
package com.example.host_app

import android.app.Application
import com.facebook.react.ReactApplication
import com.facebook.react.ReactNativeHost
import com.facebook.react.ReactPackage
import com.facebook.react.defaults.DefaultNewArchitectureEntryPoint.load
import com.facebook.react.defaults.DefaultReactInstanceManagerFactory
import com.facebook.react.defaults.DefaultReactNativeHost

class MainApplication : Application(), ReactApplication {
    
    override fun getReactNativeHost(): ReactNativeHost {
        return object : DefaultReactNativeHost(this) {
            override fun getPackages(): List<ReactPackage> {
                return emptyList() // Add RN packages if needed
            }
            
            override fun getUseDeveloperSupport(): Boolean {
                return BuildConfig.DEBUG
            }
            
            override fun getJSMainModuleName(): String {
                return "index"
            }
        }
    }
}
```

### 4.2. Update AndroidManifest.xml

```xml
<application
    android:name=".MainApplication"
    ...>
</application>
```

### 4.3. Cập nhật ReactNativeBridge.kt

Uncomment code để sử dụng ReactInstanceManager thật.

## ✅ Bước 5: Test

1. Build RN bundle: `./scripts/build_rn_bundle.sh`
2. Install dependencies: `pod install` (iOS), sync Gradle (Android)
3. Run app: `flutter run`
4. Navigate to `/profile-rn`
5. RN view sẽ hiển thị!

## 📝 Module Name

- **Module Name**: `"ProfileModule"` (từ `rn_modules/profile_module/app.json`)
- **Bundle Path**: 
  - iOS: `host_app/ios/ProfileModule.bundle`
  - Android: `host_app/android/app/src/main/assets/ProfileModule.bundle`

## 🔄 Development vs Production

### Development
- Connect to Metro bundler: `http://localhost:8081`
- Hot reload enabled

### Production
- Load from bundle file
- No Metro bundler needed

## ⚠️ Lưu ý

1. **Metro Bundler**: Cần chạy `npm start` trong `rn_modules/profile_module` cho development
2. **Bundle Size**: Bundle files có thể lớn, cần optimize
3. **Memory**: RN runtime tốn memory, cần quản lý lifecycle

