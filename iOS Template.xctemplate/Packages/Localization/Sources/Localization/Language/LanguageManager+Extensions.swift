//
//  LanguageManager+Extensions.swift
//  Localization
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation

public extension LanguageManager {
    // Get all available languages in the app
    func getAvailableLanguages() -> [String] {
        // Get the path to the app bundle
        let bundlePath = Bundle.module.bundlePath

        // Get all .lproj directories
        let fileManager = FileManager.default
        let languageBundlePaths = try? fileManager.contentsOfDirectory(atPath: bundlePath).filter {
            $0.hasSuffix(".lproj")
        }

        // Extract language codes from bundle paths
        let availableLanguages = languageBundlePaths?.compactMap { bundleName -> String? in
            let components = bundleName.components(separatedBy: ".")
            guard components.count > 1, components[1] == "lproj" else { return nil }
            return components[0]
        } ?? []

        return availableLanguages
    }

    // Get language names from language codes
    var availableLanguages: [Language] {
        let locale = Locale(identifier: currentLanguage.code)
        let availableCodes = getAvailableLanguages()

        return availableCodes.compactMap { code in
            if let languageName = locale.localizedString(forLanguageCode: code) {
                return Language(code: code, name: languageName)
            }
            return nil
        }.sorted { $0.name < $1.name }
    }
}
