import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// Native Chat Page Wrapper
class NativeChatPage extends StatelessWidget {
  const NativeChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
        centerTitle: true,
      ),
      body: Platform.isIOS
          ? const IOSChatView()
          : Platform.isAndroid
              ? const AndroidChatView()
              : const UnsupportedPlatformView(),
    );
  }
}

/// iOS Chat View using PlatformView
class IOSChatView extends StatelessWidget {
  const IOSChatView({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      // Embed native iOS view using UiKitView
      return UiKitView(
        viewType: 'ChatView',
        creationParams: <String, dynamic>{},
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: (int viewId) {
          debugPrint('iOS ChatView created with id: $viewId');
        },
      );
    }
    return const UnsupportedPlatformView();
  }
}

/// Android Chat View using PlatformView
class AndroidChatView extends StatelessWidget {
  const AndroidChatView({super.key});

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      // Embed native Android view using AndroidView
      return AndroidView(
        viewType: 'ChatView',
        creationParams: <String, dynamic>{},
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: (int viewId) {
          debugPrint('Android ChatView created with id: $viewId');
        },
      );
    }
    return const UnsupportedPlatformView();
  }
}

/// Placeholder for Native Chat View
/// This will be replaced with actual PlatformView implementation
class NativeChatViewPlaceholder extends StatelessWidget {
  final String platform;
  final String viewType;

  const NativeChatViewPlaceholder({
    super.key,
    required this.platform,
    required this.viewType,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.chat,
            size: 64,
            color: Colors.orange,
          ),
          const SizedBox(height: 24),
          const Text(
            'Native - Chat - Sub Module',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            '$platform Native Module',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'View Type: $viewType',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              // Test native bridge communication
              _testNativeBridge();
            },
            child: const Text('Test Native Bridge'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Use GoRouter navigation
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/home');
              }
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }

  void _testNativeBridge() async {
    // Native bridge will be implemented when native bridge is ready
    debugPrint('Native bridge test - to be implemented');
    // try {
    //   await NativeBridgeService.initialize();
    //   final result = await NativeBridgeService.callNativeMethod(
    //     'chat',
    //     {'action': 'test'},
    //   );
    //   debugPrint('Native bridge test result: $result');
    // } catch (e) {
    //   debugPrint('Native bridge test error: $e');
    // }
  }
}

/// Unsupported platform view
class UnsupportedPlatformView extends StatelessWidget {
  const UnsupportedPlatformView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Platform not supported'),
    );
  }
}

