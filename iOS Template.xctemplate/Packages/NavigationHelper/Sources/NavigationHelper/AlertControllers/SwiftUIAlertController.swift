//
//  SwiftUIAlertController.swift
//  NavigationHelper
//
//  Created by Yusuf Tekin on 15.03.2025.
//

import SwiftUI
import UIKit

/// SwiftUI view'larını UIKit AlertController içinde göstermeye olanak sağlayan sınıf
public class SwiftUIAlertController {
    private var alertController: UIAlertController
    private var hostingController: UIHostingController<AnyView>?

    /// CustomSwiftUIAlertController'ın ana constructor'ı
    /// - Parameters:
    ///   - title: Alert başlığı (opsiyonel)
    ///   - message: Alert mesajı (opsiyonel)
    ///   - preferredStyle: Alert stili (.alert veya .actionSheet)
    public init(
        title: String? = nil,
        message: String? = nil,
        preferredStyle: UIAlertController.Style = .alert
    ) {
        alertController = UIAlertController(
            title: title,
            message: (title == nil && message == nil) ? "" : message,
            preferredStyle: preferredStyle
        )
    }

    /// Alert'e SwiftUI view ekler ve diğer tüm içeriği kaldırır
    /// - Parameters:
    ///   - content: Eklenecek SwiftUI view
    ///   - width: View'ın genişliği
    ///   - height: View'ın yüksekliği
    public func setSwiftUIContent<Content: View>(
        content: Content,
        width: CGFloat? = nil,
        height: CGFloat = 200
    ) {
        alertController.message = "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\\n\n"
        // SwiftUI view'ını UIHostingController içine koy
        let hostingController = UIHostingController(rootView: AnyView(content))
        self.hostingController = hostingController

        // Arka planı şeffaf yap
        hostingController.view.backgroundColor = .clear

        // View boyutunu ayarla
        let targetWidth = width ?? alertController.view.bounds.width - 20

        // Boyutları sınırlandır
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        hostingController.view.widthAnchor.constraint(equalToConstant: targetWidth).isActive = true
        hostingController.view.heightAnchor.constraint(equalToConstant: height).isActive = true

        // UIAlertController'a height constraint ekle
        alertController.preferredContentSize = CGSize(width: targetWidth, height: height)

        // SwiftUI view'ını AlertController'a ekle
        guard let alertView = alertController.view else { return }
        alertView.subviews.forEach { $0.isHidden = true; $0.isUserInteractionEnabled = false }

        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        alertView.addSubview(hostingController.view)

        // SwiftUI view'ını tam alertin içine yerleştir
        NSLayoutConstraint.activate([
            hostingController.view.centerYAnchor.constraint(equalTo: alertView.centerYAnchor, constant: 0),
            hostingController.view.centerXAnchor.constraint(equalTo: alertView.centerXAnchor, constant: 0),
            hostingController.view.leadingAnchor.constraint(equalTo: alertView.leadingAnchor, constant: 0),
            hostingController.view.trailingAnchor.constraint(equalTo: alertView.trailingAnchor, constant: 0),
        ])
    }

    /// Alert'e bir action buton ekler
    /// - Parameters:
    ///   - title: Buton başlığı
    ///   - style: Buton stili (.default, .cancel, .destructive)
    ///   - handler: Butona tıklandığında çalışacak handler
    /// - Returns: Eklenen UIAlertAction
    @discardableResult
    public func addAction(
        title: String,
        style: UIAlertAction.Style = .default,
        handler: ((UIAlertAction) -> Void)? = nil
    ) -> UIAlertAction {
        let action = UIAlertAction(title: title, style: style, handler: handler)
        alertController.addAction(action)
        return action
    }

    /// Alert'i gösterir
    /// - Parameters:
    ///   - viewController: Alert'in gösterileceği ViewController
    ///   - animated: Animasyonlu gösterim
    ///   - completion: Tamamlandığında çalışacak handler
    public func show(
        in viewController: UIViewController,
        animated: Bool = true,
        completion: (() -> Void)? = nil
    ) {
        viewController.present(alertController, animated: animated, completion: completion)
    }

    /// Alert'i kapatır
    /// - Parameters:
    ///   - animated: Animasyonlu kapanış
    ///   - completion: Kapandığında çalışacak handler
    public func dismiss(animated: Bool = true, completion: (() -> Void)? = nil) {
        alertController.dismiss(animated: animated, completion: completion)
    }
}
