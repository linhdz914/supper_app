package com.example.host_app

import android.content.Context
import android.view.View
import android.widget.LinearLayout
import android.widget.TextView
import android.view.Gravity
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
// Note: React Native imports will be added when RN is integrated
// import com.facebook.react.ReactRootView
// import com.facebook.react.ReactInstanceManager

/// PlatformView Factory for React Native Profile View (Android)
class RNProfileViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val params = args as? Map<*, *>
        return RNProfilePlatformView(context, params)
    }
}

/// PlatformView wrapper for React Native Profile View
class RNProfilePlatformView(
    private val context: Context,
    private val params: Map<*, *>?
) : PlatformView {
    
    private val containerView: LinearLayout
    
    init {
        // Create container view
        containerView = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.MATCH_PARENT
            )
            setBackgroundColor(android.graphics.Color.WHITE)
            
            // Parse arguments
            val moduleName = params?.get("moduleName") as? String ?: "ProfileModule"
            val props = params?.get("props") as? Map<*, *> ?: emptyMap<Any, Any>()
            
            // Try to create React Native root view
            // Module name: "ProfileModule" (from rn_modules/profile_module/app.json)
            val rnRootView = ReactNativeBridge.createRootView(
                context,
                moduleName,
                props as? Map<String, Any>
            )
            
            if (rnRootView is View) {
                addView(rnRootView)
                return
            }
            
            // For now, show fallback view
            val titleText = TextView(context).apply {
                text = "Profile - React Native - Sub Module"
                textSize = 24f
                gravity = Gravity.CENTER
                setTextColor(android.graphics.Color.BLACK)
                layoutParams = LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply {
                    setMargins(40, 0, 40, 0)
                }
            }
            
            addView(titleText)
        }
    }
    
    override fun getView(): View {
        return containerView
    }
    
    override fun dispose() {
        // Cleanup React Native view if needed
        // reactRootView?.unmountReactApplication()
    }
}

