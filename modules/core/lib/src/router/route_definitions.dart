import 'package:go_router/go_router.dart';

/// Route paths definition
class AppRoutes {
  // Root
  static const String root = '/';
  
  // Home module
  static const String home = '/home';
  
  // Profile module
  static const String profile = '/profile';
  
  // Settings
  static const String settings = '/settings';
  
  // Error pages
  static const String notFound = '/404';
  
  /// Build route path with parameters
  static String buildPath(String basePath, Map<String, String>? params) {
    if (params == null || params.isEmpty) {
      return basePath;
    }
    
    final queryParams = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');
    
    return '$basePath?$queryParams';
  }
}

/// Route parameters
class RouteParams {
  static const String userId = 'userId';
  static const String moduleName = 'moduleName';
  static const String screenName = 'screenName';
}

/// Route extras keys
class RouteExtras {
  static const String data = 'data';
  static const String callback = 'callback';
  static const String animated = 'animated';
}

/// Navigation options
class NavigationOptions {
  final bool replace;
  final bool clearStack;
  final Map<String, dynamic>? arguments;
  final Object? extra;

  const NavigationOptions({
    this.replace = false,
    this.clearStack = false,
    this.arguments,
    this.extra,
  });
}

