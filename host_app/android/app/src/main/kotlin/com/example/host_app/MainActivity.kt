package com.example.host_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        // Register PlatformView Factories
        val registry = flutterEngine.platformViewsController.registry
        
        // Register ChatView PlatformView Factory
        registry.registerViewFactory("ChatView", ChatViewFactory())
        
        // Register RNProfileView PlatformView Factory
        registry.registerViewFactory("RNProfileView", RNProfileViewFactory())
    }
}
