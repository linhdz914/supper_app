import 'package:flutter/material.dart';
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
class RNProfileView extends StatelessWidget {
  const RNProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    // Use PlatformView to embed React Native view
    // For now, show placeholder until RN bridge is fully integrated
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
}

/// Alternative implementation using RNView wrapper
class RNProfileViewWithBridge extends StatelessWidget {
  const RNProfileViewWithBridge({super.key});

  @override
  Widget build(BuildContext context) {
    // When RN bridge is fully integrated, use:
    // return RNView(
    //   moduleName: 'profile',
    //   props: {'userId': '123'},
    //   onMessage: (data) {
    //     // Handle messages from RN
    //   },
    // );
    
    // For now, return placeholder
    return const RNProfileView();
  }
}

