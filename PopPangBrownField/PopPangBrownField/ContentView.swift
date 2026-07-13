////
////  ContentView.swift
////  PopPangBrownField
////
////  Created by 김동현 on 7/10/26.
////
//
//import SwiftUI
//import UIKit
//import React
//import React_RCTAppDelegate
//import ReactAppDependencyProvider
//
//final class ReleaseReactNativeDelegate: RCTDefaultReactNativeFactoryDelegate {
//    override func sourceURL(for bridge: RCTBridge) -> URL? {
//        bundleURL()
//    }
//
//    override func bundleURL() -> URL? {
//        if let url = Bundle.main.url(
//            forResource: "main",
//            withExtension: "jsbundle",
//            subdirectory: "ReactNative"
//        ) {
//            return url
//        }
//
//        if let url = Bundle.main.url(
//            forResource: "main",
//            withExtension: "jsbundle"
//        ) {
//            return url
//        }
//
//        fatalError("main.jsbundle not found. Check target resources.")
//    }
//}
//
//final class ReactNativeHost {
//    static let shared = ReactNativeHost()
//
//    let delegate: ReleaseReactNativeDelegate
//    let factory: RCTReactNativeFactory
//
//    private init() {
//        let delegate = ReleaseReactNativeDelegate()
//        delegate.dependencyProvider = RCTAppDependencyProvider()
//
//        self.delegate = delegate
//        self.factory = RCTReactNativeFactory(delegate: delegate)
//    }
//
//    func makeViewController(
//        moduleName: String,
//        initialProperties: [String: Any]? = nil
//    ) -> UIViewController {
//        let viewController = delegate.createRootViewController()
//        let rootView = factory.rootViewFactory.view(
//            withModuleName: moduleName,
//            initialProperties: initialProperties
//        )
//        delegate.setRootView(rootView, toRootViewController: viewController)
//        return viewController
//    }
//}
//
//struct ReactNativeScreen: UIViewControllerRepresentable {
//    let moduleName: String
//    let initialProperties: [String: Any]?
//
//    func makeUIViewController(context: Context) -> UIViewController {
//        ReactNativeHost.shared.makeViewController(
//            moduleName: moduleName,
//            initialProperties: initialProperties
//        )
//    }
//
//    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
//}
//
//struct ContentView: View {
//    var body: some View {
//        ReactNativeScreen(
//            moduleName: "PopPangRNRoot",
//            initialProperties: [
//                "name": "PopPangBrownField"
//            ]
//        )
//        .ignoresSafeArea()
//    }
//}
//
//#Preview {
//    ContentView()
//}


//
//  ContentView.swift
//  PopPangBrownField
//
//  Created by 김동현 on 7/10/26.
//

import SwiftUI
import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider

// MARK: - React Native Delegate
final class ReactNativeDelegate: RCTDefaultReactNativeFactoryDelegate {

    override func sourceURL(for bridge: RCTBridge) -> URL? {
        bundleURL()
    }

    override func bundleURL() -> URL? {
#if DEBUG
        // Metro에서 index.js 번들을 가져온다.
        RCTBundleURLProvider.sharedSettings()
            .jsBundleURL(forBundleRoot: "index")
#else
        // Release 빌드에서는 앱에 포함된 main.jsbundle을 사용한다.
        if let url = Bundle.main.url(
            forResource: "main",
            withExtension: "jsbundle",
            subdirectory: "ReactNative"
        ) {
            return url
        }

        // ReactNative 하위 폴더 없이 Copy Bundle Resources에
        // 직접 추가한 경우를 위한 fallback이다.
        if let url = Bundle.main.url(
            forResource: "main",
            withExtension: "jsbundle"
        ) {
            return url
        }

        fatalError(
            """
            main.jsbundle not found.
            Check Build Phases > Copy Bundle Resources.
            """
        )
#endif
    }
}

// MARK: - React Native ViewController
final class ReactViewController: UIViewController {

    private let moduleName: String
    private let initialProperties: [String: Any]?

    // React Native 화면이 살아 있는 동안 유지되어야 한다.
    private var reactNativeFactory: RCTReactNativeFactory?
    private var reactNativeFactoryDelegate: RCTReactNativeFactoryDelegate?

    init(
        moduleName: String,
        initialProperties: [String: Any]? = nil
    ) {
        self.moduleName = moduleName
        self.initialProperties = initialProperties

        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        let delegate = ReactNativeDelegate()
        delegate.dependencyProvider = RCTAppDependencyProvider()

        let factory = RCTReactNativeFactory(delegate: delegate)

        reactNativeFactoryDelegate = delegate
        reactNativeFactory = factory

        view = factory.rootViewFactory.view(
            withModuleName: moduleName,
            initialProperties: initialProperties
        )
    }
}

// MARK: - SwiftUI Wrapper
struct ReactNativeScreen: UIViewControllerRepresentable {

    let moduleName: String
    let initialProperties: [String: Any]?

    init(
        moduleName: String,
        initialProperties: [String: Any]? = nil
    ) {
        self.moduleName = moduleName
        self.initialProperties = initialProperties
    }

    func makeUIViewController(context: Context) -> ReactViewController {
        ReactViewController(
            moduleName: moduleName,
            initialProperties: initialProperties
        )
    }

    func updateUIViewController(
        _ uiViewController: ReactViewController,
        context: Context
    ) {
        // SwiftUI 상태 변경에 따라 RN props를 갱신하려면 여기서 처리한다.
    }
}

// MARK: - SwiftUI Screen
struct ContentView: View {

    var body: some View {
//        ReactNativeScreen(
        
//            moduleName: "PopPangRNRoot",
//            initialProperties: [
//                "feature": "admin",
//                "userUuid": "test-user-uuid-1234"
//            ]
//        )
        ReactNativeScreen(
            moduleName: "PopPangRNRoot",
            initialProperties: [
                "feature": "request-management",
                "userUuid": "4c3b9a55-f4ee-42cc-9bd2-82a5c811db13"
            ]
        )
//        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
