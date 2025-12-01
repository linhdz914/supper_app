import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// React Native Profile Page Wrapper
class RNProfilePage extends StatelessWidget {
  const RNProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: const RNProfileView(),
    );
  }
}

/// React Native Profile View
/// Embeds React Native Profile module using PlatformView
class RNProfileView extends StatefulWidget {
  const RNProfileView({super.key});

  @override
  State<RNProfileView> createState() => _RNProfileViewState();
}

class _RNProfileViewState extends State<RNProfileView> {
  @override
  Widget build(BuildContext context) {
    // Use PlatformView to embed React Native view
    if (Platform.isIOS) {
      return _buildIOSView();
    } else if (Platform.isAndroid) {
      return _buildAndroidView();
    } else {
      return _buildPlaceholder();
    }
  }

  Widget _buildIOSView() {
    // iOS: Embed RN view using UiKitView
    // Note: This requires React Native runtime and bridge setup
    try {
      return UiKitView(
        viewType: 'RNProfileView',
        creationParams: {
          'moduleName': 'ProfileModule',
          'props': <String, dynamic>{},
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: (int viewId) {
          debugPrint('iOS RNProfileView created with id: $viewId');
        },
      );
    } catch (e) {
      debugPrint('Error creating iOS RNProfileView: $e');
      return _buildPlaceholder();
    }
  }

  Widget _buildAndroidView() {
    // Android: Embed RN view using AndroidView
    // Note: This requires React Native runtime and bridge setup
    try {
      return AndroidView(
        viewType: 'RNProfileView',
        creationParams: {
          'moduleName': 'ProfileModule',
          'props': <String, dynamic>{},
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: (int viewId) {
          debugPrint('Android RNProfileView created with id: $viewId');
        },
      );
    } catch (e) {
      debugPrint('Error creating Android RNProfileView: $e');
      return _buildPlaceholder();
    }
  }

  Widget _buildPlaceholder() {
    // Placeholder fallback
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.person,
            size: 64,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          const Text(
            'Profile - React Native - Sub Module',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'React Native Module',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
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
}
