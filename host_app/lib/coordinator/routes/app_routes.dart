/// App routes definitions
/// Centralized route paths for type-safe navigation
class AppRoutes {
  // Root
  static const String root = '/';
  
  // Home module routes
  static const String home = '/home';
  
  // Profile module routes
  static const String profile = '/profile';
  
  // React Native Profile module route
  static const String profileRN = '/profile-rn';
  
  // Native Chat module route
  static const String chat = '/chat';
  
  // Settings
  static const String settings = '/settings';
  
  // Error pages
  static const String notFound = '/404';
  
  // Module route builders
  static String moduleRoute(String moduleName, String screenName) {
    return '/$moduleName/$screenName';
  }
  
  // Route with parameters
  static String routeWithParams(String baseRoute, Map<String, String> params) {
    if (params.isEmpty) return baseRoute;
    
    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    
    return '$baseRoute?$queryString';
  }
}

/// Route parameter keys
class RouteParamKeys {
  static const String userId = 'userId';
  static const String moduleName = 'moduleName';
  static const String screenName = 'screenName';
  static const String id = 'id';
}

