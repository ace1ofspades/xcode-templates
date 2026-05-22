//
//  PluginBuilder.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Authentication
import Foundation
import Localization

class PluginBuilder {
    static let shared = PluginBuilder()
    static func buildAllPlugins() -> [PluginType] {
        return [
            shared.clientTypePlugin,
            shared.authPlugin,
            shared.regionPlugin,
        ]
    }

    private let clientTypePlugin = ClientTypePlugin()

    private let authPlugin: AuthPlugin = AuthPlugin { Authentication.shared.token?.accessToken }

    private let regionPlugin: RegionPlugin = RegionPlugin {
        LanguageManager.shared.currentLanguage.code
    } countryClosure: {
        if #available(iOS 16, *) {
            Locale.current.region?.identifier
        } else {
            Locale.current.regionCode
        }
    }
}
