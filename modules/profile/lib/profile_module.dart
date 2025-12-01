library profile_module;

export 'src/pages/profile_page.dart';
export 'src/providers/profile_provider.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'src/pages/profile_page.dart';
import 'src/providers/profile_provider.dart';

/// Profile module entry point
class ProfileModule {
  /// Routes provided by profile module
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/profile',
      builder: (context, state) => ChangeNotifierProvider(
        create: (_) => ProfileProvider(),
        child: const ProfilePage(),
      ),
    ),
  ];

  /// Providers for dependency injection
  static List<ChangeNotifierProvider> get providers => [
    ChangeNotifierProvider(
      create: (_) => ProfileProvider(),
    ),
  ];
}

