library home_module;

export 'src/pages/home_page.dart';
export 'src/providers/home_provider.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'src/pages/home_page.dart';
import 'src/providers/home_provider.dart';

/// Home module entry point
class HomeModule {
  /// Routes provided by home module
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/home',
      builder: (context, state) => ChangeNotifierProvider(
        create: (_) => HomeProvider(),
        child: const HomePage(),
      ),
    ),
  ];

  /// Providers for dependency injection
  static List<ChangeNotifierProvider> get providers => [
    ChangeNotifierProvider(
      create: (_) => HomeProvider(),
    ),
  ];
}

