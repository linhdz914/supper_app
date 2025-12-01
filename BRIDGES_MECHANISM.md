# Cơ chế Bridges trong Super App

Tài liệu này giải thích chi tiết về cơ chế bridges để giao tiếp giữa Native (iOS/Android), Flutter, và React Native trong Super App.

## Tổng quan kiến trúc

```
┌─────────────────────────────────────────────────────────────┐
│                      Flutter Host App                       │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   Flutter    │  │   React      │  │    Native    │     │
│  │   Modules    │  │   Native    │  │   Modules    │     │
│  │              │  │   Modules    │  │              │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
│         │                  │                  │            │
│         └──────────────────┼──────────────────┘            │
│                            │                               │
│              ┌─────────────▼─────────────┐                │
│              │   Bridge Services Layer   │                │
│              │  - NativeBridgeService    │                │
│              │  - RNBridgeService        │                │
│              └─────────────┬─────────────┘                │
└────────────────────────────┼───────────────────────────────┘
                             │
        ┌────────────────────┼────────────────────┐
        │                    │                    │
┌───────▼────────┐  ┌───────▼────────┐  ┌───────▼────────┐
│  Native iOS    │  │  Native Android │  │  React Native  │
│  (Swift/Obj-C) │  │   (Kotlin/Java) │  │   (JavaScript) │
└────────────────┘  └────────────────┘  └────────────────┘
```

## 1. Native → Flutter Bridge

### Cơ chế hoạt động

**Flutter Side:**
```dart
// native_bridges/flutter_service.dart
class NativeBridgeService {
  static const MethodChannel _channel = MethodChannel('native_bridge');
  
  // Gọi method từ Flutter → Native
  static Future<T?> callNativeMethod<T>(
    String method, 
    [dynamic arguments]
  ) async {
    final result = await _channel.invokeMethod(method, arguments);
    return result as T?;
  }
  
  // Lắng nghe events từ Native → Flutter
  static void registerEventCallback(
    String eventName,
    Function(dynamic) callback,
  ) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == eventName) {
        callback(call.arguments);
      }
    });
  }
}
```

**Android Side:**
```kotlin
// native_bridges/android/NativeBridge.kt
class NativeBridge : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var channel: MethodChannel
    
    override fun onAttachedToEngine(binding: FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, "native_bridge")
        channel.setMethodCallHandler(this)
    }
    
    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "initialize" -> result.success(true)
            "callModuleMethod" -> {
                // Xử lý method call từ Flutter
                val moduleResult = callModuleMethod(...)
                result.success(moduleResult)
            }
            else -> result.notImplemented()
        }
    }
    
    // Gửi event từ Native → Flutter
    fun sendEventToFlutter(eventName: String, data: Map<String, Any>) {
        channel.invokeMethod(eventName, data)
    }
}
```

**iOS Side:**
```swift
// native_bridges/ios/NativeBridge.swift
@objc class NativeBridge: NSObject, FlutterPlugin {
    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "native_bridge",
            binaryMessenger: registrar.messenger()
        )
        let instance = NativeBridge()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "initialize":
            result(true)
        case "callModuleMethod":
            // Xử lý method call từ Flutter
            let moduleResult = callModuleMethod(...)
            result(moduleResult)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
    
    // Gửi event từ Native → Flutter
    func sendEventToFlutter(eventName: String, data: [String: Any]) {
        channel.invokeMethod(eventName, arguments: data)
    }
}
```

### Luồng giao tiếp

1. **Flutter → Native:**
   ```
   Flutter: callNativeMethod('getData', {'key': 'value'})
      ↓
   MethodChannel.invokeMethod()
      ↓
   Native: onMethodCall() nhận request
      ↓
   Native: Xử lý và trả về result
      ↓
   Flutter: Nhận kết quả qua Future
   ```

2. **Native → Flutter:**
   ```
   Native: sendEventToFlutter('eventName', data)
      ↓
   MethodChannel.invokeMethod()
      ↓
   Flutter: registerEventCallback() nhận event
      ↓
   Flutter: Callback được gọi với data
   ```

### Chú ý quan trọng

1. **MethodChannel Name phải khớp:**
   - Flutter và Native phải dùng cùng channel name: `'native_bridge'`
   - Nếu không khớp, communication sẽ fail

2. **Thread Safety:**
   - MethodChannel calls phải được thực hiện trên main thread
   - Native code cần đảm bảo thread-safe khi xử lý

3. **Error Handling:**
   - Luôn wrap trong try-catch
   - Native nên trả về error code và message rõ ràng

4. **Data Serialization:**
   - Chỉ truyền được các types: String, int, double, bool, List, Map
   - Custom objects cần serialize thành Map

5. **Async Operations:**
   - Native operations dài cần chạy trên background thread
   - Trả về result qua callback, không block main thread

## 2. React Native → Flutter Bridge

### Cơ chế hoạt động

