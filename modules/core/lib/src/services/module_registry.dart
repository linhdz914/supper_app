import 'package:flutter/foundation.dart';

/// Module metadata
class ModuleMetadata {
  final String name;
  final String version;
  final String description;
  final ModuleType type;

  ModuleMetadata({
    required this.name,
    required this.version,
    required this.description,
    required this.type,
  });
}

enum ModuleType {
  flutter,
  native,
  reactNative,
}

/// Registry for managing modules
class ModuleRegistry {
  static final ModuleRegistry _instance = ModuleRegistry._internal();
  factory ModuleRegistry() => _instance;
  ModuleRegistry._internal();

  final Map<String, ModuleMetadata> _modules = {};

  /// Initialize module registry
  static void initialize() {
    // Initialize registry
  }

  /// Register a module
  void register(ModuleMetadata metadata) {
    _modules[metadata.name] = metadata;
    debugPrint('Module registered: ${metadata.name} (${metadata.type})');
  }

  /// Unregister a module
  void unregister(String moduleName) {
    _modules.remove(moduleName);
    debugPrint('Module unregistered: $moduleName');
  }

  /// Get module metadata
  ModuleMetadata? getModule(String moduleName) {
    return _modules[moduleName];
  }

  /// Get all registered modules
  List<ModuleMetadata> getAllModules() {
    return _modules.values.toList();
  }

  /// Check if module is registered
  bool isRegistered(String moduleName) {
    return _modules.containsKey(moduleName);
  }
}

