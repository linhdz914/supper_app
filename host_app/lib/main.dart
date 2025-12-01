import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:core_module/core_module.dart';
import 'package:home_module/home_module.dart';
import 'package:profile_module/profile_module.dart';
import 'coordinator/app_coordinator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize core services
  await CoreModule.initialize();
  
  // Initialize app coordinator
  final coordinator = AppCoordinator();
  await coordinator.initialize();
  
  runApp(SuperApp(coordinator: coordinator));
}

class SuperApp extends StatelessWidget {
  final AppCoordinator coordinator;
  
  const SuperApp({
    super.key,
    required this.coordinator,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Module providers
        ...HomeModule.providers,
        ...ProfileModule.providers,
      ],
      child: MaterialApp.router(
        title: 'Super App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        routerConfig: coordinator.router,
      ),
    );
  }
}
