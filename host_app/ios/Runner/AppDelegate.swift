import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    // Initialize React Native bridge
    ReactNativeBridge.shared.initialize()
    
    // Register PlatformView Factories
    if let controller = window?.rootViewController as? FlutterViewController {
      let registrar = self.registrar(forPlugin: "NativeViewsPlugin")
      
      // Register ChatView PlatformView Factory
      let chatViewFactory = ChatViewFactory()
      registrar?.register(
        chatViewFactory,
        withId: "ChatView"
      )
      
      // Register RNProfileView PlatformView Factory
      let rnProfileViewFactory = RNProfileViewFactory()
      registrar?.register(
        rnProfileViewFactory,
        withId: "RNProfileView"
      )
    }
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
