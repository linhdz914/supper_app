# Native Module Bridges

Thư mục này chứa các bridge để tích hợp native modules (iOS/Android) vào Flutter Super App.

## Cấu trúc

```
native_bridges/
├── ios/                    # iOS native bridge setup
│   ├── NativeBridge.h
│   ├── NativeBridge.m
│   └── NativeModuleProtocol.swift
├── android/                # Android native bridge setup
│   ├── NativeBridge.kt
│   └── NativeModule.kt
└── README.md
```

## Tích hợp Native Module

### Bước 1: Tạo Native Module

#### iOS (Swift/Objective-C)

1. Tạo native module trong `ios/` folder của host app hoặc tạo framework riêng
2. Implement protocol `NativeModuleProtocol`
3. Register module với Flutter bridge

#### Android (Kotlin/Java)

1. Tạo native module trong `android/` folder của host app
2. Implement interface `NativeModule`
3. Register module với Flutter bridge

### Bước 2: Flutter Method Channel Setup

Tạo Flutter plugin để giao tiếp với native:

```dart
class NativeBridgeService {
  static const MethodChannel _channel = MethodChannel('native_bridge');
  
  static Future<T?> callNativeMethod<T>(String method, [dynamic arguments]) async {
    try {
      final result = await _channel.invokeMethod(method, arguments);
      return result as T?;
    } catch (e) {
      print('Error calling native method: $e');
      return null;
    }
  }
}
```

### Bước 3: Register Module trong Host App

Trong `host_app/lib/main.dart`, thêm initialization:

```dart
await NativeBridgeService.initialize();
```

## Ví dụ sử dụng

```dart
// Call native method
final result = await NativeBridgeService.callNativeMethod<String>(
  'getNativeData',
  {'key': 'value'},
);
```