**Flutter Side:**
```dart
// rn_bridges/flutter_rn_bridge.dart
class RNBridgeService {
  static const MethodChannel _channel = MethodChannel('rn_bridge');
  
  // Gửi message từ Flutter → React Native
  static Future<T?> sendMessage<T>(
    String moduleName,
    String eventName,
    Map<String, dynamic>? data,
  ) async {
    final result = await _channel.invokeMethod(
      'sendMessage',
      {
        'moduleName': moduleName,
        'eventName': eventName,
        'data': data,
      },
    );
    return result as T?;
  }
  
  // Lắng nghe events từ React Native → Flutter
  static void registerEventCallback(
    String eventName,
    Function(Map<String, dynamic>) callback,
  ) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onRNEvent' && 
          call.arguments['eventName'] == eventName) {
        callback(call.arguments['data']);
      }
    });
  }
}
```

**React Native Side:**
```javascript
// rn_modules/profile_module/src/screens/ProfileScreen.js
import { NativeModules, NativeEventEmitter } from 'react-native';

const { RNBridge } = NativeModules;
const bridgeEmitter = new NativeEventEmitter(RNBridge);

// Gửi message từ React Native → Flutter
export const sendToFlutter = (eventName, data) => {
  RNBridge.sendMessage(eventName, data);
};

// Lắng nghe events từ Flutter → React Native
export const listenFromFlutter = (eventName, callback) => {
  const subscription = bridgeEmitter.addListener(eventName, callback);
  return () => subscription.remove();
};
```

**Native Bridge (iOS/Android):**
```kotlin
// Android: Cần implement RNBridgeModule
class RNBridgeModule(reactContext: ReactApplicationContext) 
    : ReactContextBaseJavaModule(reactContext) {
    
    override fun getName() = "RNBridge"
    
    @ReactMethod
    fun sendMessage(eventName: String, data: ReadableMap) {
        // Forward message to Flutter
        flutterChannel.invokeMethod("onRNEvent", mapOf(
            "eventName" to eventName,
            "data" to data.toHashMap()
        ))
    }
    
    @ReactMethod
    fun addListener(eventName: String) {
        // Setup listener
    }
    
    @ReactMethod
    fun removeListeners(count: Int) {
        // Remove listeners
    }
}
```

### Luồng giao tiếp

1. **Flutter → React Native:**
   ```
   Flutter: sendMessage('profile', 'updateUser', {'userId': '123'})
      ↓
   MethodChannel.invokeMethod('sendMessage')
      ↓
   Native Bridge: Forward to React Native
      ↓
   React Native: NativeModules.RNBridge.emit('updateUser', data)
      ↓
   React Native: Component nhận event và update UI
   ```

2. **React Native → Flutter:**
   ```
   React Native: sendToFlutter('userUpdated', {userId: '123'})
      ↓
   Native Bridge: RNBridge.sendMessage()
      ↓
   Native Bridge: MethodChannel.invokeMethod('onRNEvent')
      ↓
   Flutter: registerEventCallback() nhận event
      ↓
   Flutter: Callback được gọi với data
   ```

### Chú ý quan trọng

1. **Triple Bridge Architecture:**
   - Flutter ↔ Native Bridge ↔ React Native
   - Cần bridge ở cả 3 layers

2. **EventEmitter Setup:**
   - React Native cần NativeEventEmitter để nhận events
   - Phải remove listeners khi component unmount

3. **Module Registration:**
   - React Native module phải được register trong native code
   - iOS: Trong AppDelegate hoặc Bridging Header
   - Android: Trong MainApplication

4. **Bundle Loading:**
   - React Native bundle phải được load trước khi sử dụng
   - Bundle path phải đúng trong production

5. **Memory Management:**
   - React Native views có lifecycle riêng
   - Cần cleanup khi Flutter widget dispose

## 3. Flutter → Native → React Native (Indirect)

### Cơ chế hoạt động

Khi cần giao tiếp gián tiếp:

```
Flutter → Native Bridge → React Native Bridge → React Native
```

**Implementation:**
```dart
// Flutter muốn gửi data đến React Native qua Native
Future<void> sendToRNViaNative(String moduleName, String event, Map data) async {
  // 1. Flutter → Native
  await NativeBridgeService.callNativeMethod('forwardToRN', {
    'moduleName': moduleName,
    'event': event,
    'data': data,
  });
}
```

```kotlin
// Native nhận và forward đến React Native
override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
        "forwardToRN" -> {
            val args = call.arguments as Map<*, *>
            // Forward to React Native bridge
            rnBridgeModule.sendMessage(
                args["event"] as String,
                args["data"] as Map<*, *>
            )
            result.success(true)
        }
    }
}
```

## 4. PlatformView Integration

### Native Views trong Flutter

**iOS:**
```dart
// Sử dụng UiKitView
UiKitView(
  viewType: 'ChatView',
  creationParams: {'userId': '123'},
  creationParamsCodec: const StandardMessageCodec(),
)
```

```swift
// iOS: Register PlatformView
public class ChatViewFactory: NSObject, FlutterPlatformViewFactory {
    public func create(withFrame frame: CGRect, 
                      viewIdentifier viewId: Int64, 
                      arguments args: Any?) -> FlutterPlatformView {
        return ChatView(frame: frame, arguments: args)
    }
}
```

