import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Navigation service for modules to use for navigation
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  GlobalKey<NavigatorState>? _navigatorKey;
  GoRouter? _router;

  /// Initialize navigation service
  void initialize({
    required GlobalKey<NavigatorState> navigatorKey,
    required GoRouter router,
  }) {
    _navigatorKey = navigatorKey;
    _router = router;
  }

  /// Get current context
  BuildContext? get context => _navigatorKey?.currentContext;

  /// Get router instance
  GoRouter? get router => _router;

  /// Navigate to a route
  void go(String location, {Object? extra}) {
    _router?.go(location, extra: extra);
  }

  /// Navigate to a route and push to stack
  Future<T?> push<T>(String location, {Object? extra}) async {
    return await _router?.push(location, extra: extra);
  }

  /// Replace current route
  void pushReplacement(String location, {Object? extra}) {
    _router?.pushReplacement(location, extra: extra);
  }

  /// Pop current route
  void pop<T>([T? result]) {
    if (_router?.canPop() == true) {
      _router?.pop(result);
    } else if (_navigatorKey?.currentState?.canPop() == true) {
      _navigatorKey?.currentState?.pop(result);
    }
  }

  /// Pop until condition
  void popUntil(bool Function(Route<dynamic>) predicate) {
    _navigatorKey?.currentState?.popUntil(predicate);
  }

  /// Pop to specific route
  void popToRoot() {
    _navigatorKey?.currentState?.popUntil((route) => route.isFirst);
  }

  /// Check if can pop
  bool canPop() {
    return _router?.canPop() ?? 
           _navigatorKey?.currentState?.canPop() ?? false;
  }

  /// Get current route location
  String? get currentLocation => _router?.routerDelegate.currentConfiguration.uri.path;
}

