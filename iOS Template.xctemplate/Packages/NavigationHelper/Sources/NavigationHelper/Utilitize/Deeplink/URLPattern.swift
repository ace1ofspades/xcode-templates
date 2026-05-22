//
//  DeeplinkPage.swift
//  Navigator
//
//  Created by Yusuf Tekin on 3.10.2024.
//

import Foundation

/// Protocol defining deeplink handling capabilities
public protocol URLPattern {
    /// English pattern for deeplink
    var enPattern: String { get }

    /// Turkish pattern for deeplink
    var trPattern: String { get }

    /// Additional patterns for deeplink
    var others: [String] { get }

    /// Checks if URL matches deeplink patterns
    func canHandle(url: URL) -> Bool
}

/// Default implementation for Deeplink protocol
extension URLPattern {
    /// Current language pattern
    public var pattern: String {
        getPattern()
    }

    /// All available patterns
    public var patterns: [String] {
        [enPattern, trPattern] + others
    }

    /// Gets pattern for specific language
    /// - Parameter language: Target language
    public func getPattern(for language: URLLanguage = .current) -> String {
        if language == .tr { return trPattern }
        return enPattern
    }

    /// Checks if URL matches any pattern
    public func canHandle(url: URL) -> Bool {
        matches(url: url) != nil
    }
}

extension URLPattern {
    /// Matches URL against available patterns and extracts parameters
    /// - Parameter url: URL to match against patterns
    /// - Returns: Dictionary of extracted parameters if match found, nil otherwise
    private func matches(url: URL) -> [String: String]? {
        for pattern in patterns {
            let parser = URLParser.build(pattern: pattern)
            if let params = parser.parse(url: url) {
                return params
            }
        }
        return nil
    }
}
