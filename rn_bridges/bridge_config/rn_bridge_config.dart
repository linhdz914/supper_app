/// Configuration for React Native bridge
class RNBridgeConfig {
  /// Enable/disable React Native bridge
  static const bool enabled = true;

  /// Default bundle path
  static const String defaultBundlePath = 'assets/rn_modules';

  /// Bridge channel name
  static const String channelName = 'rn_bridge';

  /// Module registry path
  static const String registryPath = 'modules_registry.json';

  /// Get bundle path for a module
  static String getBundlePath(String moduleName) {
    return '$defaultBundlePath/$moduleName/index.bundle';
  }

  /// Get asset path for a module
  static String getAssetPath(String moduleName) {
    return '$defaultBundlePath/$moduleName/assets';
  }
}

