import Foundation
import UIKit
import React

/// React Native Bridge Manager
/// Manages React Native runtime and bridge instance
/// Loads bundles from rn_modules/profile_module
class ReactNativeBridge {
    static let shared = ReactNativeBridge()
    
    private var bridge: RCTBridge?
    private var isInitialized = false
    
    private init() {}
    
    /// Initialize React Native bridge
    /// Loads bundle from rn_modules/profile_module
    /// 
    /// Bundle locations:
    /// - Development: Metro bundler at http://localhost:8081
    /// - Production: ProfileModule.bundle in app bundle
    func initialize() {
        guard !isInitialized else { return }
        
        let jsCodeLocation: URL
        #if DEBUG
        // Development: Connect to Metro bundler
        // Make sure Metro is running: cd rn_modules/profile_module && npm start
        jsCodeLocation = URL(string: "http://localhost:8081/index.bundle?platform=ios&dev=true")!
        #else
        // Production: Load from bundle file
        // Bundle should be built using: ./scripts/build_rn_bundle.sh
        if let bundlePath = Bundle.main.path(forResource: "ProfileModule", ofType: "bundle") {
            jsCodeLocation = URL(fileURLWithPath: bundlePath)
        } else if let bundleURL = Bundle.main.url(forResource: "ProfileModule", withExtension: "bundle") {
            jsCodeLocation = bundleURL
        } else {
            print("⚠️ ProfileModule.bundle not found. Falling back to Metro bundler.")
            // Fallback: Try Metro bundler (for development)
            jsCodeLocation = URL(string: "http://localhost:8081/index.bundle?platform=ios&dev=false")!
        }
        #endif
        bridge = RCTBridge(bundleURL: jsCodeLocation, moduleProvider: nil, launchOptions: nil)
        
        isInitialized = true
    }
    
    /// Get React Native bridge instance
    func getBridge() -> RCTBridge? {
        if !isInitialized {
            initialize()
        }
        return bridge
    }
    
    /// Create React Native root view
    /// Loads React Native module from rn_modules/profile_module
    /// 
    /// - Parameters:
    ///   - moduleName: Module name from app.json ("ProfileModule")
    ///   - props: Initial properties to pass to RN component
    /// - Returns: RCTRootView if RN is integrated, nil otherwise
    func createRootView(moduleName: String, props: [String: Any]?) -> RCTRootView? {
        // Module name must match app.json: "ProfileModule"
        guard let bridge = getBridge() else {
            print("⚠️ React Native bridge not initialized")
            return nil
        }
        
        let rootView = RCTRootView(
            bridge: bridge,
            moduleName: moduleName, // "ProfileModule"
            initialProperties: props
        )
        return rootView
    }
}

