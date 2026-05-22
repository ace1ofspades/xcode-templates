//
//  URLPattern+Extensions.swift
//  Navigator
//
//  Created by Yusuf Tekin on 28.01.2025.
//

import UIKit

extension URLPattern {
    public func url(with query: [String: Any]? = nil, path: CVarArg? = nil) -> URL? {
        guard let scheme = Self.urlScheme else { return nil }
        guard let bundleIdentifier = Bundle.main.bundleIdentifier else { return nil }

        var urlComponents = URLComponents()
        urlComponents.scheme = scheme
        urlComponents.host = bundleIdentifier

        if let path {
            let pathString = getPath(path)
            urlComponents.path = pathString.hasPrefix("/") ? pathString : String(format: "/%@", pathString)
        } else {
            urlComponents.path = pattern.hasPrefix("/") ? pattern : String(format: "/%@", pattern)
        }

        if let queryItems = query?.map({ URLQueryItem($0.key, value: $0.value) }) {
            urlComponents.queryItems = queryItems
        }

        return urlComponents.url
    }

    public func open(with query: [String: Any]? = nil, path: CVarArg? = nil) {
        guard let url = url(with: query, path: path) else { return }
        UIApplication.shared.open(url)
    }

    public func getPath(_ arg: CVarArg? = nil) -> String {
        let pattern = "\\{[^}]*\\}" // Regular expression pattern
        guard let arg,
              let regex = try? NSRegularExpression(pattern: pattern) else { return self.pattern }

        let formatable = regex.stringByReplacingMatches(
            in: self.pattern,
            options: [],
            range: NSRange(location: 0, length: self.pattern.utf16.count),
            withTemplate: "%@"
        )
        if let arguments = arg as? [CVarArg] {
            return String(format: formatable, arguments: arguments)
        }
        return String(format: formatable, arg)
    }

    private static var urlScheme: String? {
        guard let infoDictionary = Bundle.main.infoDictionary else {
            return nil
        }
        guard let urlTypes = infoDictionary["CFBundleURLTypes"] as? [[String: Any]] else { return nil }
        for urlType in urlTypes {
            if let identifier = urlType["CFBundleURLName"] as? String,
               identifier == "app_scheme",
               let urlSchemes = urlType["CFBundleURLSchemes"] as? [String],
               let scheme = urlSchemes.first {
                return scheme
            }
        }

        return nil
    }
}

extension URLQueryItem {
    public init(_ key: String, value: Any) {
        if value is Bool, let value = value as? Bool {
            self.init(name: key, value: value.description)
        } else if value is String, let value = value as? String {
            self.init(name: key, value: value)
        } else if value is Int, let value = value as? Int {
            self.init(name: key, value: value.description)
        } else if value is Float, let value = value as? Float {
            self.init(name: key, value: value.description)
        } else if value is Double, let value = value as? Double {
            self.init(name: key, value: value.description)
        } else {
            self.init(name: key, value: nil)
        }
    }
}
