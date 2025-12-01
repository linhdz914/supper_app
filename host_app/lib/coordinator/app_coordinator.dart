import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core_module/core_module.dart';
import 'package:home_module/home_module.dart';
import 'package:profile_module/profile_module.dart';
import '../coordinator/routes/app_routes.dart';
import '../coordinator/navigation/navigation_coordinator.dart';
import '../modules/rn_profile_page.dart';
import '../modules/native_chat_page.dart';

/// Main app coordinator for managing navigation and routing
class AppCoordinator {
  static final AppCoordinator _instance = AppCoordinator._internal();
  factory AppCoordinator() => _instance;
  AppCoordinator._internal();

  late final GoRouter _router;
  late final GlobalKey<NavigatorState> _navigatorKey;
  late final NavigationCoordinator _navigationCoordinator;

  /// Initialize coordinator
  Future<void> initialize() async {
    _navigatorKey = GlobalKey<NavigatorState>();
    _navigationCoordinator = NavigationCoordinator();
    
    _router = GoRouter(
      navigatorKey: _navigatorKey,
      initialLocation: AppRoutes.home,
      debugLogDiagnostics: true,
      routes: _buildRoutes(),
      errorBuilder: (context, state) => _buildErrorPage(state.error),
      redirect: _handleRedirect,
    );

    // Initialize navigation service
    NavigationService().initialize(
      navigatorKey: _navigatorKey,
      router: _router,
    );

    // Initialize navigation coordinator
    await _navigationCoordinator.initialize(_router);
  }

  /// Get router instance
  GoRouter get router => _router;

  /// Get navigator key
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  /// Get navigation coordinator
  NavigationCoordinator get navigationCoordinator => _navigationCoordinator;

  /// Build all routes from modules
  List<RouteBase> _buildRoutes() {
    final routes = <RouteBase>[
      // Root redirect
      GoRoute(
        path: AppRoutes.root,
        redirect: (context, state) => AppRoutes.home,
      ),
      
      // Core module routes
      ...CoreModule.routes,
      
      // Feature module routes (Flutter modules)
      ...HomeModule.routes,
      ...ProfileModule.routes,
      
      // React Native Profile module route
      GoRoute(
        path: AppRoutes.profileRN,
        builder: (context, state) => const RNProfilePage(),
      ),
      
      // Native Chat module route
      GoRoute(
        path: AppRoutes.chat,
        builder: (context, state) => const NativeChatPage(),
      ),
      
      // Error routes
      GoRoute(
        path: AppRoutes.notFound,
        builder: (context, state) => const NotFoundPage(),
      ),
    ];

    return routes;
  }

  /// Handle redirect logic
  String? _handleRedirect(BuildContext context, GoRouterState state) {
    // Add authentication/authorization checks here
    // Example:
    // if (requiresAuth(state.uri.path) && !isAuthenticated) {
    //   return '/login';
    // }
    
    return null; // No redirect needed
  }

  /// Build error page
  Widget _buildErrorPage(Exception? error) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            const Text(
              'An error occurred',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => NavigationService().go(AppRoutes.home),
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

/// NotFound page widget
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Not Found'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              '404',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Page not found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => NavigationService().go(AppRoutes.home),
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

