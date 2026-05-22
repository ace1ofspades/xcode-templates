//
//  UINavigationController+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 23.10.2024.
//

import SwiftUI

public extension UINavigationController {
    var lastNavigationController: UINavigationController {
        if let nav = presentedViewController as? UINavigationController {
            return nav.lastNavigationController
        }
        return self
    }
}

public extension UIViewController {
    var lastPresentedController: UIViewController {
        if let controller = presentedViewController {
            return controller.lastPresentedController
        }
        return self
    }
}

public extension UIViewController {
    var lastPresentingController: UIViewController {
        if let controller = presentingViewController {
            return controller.lastPresentingController
        }
        return self
    }
}
