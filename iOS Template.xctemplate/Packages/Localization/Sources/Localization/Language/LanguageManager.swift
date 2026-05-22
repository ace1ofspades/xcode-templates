//
//  LanguageManager.swift
//  Localization
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation
import UIKit

public class LanguageManager {
    public static let shared = LanguageManager()

    private static let LANGUAGE_KEY = "AppLanguage"

    // Get current language
    public var currentLanguage: Language {
        let code = UserDefaults.standard.string(forKey: Self.LANGUAGE_KEY) ?? Locale.current.languageCode ?? "en"
        let name = Locale.current.localizedString(forLanguageCode: code) ?? "English"
        return Language(code: code, name: name)
    }

    // Change language
    public func setLanguage(languageCode: String) {
        // Save selected language to UserDefaults
        UserDefaults.standard.set(languageCode, forKey: Self.LANGUAGE_KEY)
        UserDefaults.standard.synchronize()

        // Update the app's language
        Bundle.setLanguage(languageCode)

        // Post notification to update UI
        NotificationCenter.default.post(name: Notification.Name(Self.LANGUAGE_KEY), object: nil)
    }

    // Config language
    public func configure() {
        if let savedLanguage = UserDefaults.standard.string(forKey: Self.LANGUAGE_KEY) {
            LanguageManager.shared.setLanguage(languageCode: savedLanguage)
        }
    }
}
