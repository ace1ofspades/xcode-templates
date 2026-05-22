//
//  BaseUrl.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import AppConfiguration
import Foundation

public enum BaseUrl: String {
    case api
    public var url: URL {
        let baseURLString: String = String(format: AppConfiguration.shared.environment.apiBaseURL, rawValue)
        return URL(string: baseURLString)!
    }

    static let webSocketURL = AppConfiguration.shared.environment.webSocketURL
    static let webURLHost = AppConfiguration.shared.environment.webURLHost
}
