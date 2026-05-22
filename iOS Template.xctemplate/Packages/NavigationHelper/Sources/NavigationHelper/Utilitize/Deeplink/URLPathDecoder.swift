//
//  URLPathDecoder.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import Foundation

/// URL path decoder for handling pattern-based routing
struct URLPathDecoder {
    /// Path segments that make up the pattern
    let segments: [Segment]

    /// Types of path segments
    enum Segment {
        /// Fixed string segment
        case constant(String)
        /// Variable parameter segment
        case parameter(name: String)

        /// Indicates if segment is a parameter
        var isParameter: Bool {
            switch self {
            case .parameter: return true
            case .constant: return false
            }
        }
    }

    /// Creates decoder from pattern string
    /// - Parameter pattern: URL pattern (e.g. "users/{id}/profile")
    init(_ pattern: String) {
        segments = pattern.components(separatedBy: "/").map { component in
            if component.hasPrefix("{") && component.hasSuffix("}") {
                let name = String(component.dropFirst().dropLast())
                return .parameter(name: name)
            }
            return .constant(component)
        }
    }

    /// Builds path string with provided parameters
    /// - Parameter parameters: Dictionary of parameter values
    /// - Returns: Formatted path string
    func path(with parameters: [String: String]) -> String {
        segments.map { segment -> String in
            switch segment {
            case let .constant(value):
                return value
            case let .parameter(name):
                return parameters[name] ?? ""
            }
        }.joined(separator: "/")
    }
}
