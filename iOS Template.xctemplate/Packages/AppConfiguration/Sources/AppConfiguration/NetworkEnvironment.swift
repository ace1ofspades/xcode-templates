//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-06-12.
//

import Foundation
import UIKit

public enum PresetEnvironments: String {
    case production
    case stage
}

public class EnvironmentModel: Codable {
    public var name: String = "stage"
    public let webURLHost: String
    public let apiBaseURL: String
    public let webSocketURL: String
    public var cdnUrl: String
}

public struct NetworkEnvironment {
    public static var environment: EnvironmentModel {
        set {
            UserDefaults.standard.saveEnvironment(newValue)
        }

        get { return AppConfiguration.shared.environment }
    }

    private init() {}

    public static func constructApiURL(_ path: String) -> URL {
        return URL(string: environment.apiBaseURL)!.appendingPathComponent(path)
    }

    public static func constructImageURL(_ path: String) -> URL? {
        if path.hasPrefix("https://"),
           let encodedPath = path.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let url = URL(string: encodedPath) {
            return url
        }
        let cdnUrl = AppConfiguration.shared.environment.cdnUrl
        return URL(string: cdnUrl)?.appendingPathComponent(path)
    }
}
