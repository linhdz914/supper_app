import Flutter
import UIKit
import React

/// PlatformView Factory for React Native Profile View
public class RNProfileViewFactory: NSObject, FlutterPlatformViewFactory {
    public func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        return RNProfilePlatformView(frame: frame, viewId: viewId, arguments: args)
    }
    
    public func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
        return FlutterStandardMessageCodec.sharedInstance()
    }
}

/// PlatformView wrapper for React Native Profile View
class RNProfilePlatformView: NSObject, FlutterPlatformView {
    private var _view: UIView
    
    init(
        frame: CGRect,
        viewId: Int64,
        arguments args: Any?
    ) {
        _view = UIView(frame: frame)
        _view.backgroundColor = .systemBackground
        
        super.init()
        
        // Initialize view (React Native or fallback)
        setupView(frame: frame, arguments: args)
    }
    
    private func setupView(frame: CGRect, arguments args: Any?) {
        // Parse arguments
        let params = args as? [String: Any]
        let moduleName = params?["moduleName"] as? String ?? "ProfileModule"
        let props = params?["props"] as? [String: Any] ?? [:]
        
        // Try to create React Native view from rn_modules/profile_module
        // Module name: "ProfileModule" (from rn_modules/profile_module/app.json)
        // Bundle: Load from rn_modules/profile_module bundle
        if let rootView = ReactNativeBridge.shared.createRootView(
            moduleName: moduleName,
            props: props
        ) {
            rootView.frame = frame
            rootView.backgroundColor = .systemBackground
            _view.addSubview(rootView)
            return
        }
        
        // Fallback to native view
        setupFallbackView(frame: frame)
    }
    
    private func setupFallbackView(frame: CGRect) {
        // Fallback view displaying RN module content
        let containerView = UIView()
        containerView.backgroundColor = .systemBackground
        containerView.translatesAutoresizingMaskIntoConstraints = false
        _view.addSubview(containerView)
        
        let label = UILabel()
        label.text = "Profile - React Native - Sub Module"
        label.font = UIFont.boldSystemFont(ofSize: 24)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        
        containerView.addSubview(label)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: _view.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: _view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: _view.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: _view.bottomAnchor),
            
            label.centerXAnchor.constraint(equalTo: containerView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20)
        ])
    }
    
    func view() -> UIView {
        return _view
    }
}
