//
//  DeeplinkLanguage.swift
//  Navigator
//
//  Created by Yusuf Tekin on 3.10.2024.
//

import Foundation

/// Language options for deeplinks
public enum URLLanguage {
    /// Turkish language
    case tr
    /// English language
    case en

    /// Current device language
    public static var current: URLLanguage {
        switch Locale.preferredLanguages.first {
        case "tr": return .tr
        default: return .en
        }
    }

    public static func getLanguage(for code: String?) -> URLLanguage {
        switch code {
        case "tr": return .tr
        default: return .en
        }
    }
}
