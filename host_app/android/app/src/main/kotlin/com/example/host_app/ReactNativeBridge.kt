package com.example.host_app

import android.app.Application
import android.content.Context
// React Native imports - uncomment when RN dependencies are added
// Step 1: Add RN dependencies to build.gradle.kts (see REACT_NATIVE_SETUP.md)
// Step 2: Sync Gradle
// Step 3: Uncomment imports below
// import com.facebook.react.ReactApplication
// import com.facebook.react.ReactInstanceManager
// import com.facebook.react.ReactNativeHost
// import com.facebook.react.ReactPackage
// import com.facebook.react.ReactRootView
// import com.facebook.react.defaults.DefaultNewArchitectureEntryPoint.load
// import com.facebook.react.defaults.DefaultReactInstanceManagerFactory
// import com.facebook.react.defaults.DefaultReactNativeHost

/**
 * React Native Bridge Manager
 * Manages React Native runtime and bridge instance
 * Loads bundles from rn_modules/profile_module
 */
object ReactNativeBridge {
    private var reactNativeHost: ReactNativeHost? = null
    private var isInitialized = false
    
    /**
     * Initialize React Native bridge
     * 
     * Bundle locations:
     * - Development: Metro bundler at http://localhost:8081
     * - Production: ProfileModule.bundle in assets
     */
    fun initialize(context: Context) {
        if (isInitialized) return
        
        // TODO: Uncomment when React Native dependencies are added
        // Step 1: Add RN dependencies to build.gradle.kts (see REACT_NATIVE_SETUP.md)
        // Step 2: Sync Gradle
        // Step 3: Uncomment code below
        
        // if (context.applicationContext is ReactApplication) {
        //     val app = context.applicationContext as ReactApplication
        //     reactNativeHost = app.reactNativeHost
        //     isInitialized = true
        // }
        
        isInitialized = true
    }
    
    /**
     * Get React Native instance manager
     * 
     * @return ReactInstanceManager if RN is integrated, null otherwise
     */
    fun getReactInstanceManager(context: Context): ReactInstanceManager? {
        // TODO: Uncomment when RN is integrated
        // if (!isInitialized) {
        //     initialize(context)
        // }
        // return reactNativeHost?.reactInstanceManager
        return null
    }
    
    /**
     * Create React Native root view
     * Loads React Native module from rn_modules/profile_module
     * 
     * @param moduleName Module name from app.json ("ProfileModule")
     * @param props Initial properties to pass to RN component
     * @return ReactRootView if RN is integrated, null otherwise
     */
    fun createRootView(
        context: Context,
        moduleName: String,
        props: Map<String, Any>?
    ): Any? {
        // TODO: Uncomment when RN is integrated
        // Module name must match app.json: "ProfileModule"
        // val reactInstanceManager = getReactInstanceManager(context) ?: return null
        // 
        // return ReactRootView(context).apply {
        //     startReactApplication(
        //         reactInstanceManager,
        //         moduleName, // "ProfileModule"
        //         props
        //     )
        // }
        return null
    }
}

