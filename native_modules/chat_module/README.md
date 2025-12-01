# Chat Module - Native (iOS/Android)

Chat module được xây dựng bằng native code (iOS Swift/Objective-C và Android Kotlin), tích hợp vào Flutter Super App như một sub module.

## Cấu trúc

```
chat_module/
├── ios/                    # iOS native code
│   ├── ChatModule/
│   │   ├── ChatViewController.swift
│   │   ├── ChatView.swift
│   │   └── ChatModule.h
│   └── ChatModule.podspec
├── android/                # Android native code
│   ├── ChatModule/
│   │   ├── ChatActivity.kt
│   │   ├── ChatView.kt
│   │   └── ChatModule.kt
│   └── build.gradle
└── README.md
```

## Tích hợp vào Flutter

Module này được tích hợp vào Flutter host app thông qua native bridge.

Xem hướng dẫn tích hợp trong `../../native_bridges/README.md`

