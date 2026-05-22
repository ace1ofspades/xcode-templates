//
//  Deeplink.swift
//  Navigator
//
//  Created by Yusuf Tekin on 3.10.2024.
//

import Foundation

/// Example deeplink implementation
public enum Deeplink {
    public enum ExamplePattern: URLPattern {
        case home
        case detail
        case slug

        public struct Parameters {
            public static let id = "id"
            public static let slug = "slug"
        }

        /// English route patterns
        public var enPattern: String {
            switch self {
            case .home: "home"
            case .detail: String(format: "detail/{%@}", Parameters.id)
            case .slug: String(format: "slug/{%@}", Parameters.slug)
            }
        }

        /// Turkish route patterns
        public var trPattern: String {
            switch self {
            case .home: "anasayfa"
            case .detail: String(format: "detay/{%@}", Parameters.id)
            case .slug: String(format: "slug/{%@}", Parameters.slug)
            }
        }

        /// Additional route patterns
        public var others: [String] {
            switch self {
            case .home: ["homepage", "main"]
            default: []
            }
        }
    }
}
