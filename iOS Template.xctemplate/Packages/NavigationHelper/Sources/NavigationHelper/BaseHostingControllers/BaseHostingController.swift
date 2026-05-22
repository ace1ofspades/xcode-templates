//
//  BaseHostingController.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import AppConfiguration
import netfox
import SwiftUI

/// Base hosting controller for SwiftUI views in UIKit environment
open class BaseHostingController<Content: View>: UIHostingController<Content> {
    /// Called when view is about to appear on screen
    override public func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }

    /// Called when view controller is about to be added to parent
    /// Configures navigation back button style
    override public func willMove(toParent parent: UIViewController?) {
        super.willMove(toParent: parent)
        navigationItem.backButtonDisplayMode = .minimal
    }

    /// Handles device motion events
    /// Shows network debugger on shake in development mode
    override public func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if AppConfiguration.shared.isDevelopmentMode {
            if motion == .motionShake {
                NFX.sharedInstance().show()
            }
        }
    }
}
