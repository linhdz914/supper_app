import Flutter
import UIKit
// Import ChatModule from native_modules
import ChatModule

/// PlatformView Factory for Native Chat View
/// Loads ChatView from native_modules/chat_module via CocoaPods
public class ChatViewFactory: NSObject, FlutterPlatformViewFactory {
    public func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        return ChatPlatformView(frame: frame, viewId: viewId, arguments: args)
    }
    
    public func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
        return FlutterStandardMessageCodec.sharedInstance()
    }
}

/// PlatformView wrapper for ChatView
/// Embeds ChatView from native_modules/chat_module
class ChatPlatformView: NSObject, FlutterPlatformView {
    private var _view: UIView
    
    init(
        frame: CGRect,
        viewId: Int64,
        arguments args: Any?
    ) {
        _view = UIView(frame: frame)
        _view.backgroundColor = .systemBackground
        
        // Load ChatView from native_modules/chat_module via ChatModule pod
        let chatView = ChatView(frame: frame)
        chatView.translatesAutoresizingMaskIntoConstraints = false
        _view.addSubview(chatView)
        
        NSLayoutConstraint.activate([
            chatView.topAnchor.constraint(equalTo: _view.topAnchor),
            chatView.leadingAnchor.constraint(equalTo: _view.leadingAnchor),
            chatView.trailingAnchor.constraint(equalTo: _view.trailingAnchor),
            chatView.bottomAnchor.constraint(equalTo: _view.bottomAnchor)
        ])
        
        super.init()
    }
    
    func view() -> UIView {
        return _view
    }
}
