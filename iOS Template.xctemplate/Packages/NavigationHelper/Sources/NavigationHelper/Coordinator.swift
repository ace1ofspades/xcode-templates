//
//  File.swift
//
//
//  Created by Yusuf Tekin on 28.02.2024.
//

import netfox
import SwiftUI

/// Protocol defining the core functionality of a coordinator
public protocol Coordinator {
    // MARK: - Properties

    /// Patterns that match deeplink URLs this coordinator can handle
    /// - Returns: Array of supported deeplink patterns, nil if none supported
    static var patterns: [URLPattern]? { get }

    /// Main navigation controller used by this coordinator
    var navigationController: UINavigationController { get }

    // MARK: - Initialization

    /// Creates a coordinator instance to handle a specific deeplink
    /// - Parameters:
    ///   - url: The deeplink URL to process
    ///   - navigationController: Navigation controller for routing
    /// - Returns: Coordinator instance if URL can be handled, nil otherwise
    init?(with url: URL, navigationController: UINavigationController)

    // MARK: - Core Methods

    /// Begins the coordination flow
    func start()

    // MARK: - UI Presentation

    /// Presents a SwiftUI view as a popup
    /// - Parameters:
    ///   - content: The SwiftUI view to display
    ///   - on: View controller to present from
    func presentPopup<Content: View>(_ content: Content, on: UIViewController?)

    /// Presents a SwiftUI view as a popup
    /// - Parameters:
    ///   - content: The SwiftUI view to display
    ///   - on: View controller to present from
    static func presentPopup<Content: View>(_ content: Content, on: UIViewController)

    /// Presents a SwiftUI view as a bottom sheet
    /// - Parameters:
    ///   - content: The SwiftUI view to display
    ///   - detent: Preferred height of sheet
    func presentBottomSheet<Content: View>(_ content: Content, detent: UISheetPresentationController.Detent)

    /// Dismisses the currently presented view controller
    /// - Parameter completion: Called after dismiss completes
    func dismissPresented(completion: (() -> Void)?)

    /// Shows a toast message
    /// - Parameters:
    ///   - message: Text to display
    ///   - on: View controller to show toast on
    ///   - topInset: Optional top spacing
    ///   - status: Visual style of toast
    func showToast(message: String, on: UIViewController?, topInset: CGFloat?, status: ToastStatus)

    /// Shows a share sheet
    /// - Parameters:
    ///   - items: Content to share
    ///   - on: View controller to present from
    func share(items: [Any], on: UIViewController?)
}

/// Default implementation of Coordinator protocol
extension Coordinator {
    /// Default nil implementation for deeplink patterns
    public static var patterns: [URLPattern]? { nil }

    /// Default initializer that returns nil
    public init?(with url: URL, navigationController: UINavigationController) {
        return nil
    }

    /// Dismisses currently presented view controller
    /// - Parameter completion: Optional completion handler
    public func dismissPresented(completion: (() -> Void)? = nil) {
        navigationController.presentedViewController?.dismiss(animated: true, completion: completion)
    }

    /// Presents a SwiftUI view as popup
    /// - Parameters:
    ///   - content: SwiftUI view to display
    ///   - controller: Host view controller
    public func presentPopup<Content: View>(_ content: Content, on controller: UIViewController?) {
        let alert = PopupViewController(content: content)
        alert.modalPresentationStyle = .overFullScreen
        alert.modalTransitionStyle = .crossDissolve
        alert.hideKeyboardWhenTappedAround()

        let presenter = controller ?? navigationController.lastPresentedController
        presenter.present(alert, animated: true)
    }

    /// Static method to present popup
    /// - Parameters:
    ///   - content: SwiftUI view
    ///   - controller: Host controller
    public static func presentPopup<Content: View>(_ content: Content, on controller: UIViewController) {
        let alert = PopupViewController(content: content)
        alert.modalPresentationStyle = .overFullScreen
        alert.modalTransitionStyle = .crossDissolve
        alert.hideKeyboardWhenTappedAround()

        controller.present(alert, animated: true)
    }

    /// Shows toast notification
    /// - Parameters:
    ///   - message: Toast message
    ///   - on: Host controller
    ///   - topInset: Optional top spacing
    ///   - status: Toast status type (None, Warning, Success, Error)
    public func showToast(
        message: String,
        on: UIViewController? = nil,
        topInset: CGFloat? = nil,
        status: ToastStatus = .None
    ) {
        let banner = NotificationBanner(customView: BannerView(message: message, topInset: topInset, status: status))
        banner.bannerHeight = 200
        banner.show(
            queuePosition: .back,
            bannerPosition: .top,
            queue: .init(maxBannersOnScreenSimultaneously: 1),
            on: on ?? navigationController.presentedViewController ?? navigationController
        )
    }

    /// Presents bottom sheet
    /// - Parameters:
    ///   - content: SwiftUI view
    ///   - detent: Sheet height preference
    public func presentBottomSheet<Content: View>(
        _ content: Content,
        detent: UISheetPresentationController.Detent = .medium()
    ) {
        let alert = BaseHostingController(rootView: content)
        alert.modalPresentationStyle = .pageSheet
        alert.sheetPresentationController?.detents = [detent]
        navigationController.lastPresentedController.present(alert, animated: true)
    }

    /// Presents share sheet
    /// - Parameters:
    ///   - items: Items to share
    ///   - on: Host controller
    public func share(items: [Any], on: UIViewController? = nil) {
        let activityViewController = UIActivityViewController(activityItems: items, applicationActivities: nil)
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = UIApplication.shared.window?.rootViewController?.view
            popoverController.sourceRect = CGRect(x: UIScreen.main.bounds.width / 2, y: UIScreen.main.bounds.height / 2, width: 0, height: 0)
            popoverController.permittedArrowDirections = []
        }
        let vc = on ?? navigationController.lastPresentedController
        vc.present(activityViewController, animated: true, completion: nil)
    }
}
