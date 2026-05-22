//
//  BaseHostingWithHiddenNavController.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import netfox
import SwiftUI

/// Base hosting controller with hidden navigation bar and optional swipe gesture
open class BaseHostingWithHiddenNavController<Content: View>: BaseHostingController<Content> {
    /// Flag for enabling swipe back gesture
    var swipeGesture: Bool = false

    /// Initializes controller with swipe gesture option and root view
    public init(swipeGesture: Bool = false, rootView: Content) {
        self.swipeGesture = swipeGesture
        super.init(rootView: rootView)
    }

    /// Required initializer for NSCoder
    @MainActor public dynamic required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    /// Configures swipe gesture when view appears
    override public func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if swipeGesture {
            navigationController?.interactivePopGestureRecognizer?.delegate = nil
        }
    }

    /// Resets swipe gesture when view disappears
    override public func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if swipeGesture {
            navigationController?.interactivePopGestureRecognizer?.delegate = nil
        }
    }

    /// Hides navigation bar when view appears
    override public func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
        navigationItem.hidesBackButton = true
    }

    /// Shows navigation bar when view disappears
    override public func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
}
