package com.superapp.chatmodule

import android.content.Context
import android.view.Gravity
import android.widget.LinearLayout
import android.widget.TextView

/**
 * Chat View - Native Android Sub Module
 */
class ChatView(context: Context) : LinearLayout(context) {
    
    private val titleText: TextView
    
    init {
        orientation = VERTICAL
        gravity = Gravity.CENTER
        layoutParams = LayoutParams(
            LayoutParams.MATCH_PARENT,
            LayoutParams.MATCH_PARENT
        )
        setBackgroundColor(android.graphics.Color.WHITE)
        
        titleText = TextView(context).apply {
            text = "Native - Chat - Sub Module"
            textSize = 24f
            gravity = Gravity.CENTER
            setTextColor(android.graphics.Color.BLACK)
            layoutParams = LayoutParams(
                LayoutParams.WRAP_CONTENT,
                LayoutParams.WRAP_CONTENT
            ).apply {
                setMargins(40, 0, 40, 0)
            }
        }
        
        addView(titleText)
    }
}

