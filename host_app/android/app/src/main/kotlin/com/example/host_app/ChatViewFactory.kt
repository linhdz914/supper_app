package com.example.host_app

import android.content.Context
import android.view.View
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory
// Import ChatView from native_modules/chat_module
import com.superapp.chatmodule.ChatView

/// PlatformView Factory for Native Chat View (Android)
/// Loads ChatView from native_modules/chat_module
class ChatViewFactory : PlatformViewFactory(StandardMessageCodec.INSTANCE) {
    
    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        val params = args as? Map<*, *>
        return ChatPlatformView(context, params)
    }
}

/// PlatformView wrapper for ChatView
/// Embeds ChatView from native_modules/chat_module
class ChatPlatformView(
    private val context: Context,
    private val params: Map<*, *>?
) : PlatformView {
    
    // Load ChatView from native_modules/chat_module
    // ChatView.kt is from native_modules/chat_module/android/ChatModule/src/main/java/com/superapp/chatmodule/ChatView.kt
    private val chatView: ChatView = ChatView(context)
    
    override fun getView(): View {
        return chatView
    }
    
    override fun dispose() {
        // Cleanup if needed
    }
}

