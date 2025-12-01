library core_module;

export 'src/router/app_router.dart';
// Note: route_definitions.dart contains AppRoutes but not exported to avoid conflicts with host_app
export 'src/services/dependency_injection.dart';
export 'src/services/module_registry.dart';
export 'src/services/navigation_service.dart';
export 'src/utils/constants.dart';
export 'src/widgets/base_module_widget.dart';

import 'package:go_router/go_router.dart';
import 'src/router/app_router.dart';
import 'src/services/dependency_injection.dart';
import 'src/services/module_registry.dart';

/// Core module main entry point
class CoreModule {
  /// Router configuration for the app
  static GoRouter get router => AppRouter.router;
  
  /// Initialize core services
  static Future<void> initialize() async {
    await DependencyInjection.initialize();
    ModuleRegistry.initialize();
  }
  
  /// Get routes from core module
  static List<RouteBase> get routes => AppRouter.routes;
}

