//
//  Bundle+Extensions.swift
//  Localization
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation

// Extension to handle language bundles
extension Bundle {
    static var languageBundle: Bundle?

    class func setLanguage(_ language: String) {
        let path = Bundle.module.path(forResource: language, ofType: "lproj")
        languageBundle = path != nil ? Bundle(path: path!) : nil
    }
}
