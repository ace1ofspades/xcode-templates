//
//  PopupViewController.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import netfox
import SwiftUI

/// View controller for presenting SwiftUI content as a popup
public class PopupViewController<Content: View>: BaseHostingController<Content> {
    /// Creates popup with SwiftUI content
    public init(content: Content) {
        super.init(rootView: content)
    }

    /// Required initializer for NSCoder
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    /// Sets up semi-transparent background
    override public func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemGray2.withAlphaComponent(0.3)
    }
}
