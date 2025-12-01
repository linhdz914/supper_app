Pod::Spec.new do |s|
  s.name             = 'ChatModule'
  s.version          = '1.0.0'
  s.summary          = 'Chat Module - Native iOS Sub Module'
  s.description      = <<-DESC
Native iOS module for Chat functionality, designed to be integrated into Flutter Super App.
                       DESC

  s.homepage         = 'https://github.com/your-org/chat-module'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Your Name' => 'your.email@example.com' }
  s.source           = { :git => 'https://github.com/your-org/chat-module.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_version = '5.0'

  s.module_name = 'ChatModule'
  
  s.source_files = 'ChatModule/**/*.{h,m,swift}'
  s.public_header_files = 'ChatModule/**/*.h'
  # Exclude unused Objective-C files if not needed
  # s.exclude_files = 'ChatModule/ChatModule.m'
  
  # Enable Swift/Objective-C interoperability
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'SWIFT_OBJC_INTERFACE_HEADER_NAME' => 'ChatModule-Swift.h'
  }
  
  s.frameworks = 'UIKit', 'Foundation'
end

