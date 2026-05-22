//
//  Untitled.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 3.12.2024.
//

import AppConfiguration
import SwiftUI

extension URLQueryItem {
    init(_ key: String, value: Any) {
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

extension URL {
    /// Returns the host of the URL, supporting iOS 16's API changes.
    func getHost() -> String? {
        if #available(iOS 16.0, *) {
            return host()
        } else {
            return host
        }
    }

    /// Attempts to open the URL as a deep link if conditions are met.
    /// - Returns: `true` if the URL is successfully opened, `false` otherwise.
    public func canOpenAsDeeplink() -> Bool {
        // Check if the host matches the expected environment host.
        guard let currentHost = getHost(), currentHost == AppConfiguration.shared.environment.webURLHost else {
            debugPrint("URL host mismatch: \(getHost() ?? "nil") does not match expected host: \(AppConfiguration.shared.environment.webURLHost)")
            return false
        }

        // Attempt to convert the URL to a deep link scheme.
        guard let deepLinkURL = toDeepLink(), UIApplication.shared.canOpenURL(deepLinkURL) else {
            debugPrint("Cannot open modified URL as deep link: \(absoluteString)")
            return false
        }

        // Open the URL.
        UIApplication.shared.open(deepLinkURL)
        return true
    }

    /// Converts the URL to the application's deep link format.
    /// - Returns: A URL with the application's deep link scheme, or `nil` if conversion fails.
    private func toDeepLink() -> URL? {
        guard let urlScheme = Self.urlScheme else { return nil }
        let modifiedUrlString = absoluteString.replacingOccurrences(of: "https://", with: urlScheme)
        return URL(string: modifiedUrlString)
    }

    public static var urlScheme: String? {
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

public extension URL {
    func appending<T: Encodable>(_ model: T) -> URL? {
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: true) else {
            return nil
        }
        var queryItems = components.queryItems ?? []
        queryItems.append(contentsOf: Self.encode(from: model))
        components.queryItems = queryItems
        return components.url
    }

    private static func encode(from params: [String: Any]) -> [URLQueryItem] {
        var queryItems: [URLQueryItem] = []
        for i in params {
            if let array = i.value as? [Any] {
                array.forEach { value in
                    let query = URLQueryItem(i.key, value: value)
                    queryItems.append(query)
                }
            } else {
                let query = URLQueryItem(i.key, value: i.value)
                queryItems.append(query)
            }
        }
        return queryItems
    }

    private static func encode<T: Encodable>(from model: T) -> [URLQueryItem] {
        if let data = try? JSONEncoder().encode(model),
           let params = try? JSONSerialization.jsonObject(with: data, options: .fragmentsAllowed) as? [String: Any] {
            return encode(from: params)
        }
        return []
    }

    var firstPathComponent: String? {
        let components = pathComponents
        if components.count > 1 {
            return components[1]
        }
        return nil
    }

    func getComponent(byIndex index: Int) -> String? {
        guard pathComponents.count > index else { return nil }
        return pathComponents[index]
    }

    func nextComponents(in pathComponents: [String]) -> Bool {
        guard pathComponents.count > 0 else { return false }
        for i in 1 ... pathComponents.count {
            guard let component = getComponent(byIndex: i) else { return false }
            if pathComponents.contains(component) == false {
                return false
            }
        }
        return true
    }

    func firstComponent(in pathComponents: [String]) -> Bool {
        guard let component = firstPathComponent else { return false }
        return pathComponents.contains(component)
    }

    func lastComponent(in pathComponents: [String]) -> Bool {
        return pathComponents.contains(lastPathComponent)
    }

    func matches(patterns: [String]) -> [String: String]? {
        for pattern in patterns {
            let pathComponents = self.pathComponents.filter { $0 != "/" }
            let patternComponents = pattern.split(separator: "/").map({ String($0) })

            guard pathComponents.count == patternComponents.count else { continue }

            if let parameters = matchZip(pathComponents: pathComponents, patternComponents: patternComponents) {
                return parameters
            }
        }
        return nil
    }

    private func matchZip(pathComponents: [String], patternComponents: [String]) -> [String: String]? {
        var parameters: [String: String] = [:]
        for (pathComponent, patternComponent) in zip(pathComponents, patternComponents) {
            if patternComponent.hasPrefix("{") && patternComponent.hasSuffix("}") {
                let key = String(patternComponent.dropFirst().dropLast())
                parameters[key] = pathComponent
            } else if pathComponent != patternComponent {
                return nil
            }
        }
        return parameters
    }
}

public extension URL {
    func appending(items: [URLQueryItem]) -> URL? {
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: true) else {
            return nil
        }
        // Eski sürümlerdeki `queryItems` özelliği yerine, `query` özelliğini kullanıyoruz
        var queryItems = components.queryItems ?? []
        queryItems.append(contentsOf: items)
        components.queryItems = queryItems
        return components.url
    }

    func appending(_ query: [String: Any]?) -> URL? {
        guard let query else { return self }
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: true) else {
            return nil
        }
        var queryItems = components.queryItems ?? []
        queryItems.append(contentsOf: Self.encode(from: query))
        components.queryItems = queryItems
        return components.url
    }

    func decodedParams<T: Decodable>() -> T? {
        guard let dic: [String: Any] = queryParams() else { return nil }

        guard let data = try? JSONSerialization.data(withJSONObject: dic) else { return nil }
        guard let decoded = try? JSONDecoder().decode(T.self, from: data) else { return nil }

        return decoded
    }

    func stringParams() -> [String: [String]]? {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: true),
              let queryItems = components.queryItems else { return nil }

        let queryDictionary: [String: [String]] = queryItems.reduce(into: [String: [String]]()) { partial, item in
            if let value = item.value {
                if partial[item.name] != nil {
                    partial[item.name]?.append(value)
                } else {
                    partial[item.name] = [value]
                }
            }
        }

        return queryDictionary
    }

    func queryParams() -> [String: Any]? {
        guard let queryDictionary: [String: [String]] = stringParams() else { return nil }

        let dic = queryDictionary.reduce(into: [String: Any]()) { partialResult, item in
            if item.value.count > 1 {
                partialResult[item.key] = item.value
            } else {
                partialResult[item.key] = item.value.first
            }
        }

        return dic
    }
}
