//
//  UIView+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import SwiftUI

extension UIView {
    func allSubviews() -> [UIView] {
        var subs = subviews
        for subview in subviews {
            let rec = subview.allSubviews()
            subs.append(contentsOf: rec)
        }
        return subs
    }
}
