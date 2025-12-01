# Hướng dẫn Tích hợp Modules

Hướng dẫn tích hợp các loại modules khác nhau vào Flutter Super App.

## Modules trong Super App

### 1. Flutter Module (Home)
- **Loại**: Flutter package module
- **Vị trí**: `modules/home/`
- **Text hiển thị**: "Home - Flutter - Host App"
- **Đã tích hợp**: ✅

### 2. React Native Module (Profile)
- **Loại**: React Native sub module
- **Vị trí**: `rn_modules/profile_module/`
- **Text hiển thị**: "Profile - React Native - Sub Module"
- **Trạng thái**: Cần tích hợp

### 3. Native Module (Chat)
- **Loại**: Native iOS/Android sub module
- **Vị trí**: `native_modules/chat_module/`
- **Text hiển thị**: "Native - Chat - Sub Module"
- **Trạng thái**: Cần tích hợp

## Tích hợp React Native Profile Module

### Bước 1: Cài đặt dependencies

```bash
cd rn_modules/profile_module
npm install
```

### Bước 2: Build bundle

#### iOS
```bash
npm run build:ios
```

#### Android
```bash
npm run build:android
```

### Bước 3: Copy bundle vào Flutter project

#### iOS
Copy `ios/ProfileModule.bundle` và `ios/assets/` vào `host_app/ios/`

#### Android
Copy `android/app/src/main/assets/ProfileModule.bundle` vào `host_app/android/app/src/main/assets/`

### Bước 4: Tích hợp PlatformView

Sử dụng React Native bridge service đã tạo sẵn trong `rn_bridges/`

### Bước 5: Thêm route

Trong `host_app/lib/coordinator/app_coordinator.dart`, thêm route cho Profile RN module.

## Tích hợp Native Chat Module

### iOS Integration

#### Bước 1: Thêm module vào Podfile

Trong `host_app/ios/Podfile`:

```ruby
pod 'ChatModule', :path => '../../native_modules/chat_module/ios'
```

#### Bước 2: Install pods

```bash
cd host_app/ios
pod install
```

#### Bước 3: Tạo Flutter Method Channel Bridge

Sử dụng `native_bridges/flutter_service.dart` để giao tiếp với native module.

#### Bước 4: Thêm route trong Flutter

Tạo route để hiển thị native view controller.

### Android Integration

#### Bước 1: Thêm module vào build.gradle

Trong `host_app/android/settings.gradle`:

```gradle
include ':chat_module'
project(':chat_module').projectDir = new File('../native_modules/chat_module/android/ChatModule')
```

#### Bước 2: Thêm dependency

Trong `host_app/android/app/build.gradle`:

```gradle
dependencies {
    implementation project(':chat_module')
}
```

#### Bước 3: Tạo Flutter Method Channel Bridge

Sử dụng native bridge service để giao tiếp.

#### Bước 4: Thêm route trong Flutter

Tạo route để hiển thị native activity/view.

## Sử dụng Navigation Coordinator

Sau khi tích hợp, bạn có thể navigate giữa các modules:

```dart
// Navigate to React Native Profile
NavigationCoordinator().navigateToModule(
  moduleName: 'profile',
  screenName: 'main',
);

// Navigate to Native Chat
NavigationCoordinator().navigateToModule(
  moduleName: 'chat',
  screenName: 'main',
);
```

## Module Communication

### Flutter → React Native

```dart
RNBridgeService.sendMessage(
  'profile',
  'updateUser',
  {'userId': '123'},
);
```

### Flutter → Native

```dart
NativeBridgeService.callNativeMethod(
  'chat',
  'sendMessage',
  {'text': 'Hello'},
);
```

### React Native → Flutter

Trong React Native code:

```javascript
RNBridge.emit('eventName', { data: 'value' });
```

### Native → Flutter

Trong Native code, sử dụng MethodChannel để emit events.

## Testing

### Test Flutter Module
```bash
cd host_app
flutter test
```

### Test React Native Module
```bash
cd rn_modules/profile_module
npm test
```

### Test Native Module
- iOS: Mở Xcode project và run tests
- Android: Run unit tests với Gradle

## Troubleshooting

### React Native Module không load
- Kiểm tra bundle đã được copy chưa
- Kiểm tra path trong bridge configuration
- Xem logs trong Metro bundler

### Native Module không hiển thị
- Kiểm tra MethodChannel setup
- Verify native code được compile thành công
- Kiểm tra permissions trong AndroidManifest (Android)

### Navigation không hoạt động
- Kiểm tra routes đã được đăng ký chưa
- Verify coordinator đã initialize
- Xem navigation history logs

