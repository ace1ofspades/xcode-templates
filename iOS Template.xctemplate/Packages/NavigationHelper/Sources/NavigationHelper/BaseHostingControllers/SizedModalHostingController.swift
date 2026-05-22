//
//  SizedModalHostingController.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import SwiftUI

/// Hosting controller for modals with customizable size and appearance
public class SizedModalHostingController<Content: View>: BaseHostingController<Content> {
    /// Configures sheet presentation properties
    override public func viewDidLoad() {
        super.viewDidLoad()
        guard let presentationController = presentationController as? UISheetPresentationController else { return }
        presentationController.detents = [.medium(), .large()]
        presentationController.prefersGrabberVisible = true
        presentationController.preferredCornerRadius = 24
    }
}
