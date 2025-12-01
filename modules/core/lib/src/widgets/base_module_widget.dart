import 'package:flutter/material.dart';

/// Base widget for all modules
abstract class BaseModuleWidget extends StatelessWidget {
  const BaseModuleWidget({super.key});

  /// Module name
  String get moduleName;

  /// Module version
  String get moduleVersion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildModuleContent(context),
    );
  }

  /// Build module-specific content
  Widget buildModuleContent(BuildContext context);
}

