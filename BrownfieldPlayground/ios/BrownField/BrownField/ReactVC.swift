//
//  ReactVC.swift
//  BrownField
//
//  Created by 김동현 on 7/9/26.
//

import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import SwiftUI

class ReactViewController: UIViewController {
    var reactNativeFactory: RCTReactNativeFactory?
    var reactNativeFactoryDelegate: RCTReactNativeFactoryDelegate?

  override func viewDidLoad() {
    super.viewDidLoad()
    reactNativeFactoryDelegate = ReactNativeDelegate()
    reactNativeFactoryDelegate!.dependencyProvider = RCTAppDependencyProvider()
    reactNativeFactory = RCTReactNativeFactory(delegate: reactNativeFactoryDelegate!)
    view = reactNativeFactory!.rootViewFactory.view(withModuleName: "HelloWorld")

  }
}

class ReactNativeDelegate: RCTDefaultReactNativeFactoryDelegate {
    override func sourceURL(for bridge: RCTBridge) -> URL? {
      self.bundleURL()
    }

    override func bundleURL() -> URL? {
      #if DEBUG
      RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
      #else
      Bundle.main.url(forResource: "main", withExtension: "jsbundle")
      #endif
    }

}

struct ReactNativeScreen: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ReactViewController {
        ReactViewController()
    }

    func updateUIViewController(
        _ uiViewController: ReactViewController,
        context: Context
    ) {}
}