**Android:**
```dart
// Sử dụng AndroidView
AndroidView(
  viewType: 'ChatView',
  creationParams: {'userId': '123'},
  creationParamsCodec: const StandardMessageCodec(),
)
```

```kotlin
// Android: Register PlatformView
class ChatViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        return ChatView(context, args as Map<String, Any>?)
    }
}
```

### React Native Views trong Flutter

```dart
// Sử dụng PlatformView để embed React Native
PlatformViewLink(
  viewType: 'RNProfileView',
  surfaceFactory: (context, controller) {
    return AndroidViewSurface(
      controller: controller,
      gestureRecognizers: const <Factory<OneSequenceGestureRecognizer>>{},
      hitTestBehavior: PlatformViewHitTestBehavior.opaque,
    );
  },
  onCreatePlatformView: (params) {
    return PlatformViewsService.initSurfaceAndroidView(
      id: params.id,
      viewType: 'RNProfileView',
      layoutDirection: TextDirection.ltr,
      creationParams: {'moduleName': 'profile'},
      creationParamsCodec: const StandardMessageCodec(),
    );
  },
)
```

## 5. Best Practices & Chú ý quan trọng

### 1. Error Handling

```dart
// Luôn wrap trong try-catch
try {
  final result = await NativeBridgeService.callNativeMethod('method');
} catch (e) {
  if (e is PlatformException) {
    print('Error code: ${e.code}');
    print('Error message: ${e.message}');
  }
}
```

### 2. Type Safety

```dart
// Sử dụng generic types
final result = await NativeBridgeService.callNativeMethod<String>(
  'getString',
);
```

### 3. Lifecycle Management

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    super.initState();
    // Register callbacks
    NativeBridgeService.registerEventCallback('event', _handleEvent);
  }
  
  @override
  void dispose() {
    // Unregister callbacks
    NativeBridgeService.unregisterEventCallback('event');
    super.dispose();
  }
  
  void _handleEvent(dynamic data) {
    // Handle event
  }
}
```

### 4. Performance

- **Lazy Loading:** Chỉ load modules khi cần
- **Caching:** Cache kết quả của native calls nếu có thể
- **Batch Operations:** Gộp nhiều calls thành một nếu có thể

### 5. Testing

```dart
// Mock MethodChannel cho testing
testWidgets('Native bridge test', (tester) async {
  const MethodChannel channel = MethodChannel('native_bridge');
  
  channel.setMockMethodCallHandler((call) async {
    if (call.method == 'test') {
      return {'result': 'success'};
    }
  });
  
  final result = await NativeBridgeService.callNativeMethod('test');
  expect(result, {'result': 'success'});
});
```

### 6. Security

- **Validate Input:** Luôn validate data trước khi gửi qua bridge
- **Sanitize Output:** Sanitize data nhận được từ native/RN
- **Encryption:** Nếu cần, encrypt sensitive data

### 7. Debugging

```dart
// Enable verbose logging
class NativeBridgeService {
  static const bool _debug = true;
  
  static Future<T?> callNativeMethod<T>(String method, [dynamic args]) async {
    if (_debug) {
      print('🔵 Flutter → Native: $method with $args');
    }
    // ... implementation
  }
}
```

## 6. Common Issues & Solutions

### Issue 1: MethodChannel không hoạt động
**Nguyên nhân:** Channel name không khớp
**Giải pháp:** Đảm bảo channel name giống nhau ở cả 2 phía

### Issue 2: React Native không nhận events
**Nguyên nhân:** NativeEventEmitter chưa được setup
**Giải pháp:** Kiểm tra module registration và event emitter setup

### Issue 3: PlatformView không hiển thị
**Nguyên nhân:** View factory chưa được register
**Giải pháp:** Register factory trong native code initialization

### Issue 4: Memory leaks
**Nguyên nhân:** Callbacks không được unregister
**Giải pháp:** Luôn cleanup trong dispose()

### Issue 5: Thread crashes
**Nguyên nhân:** Native code chạy trên wrong thread
**Giải pháp:** Đảm bảo UI operations trên main thread

## 7. Tóm tắt

### Native → Flutter
- Sử dụng **MethodChannel** với channel name `'native_bridge'`
- Flutter gọi: `callNativeMethod()`
- Native gửi event: `channel.invokeMethod()`
- Flutter nhận: `registerEventCallback()`

### React Native → Flutter
- Sử dụng **MethodChannel** với channel name `'rn_bridge'`
- Qua Native Bridge layer
- Flutter gọi: `sendMessage()`
- React Native gửi: `NativeModules.RNBridge.sendMessage()`
- Flutter nhận: `registerEventCallback()`

### PlatformView
- iOS: `UiKitView` với custom factory
- Android: `AndroidView` với custom factory
- React Native: PlatformView với RN bridge integration

### Chú ý quan trọng nhất:
1. ✅ Channel names phải khớp
2. ✅ Thread safety
3. ✅ Lifecycle management (cleanup)
4. ✅ Error handling
5. ✅ Type safety
6. ✅ Performance optimization

