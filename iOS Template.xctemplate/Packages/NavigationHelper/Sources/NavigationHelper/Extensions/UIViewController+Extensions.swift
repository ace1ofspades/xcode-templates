//
//  UIViewController+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import SwiftUI

public extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}

public extension UIViewController {
    func setupTitleView<Content: View>(_ view: Content, padding: CGFloat = 0) {
        let hostingController = UIHostingController(rootView: view)
        hostingController.view.backgroundColor = .clear

        let targetWidth = navigationController?.navigationBar.frame.width ?? UIScreen.main.bounds.width // Güvenli bir değer
        hostingController.view.widthAnchor.constraint(equalToConstant: targetWidth - (padding * 2)).isActive = true

        hostingController.view.sizeToFit()

        makeNavigationBarTransparent()
        navigationItem.titleView = hostingController.view
    }

    func addRightBarButtonItem<Content: View>(_ button: Content, padding: CGFloat = 0) {
        let hostingController = UIHostingController(rootView: button)
        hostingController.view.backgroundColor = .clear

        var preferredSize = hostingController.sizeThatFits(in: UIView.layoutFittingCompressedSize)
        preferredSize.width += padding
        hostingController.view.frame = CGRect(origin: .zero, size: preferredSize)
        let barButtonItem = UIBarButtonItem(customView: hostingController.view)

        if navigationItem.rightBarButtonItems == nil {
            navigationItem.rightBarButtonItems = []
        }
        navigationItem.rightBarButtonItems?.append(barButtonItem)
    }

    func makeNavigationBarTransparent() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundColor = .clear
        appearance.shadowColor = .clear

        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
        navigationController?.navigationBar.compactAppearance = appearance

        navigationController?.navigationBar.isTranslucent = true
    }
}
