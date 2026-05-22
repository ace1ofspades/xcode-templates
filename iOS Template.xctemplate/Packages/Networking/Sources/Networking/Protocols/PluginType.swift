//
//  PluginType.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public protocol PluginType: Sendable {
    func prepare(_ request: URLRequest) -> URLRequest
}
