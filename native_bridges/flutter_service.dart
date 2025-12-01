import 'package:flutter/services.dart';

/// Service for communicating with native modules
class NativeBridgeService {
  static const MethodChannel _channel = MethodChannel('native_bridge');

  /// Initialize native bridge
  static Future<void> initialize() async {
    try {
      await _channel.invokeMethod('initialize');
    } catch (e) {
      print('Error initializing native bridge: $e');
    }
  }

  /// Call native method
  static Future<T?> callNativeMethod<T>(
    String method, [
    dynamic arguments,
  ]) async {
    try {
      final result = await _channel.invokeMethod(method, arguments);
      return result as T?;
    } catch (e) {
      print('Error calling native method $method: $e');
      return null;
    }
  }

  /// Register callback for native events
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

  /// Unregister event callback
  static void unregisterEventCallback(String eventName) {
    _channel.setMethodCallHandler(null);
  }
}

/// Native module metadata
class NativeModuleMetadata {
  final String name;
  final String version;
  final Map<String, dynamic>? config;

  NativeModuleMetadata({
    required this.name,
    required this.version,
    this.config,
  });
}

/// Registry for native modules
class NativeModuleRegistry {
  static final NativeModuleRegistry _instance = NativeModuleRegistry._internal();
  factory NativeModuleRegistry() => _instance;
  NativeModuleRegistry._internal();

  final Map<String, NativeModuleMetadata> _modules = {};

  /// Register a native module
  Future<void> register(NativeModuleMetadata metadata) async {
    _modules[metadata.name] = metadata;
    await NativeBridgeService.callNativeMethod(
      'registerModule',
      {
        'name': metadata.name,
        'version': metadata.version,
        'config': metadata.config,
      },
    );
  }

  /// Unregister a native module
  Future<void> unregister(String moduleName) async {
    _modules.remove(moduleName);
    await NativeBridgeService.callNativeMethod(
      'unregisterModule',
      {'name': moduleName},
    );
  }

  /// Check if module is registered
  bool isRegistered(String moduleName) {
    return _modules.containsKey(moduleName);
  }

  /// Get module metadata
  NativeModuleMetadata? getModule(String moduleName) {
    return _modules[moduleName];
  }
}

