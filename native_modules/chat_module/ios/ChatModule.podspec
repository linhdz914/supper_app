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

  s.ios.deployment_target = '12.0'
  s.swift_version = '5.0'

  s.source_files = 'ChatModule/**/*.{h,m,swift}'
  s.public_header_files = 'ChatModule/**/*.h'
  
  s.frameworks = 'UIKit', 'Foundation'
end

