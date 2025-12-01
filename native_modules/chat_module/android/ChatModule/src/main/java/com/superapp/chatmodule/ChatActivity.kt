package com.superapp.chatmodule

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity

/**
 * Chat Activity - Native Android Sub Module
 */
class ChatActivity : AppCompatActivity() {
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(ChatView(this))
    }
}

