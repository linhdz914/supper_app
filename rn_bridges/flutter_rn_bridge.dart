import 'package:flutter/services.dart';
import 'dart:convert';

/// Service for communicating with React Native modules
class RNBridgeService {
  static const MethodChannel _channel = MethodChannel('rn_bridge');

  /// Initialize React Native bridge
  static Future<void> initialize() async {
    try {
      await _channel.invokeMethod('initialize');
    } catch (e) {
      print('Error initializing RN bridge: $e');
    }
  }

  /// Send message to React Native module
  static Future<T?> sendMessage<T>(
    String moduleName,
    String eventName,
    Map<String, dynamic>? data,
  ) async {
    try {
      final result = await _channel.invokeMethod(
        'sendMessage',
        {
          'moduleName': moduleName,
          'eventName': eventName,
          'data': data,
        },
      );
      return result as T?;
    } catch (e) {
      print('Error sending message to RN module: $e');
      return null;
    }
  }

  /// Register callback for React Native events
  static void registerEventCallback(
    String eventName,
    Function(Map<String, dynamic>) callback,
  ) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onRNEvent' && 
          call.arguments['eventName'] == eventName) {
        final data = call.arguments['data'] as Map<String, dynamic>?;
        if (data != null) {
          callback(data);
        }
      }
    });
  }
}

/// React Native module metadata
class RNModuleMetadata {
  final String name;
  final String version;
  final String bundlePath;
  final Map<String, dynamic>? initialProps;

  RNModuleMetadata({
    required this.name,
    required this.version,
    required this.bundlePath,
    this.initialProps,
  });
}

/// Registry for React Native modules
class RNModuleRegistry {
  static final RNModuleRegistry _instance = RNModuleRegistry._internal();
  factory RNModuleRegistry() => _instance;
  RNModuleRegistry._internal();

  final Map<String, RNModuleMetadata> _modules = {};

  /// Register a React Native module
  Future<void> register(RNModuleMetadata metadata) async {
    _modules[metadata.name] = metadata;
    await RNBridgeService.sendMessage(
      metadata.name,
      'register',
      {
        'version': metadata.version,
        'bundlePath': metadata.bundlePath,
        'initialProps': metadata.initialProps,
      },
    );
  }

  /// Unregister a React Native module
  Future<void> unregister(String moduleName) async {
    _modules.remove(moduleName);
    await RNBridgeService.sendMessage(
      moduleName,
      'unregister',
      null,
    );
  }

  /// Check if module is registered
  bool isRegistered(String moduleName) {
    return _modules.containsKey(moduleName);
  }

  /// Get module metadata
  RNModuleMetadata? getModule(String moduleName) {
    return _modules[moduleName];
  }
}

/// Widget wrapper for React Native views
class RNView extends StatelessWidget {
  final String moduleName;
  final Map<String, dynamic>? props;
  final Function(Map<String, dynamic>)? onMessage;

  const RNView({
    super.key,
    required this.moduleName,
    this.props,
    this.onMessage,
  });

  @override
  Widget build(BuildContext context) {
    // This would use PlatformView to embed RN view
    // Implementation depends on the RN embedding solution used
    return Container(
      child: const Center(
        child: Text('RN View Placeholder\n(Implement with PlatformView)'),
      ),
    );
  }
}

