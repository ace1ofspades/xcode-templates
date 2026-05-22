//
//  URLParser.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import Foundation

/// URL parsing utility for handling deeplink patterns
struct URLParser {
    /// Components that make up the URL pattern
    let components: [PatternComponent]

    /// Types of pattern components
    enum PatternComponent {
        /// Fixed string in URL path
        case constant(String)
        /// Variable parameter in URL path
        case parameter(String)
    }

    /// Parses URL into parameter dictionary based on pattern
    /// - Parameter url: URL to parse
    /// - Returns: Dictionary of parameter names and values if URL matches pattern, nil otherwise
    func parse(url: URL) -> [String: String]? {
        let urlParts = url.pathComponents.filter { $0 != "/" }
        var parameters: [String: String] = [:]

        guard components.count == urlParts.count else { return nil }

        for (index, component) in components.enumerated() {
            guard index < urlParts.count else { return nil }

            switch component {
            case let .constant(value):
                if urlParts[index] != value { return nil }
            case let .parameter(name):
                parameters[name] = urlParts[index]
            }
        }
        return parameters
    }

    /// Creates URLParser instance from pattern string
    /// - Parameter pattern: URL pattern string (e.g. "users/{id}/profile")
    /// - Returns: Configured URLParser instance
    static func build(pattern: String) -> URLParser {
        let parts = pattern.components(separatedBy: "/")
        let components = parts.map { part -> PatternComponent in
            if part.hasPrefix("{") && part.hasSuffix("}") {
                let name = String(part.dropFirst().dropLast())
                return .parameter(name)
            }
            return .constant(part)
        }
        return URLParser(components: components)
    }
}
