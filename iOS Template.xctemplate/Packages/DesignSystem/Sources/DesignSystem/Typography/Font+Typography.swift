//
//  Font+Typography.swift
//
//
//  Created by Eren Bayrak on 2024-02-18.
//

import Foundation
import SwiftUI

extension Font {
    public static func inter(_ size: CGFloat) -> Font {
        return Font.custom("Inter", size: size)
    }
}

extension UIFont {
    public static func inter(_ size: CGFloat) -> UIFont {
        return UIFont(name: "Inter", size: size) ?? .systemFont(ofSize: size)
    }
}

extension Font {
    public static func registerFonts() {
        _ = Font.registerFont(bundle: .module, fontName: "Inter-VariableFont_opsz,wght", fontExtension: "ttf")
        _ = Font.registerFont(bundle: .module, fontName: "Inter-Italic-VariableFont_opsz,wght", fontExtension: "ttf")
    }

    static func registerFont(bundle: Bundle, fontName: String, fontExtension: String) -> Bool {
        guard let fontURL = bundle.url(forResource: fontName, withExtension: fontExtension) else {
            fatalError("Couldn't find font \(fontName)")
        }

        guard let fontDataProvider = CGDataProvider(url: fontURL as CFURL) else {
            fatalError("Couldn't load data from the font \(fontName)")
        }

        guard let font = CGFont(fontDataProvider) else {
            fatalError("Couldn't create font from data")
        }

        var error: Unmanaged<CFError>?
        let success = CTFontManagerRegisterGraphicsFont(font, &error)
        guard success else {
            print("Error registering font: maybe it was already registered.")
            return false
        }

        return true
    }
}
