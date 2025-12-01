package com.superapp.chatmodule

import android.content.Context
import android.content.Intent

/**
 * Chat Module - Native Android Sub Module
 * Main entry point for Chat module
 */
object ChatModule {
    
    /**
     * Create Intent to launch Chat Activity
     */
    fun createChatIntent(context: Context): Intent {
        return Intent(context, ChatActivity::class.java)
    }
    
    /**
     * Get Chat View instance
     */
    fun createChatView(context: Context): ChatView {
        return ChatView(context)
    }
}

