// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:core_module/core_module.dart';
import 'package:host_app/main.dart';
import 'package:host_app/coordinator/app_coordinator.dart';

void main() {
  testWidgets('Super App loads correctly', (WidgetTester tester) async {
    // Initialize core services
    await CoreModule.initialize();
    
    // Initialize coordinator
    final coordinator = AppCoordinator();
    await coordinator.initialize();
    
    // Build our app and trigger a frame.
    await tester.pumpWidget(SuperApp(coordinator: coordinator));
    await tester.pumpAndSettle();

    // Verify that home page is loaded
    expect(find.text('Home - Flutter - Host App'), findsOneWidget);
  });
}
