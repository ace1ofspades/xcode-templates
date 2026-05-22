//
//  Coordinator+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import SwiftUI

public extension Coordinator {
    /// Navigates to URL pattern without parameters
    /// - Parameter pattern: URL pattern to navigate to
    func navigate(to pattern: URLPattern) {
        navigate(to: pattern, path: [:], query: [:])
    }

    /// Navigates to URL pattern with path parameters
    /// - Parameters:
    ///   - pattern: URL pattern to navigate to
    ///   - path: Dictionary of path parameters
    func navigate(to pattern: URLPattern, path: [String: String]) {
        navigate(to: pattern, path: path, query: [:])
    }

    /// Navigates to URL pattern with query parameters
    /// - Parameters:
    ///   - pattern: URL pattern to navigate to
    ///   - query: Dictionary of query parameters
    func navigate(to pattern: URLPattern, query: [String: Any]) {
        navigate(to: pattern, path: [:], query: query)
    }

    /// Navigates to URL pattern with both path and query parameters
    /// - Parameters:
    ///   - pattern: URL pattern to navigate to
    ///   - path: Dictionary of path parameters
    ///   - query: Dictionary of query parameters
    func navigate(to pattern: URLPattern, path: [String: String], query: [String: Any]) {
        var urlComponents = URLComponents()
        urlComponents.scheme = "example"
        urlComponents.path = URLPathDecoder(pattern.pattern).path(with: path)
        urlComponents.queryItems = query.map { URLQueryItem($0.key, value: $0.value) }

        guard let url = urlComponents.url else { return }
        UIApplication.shared.open(url)
    }
}

public extension Coordinator {
    /// Shows a loader alert with optional title, message, and button
    /// - Parameters:
    ///   - title: Title of the alert
    ///   - message: Message to display in the alert
    ///   - buttonTitle: Title for the action button
    ///   - buttonHandler: Closure to be executed when button is tapped
    func showLoader(
        title: String? = nil,
        message: String? = nil,
        buttonTitle: String? = nil,
        buttonHandler: (() -> Void)? = nil
    ) {
        let actionButton = UIAlertAction(
            title: buttonTitle,
            style: .default
        ) { _ in
            buttonHandler?()
        }

        LoaderAlertController.shared.show(
            title: title,
            message: message,
            actionButton: actionButton,
            navigationController.visibleViewController ?? navigationController
        )
    }

    /// Updates the loader alert with new title, message, and button title
    /// - Parameters:
    ///   - title: New title for the alert
    ///   - message: New message for the alert
    ///   - buttonTitle: New title for the button
    func updateLoader(
        title: String? = nil,
        message: String? = nil,
        buttonTitle: String? = nil
    ) {
        LoaderAlertController.shared.updateAndEnableButton(
            newTitle: title,
            newMessage: message,
            newButtonTitle: buttonTitle
        )
    }

    /// Dismiss the loader alert
    func dismissLoader(animated: Bool, completion: (() -> Void)? = nil) {
        LoaderAlertController.shared.dismiss(animated: animated, completion: completion)
    }
}

public extension Coordinator {
    /// Shows a simple alert with one button
    /// - Parameters:
    ///   - title: Title of the alert
    ///   - message: Message to display in the alert
    ///   - okButtonTitle: Title for the OK button
    ///   - completion: Closure to be executed when button is tapped
    func showAlert(
        title: String?,
        message: String?,
        okButtonTitle: String = "OK",
        completion: ((UIAlertAction) -> Void)? = nil
    ) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let continueAction = UIAlertAction(title: okButtonTitle, style: .default, handler: completion)
        alert.addAction(continueAction)

        (navigationController.visibleViewController ?? navigationController).present(alert, animated: true)
    }

    /// Shows a confirmation alert with OK and Cancel buttons, returns user selection
    /// - Parameters:
    ///   - title: Title of the alert
    ///   - message: Message to display in the alert
    ///   - okButtonTitle: Title for the OK button
    /// - Returns: Boolean indicating whether the user selected OK (true) or Cancel (false)
    @MainActor
    func showConfirmAlert(
        title: String?,
        message: String?,
        okButtonTitle: String = "OK"
    ) async throws -> Bool {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)

        return await withCheckedContinuation { continuation in
            let cancelButton = UIAlertAction(title: "Cancel", style: .destructive) { _ in
                continuation.resume(returning: false)
            }
            let okButton = UIAlertAction(title: okButtonTitle, style: .default) { _ in
                continuation.resume(returning: true)
            }
            alert.addAction(cancelButton)
            alert.addAction(okButton)
            (navigationController.visibleViewController ?? navigationController).present(alert, animated: true)
        }
    }
}
