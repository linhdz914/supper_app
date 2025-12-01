import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core_module/core_module.dart';
import '../routes/app_routes.dart';

/// Navigation coordinator for managing cross-module navigation
class NavigationCoordinator {
  static final NavigationCoordinator _instance = NavigationCoordinator._internal();
  factory NavigationCoordinator() => _instance;
  NavigationCoordinator._internal();

  GoRouter? _router;
  final List<String> _navigationHistory = [];

  /// Initialize navigation coordinator
  Future<void> initialize(GoRouter router) async {
    _router = router;
    _navigationHistory.clear();
  }

  /// Navigate to home module
  void navigateToHome({Object? extra}) {
    _navigateTo(AppRoutes.home, extra: extra);
  }

  /// Navigate to profile module (Flutter)
  void navigateToProfile({Object? extra}) {
    _navigateTo(AppRoutes.profile, extra: extra);
  }

  /// Navigate to React Native Profile module
  void navigateToProfileRN({Object? extra}) {
    _navigateTo(AppRoutes.profileRN, extra: extra);
  }

  /// Navigate to Native Chat module
  void navigateToChat({Object? extra}) {
    _navigateTo(AppRoutes.chat, extra: extra);
  }

  /// Navigate to a specific route in a module
  void navigateToModule({
    required String moduleName,
    required String screenName,
    Map<String, String>? params,
    Object? extra,
  }) {
    final route = AppRoutes.moduleRoute(moduleName, screenName);
    if (params != null && params.isNotEmpty) {
      final fullRoute = AppRoutes.routeWithParams(route, params);
      _navigateTo(fullRoute, extra: extra);
    } else {
      _navigateTo(route, extra: extra);
    }
  }

  /// Navigate to route
  void navigateTo(
    String location, {
    Object? extra,
    bool replace = false,
    bool clearStack = false,
  }) {
    if (clearStack) {
      _clearStackAndNavigate(location, extra: extra);
    } else if (replace) {
      _replace(location, extra: extra);
    } else {
      _navigateTo(location, extra: extra);
    }
  }

  /// Push route to stack
  Future<T?> push<T>(
    String location, {
    Object? extra,
  }) async {
    _addToHistory(location);
    return await _router?.push<T>(location, extra: extra);
  }

  /// Replace current route
  void replace(String location, {Object? extra}) {
    _replace(location, extra: extra);
  }

  /// Pop current route
  void pop<T>([T? result]) {
    _removeLastFromHistory();
    if (_router?.canPop() == true) {
      _router?.pop<T>(result);
    }
  }

  /// Pop until specific route
  void popUntil(String route) {
    while (_navigationHistory.isNotEmpty && 
           _navigationHistory.last != route &&
           canPop()) {
      pop();
    }
  }

  /// Pop to root
  void popToRoot() {
    while (canPop()) {
      pop();
    }
    _navigationHistory.clear();
    _navigationHistory.add(AppRoutes.home);
  }

  /// Check if can pop
  bool canPop() {
    return _router?.canPop() ?? false;
  }

  /// Get current route
  String? get currentRoute {
    return _router?.routerDelegate.currentConfiguration.uri.path;
  }

  /// Get navigation history
  List<String> get navigationHistory => List.unmodifiable(_navigationHistory);

  // Private methods

  void _navigateTo(String location, {Object? extra}) {
    _addToHistory(location);
    _router?.go(location, extra: extra);
  }

  void _replace(String location, {Object? extra}) {
    if (_navigationHistory.isNotEmpty) {
      _navigationHistory.removeLast();
    }
    _addToHistory(location);
    _router?.pushReplacement(location, extra: extra);
  }

  void _clearStackAndNavigate(String location, {Object? extra}) {
    _navigationHistory.clear();
    _addToHistory(location);
    
    // Pop all routes and navigate
    while (canPop()) {
      _router?.pop();
    }
    
    _router?.go(location, extra: extra);
  }

  void _addToHistory(String location) {
    if (_navigationHistory.isEmpty || _navigationHistory.last != location) {
      _navigationHistory.add(location);
    }
  }

  void _removeLastFromHistory() {
    if (_navigationHistory.isNotEmpty) {
      _navigationHistory.removeLast();
    }
  }
}

/// Navigation helper extension for BuildContext
extension NavigationExtension on BuildContext {
  /// Get navigation coordinator
  NavigationCoordinator get navigator => NavigationCoordinator();

  /// Navigate to home
  void goToHome({Object? extra}) {
    navigator.navigateToHome(extra: extra);
  }

  /// Navigate to profile (Flutter)
  void goToProfile({Object? extra}) {
    navigator.navigateToProfile(extra: extra);
  }

  /// Navigate to React Native Profile
  void goToProfileRN({Object? extra}) {
    navigator.navigateToProfileRN(extra: extra);
  }

  /// Navigate to Native Chat
  void goToChat({Object? extra}) {
    navigator.navigateToChat(extra: extra);
  }

  /// Navigate to module
  void goToModule({
    required String moduleName,
    required String screenName,
    Map<String, String>? params,
    Object? extra,
  }) {
    navigator.navigateToModule(
      moduleName: moduleName,
      screenName: screenName,
      params: params,
      extra: extra,
    );
  }

  /// Quick navigate
  void navigateTo(String location, {Object? extra}) {
    NavigationService().go(location, extra: extra);
  }

  /// Quick push
  Future<T?> pushTo<T>(String location, {Object? extra}) async {
    return await NavigationService().push<T>(location, extra: extra);
  }

  /// Quick pop
  void popRoute<T>([T? result]) {
    NavigationService().pop<T>(result);
  }
}

