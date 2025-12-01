import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter get router {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          redirect: (context, state) => '/home',
        ),
      ],
    );
  }
  
  static List<RouteBase> get routes => [
    GoRoute(
      path: '/',
      redirect: (context, state) => '/home',
    ),
  ];
}

