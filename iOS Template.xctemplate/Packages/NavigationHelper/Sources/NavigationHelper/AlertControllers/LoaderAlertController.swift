//
//  LoaderAlertController.swift
//  NavigationHelper
//
//  Created by Yusuf Tekin on 15.03.2025.
//

import UIKit

public class LoaderAlertController {
    private var alertController: UIAlertController?
    private var actionButton: UIAlertAction?

    public static var shared = LoaderAlertController()

    public func show(
        title: String?,
        message: String?,
        actionButton: UIAlertAction,
        _ controller: UIViewController
    ) {
        alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        self.actionButton = actionButton
        self.actionButton?.isEnabled = false
        alertController?.addAction(self.actionButton!)

        guard alertController?.isBeingPresented == false else { return }

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            controller.present(alertController!, animated: true)
        }
    }

    // Loader'ı durdur, mesajı güncelle ve butonu etkinleştir
    public func updateAndEnableButton(
        newTitle: String?,
        newMessage: String?,
        newButtonTitle: String?,
        completion: (() -> Void)? = nil
    ) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }

            // Mesajı güncelle
            alertController?.title = newTitle
            alertController?.message = newMessage

            // Buton başlığını güncelle
            actionButton?.setValue(newButtonTitle, forKey: "title")

            // Butonu etkinleştir
            actionButton?.isEnabled = true

            // Completion handler'ı çağır (eğer varsa)
            completion?()
        }
    }

    // Alert'i kapat
    public func dismiss(animated: Bool = true, completion: (() -> Void)? = nil) {
        alertController?.dismiss(animated: animated, completion: completion)
    }
}
