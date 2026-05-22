//
//  UIApplication+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import SwiftUI

public extension UIApplication {
    var window: UIWindow? {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene else { return nil }
        let windows = windowScene.windows
        return windows.first
    }
}

extension UIApplication {
    var key: UIWindow? {
        connectedScenes
            .map({ $0 as? UIWindowScene })
            .compactMap({ $0 })
            .first?
            .windows
            .filter({ $0.isKeyWindow })
            .first
    }
}
