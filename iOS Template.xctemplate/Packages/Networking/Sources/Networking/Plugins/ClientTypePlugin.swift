//
//  ClientTypePlugin.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public struct ClientTypePlugin: PluginType {
    public init() {}

    public func prepare(_ request: URLRequest) -> URLRequest {
        guard let mutableRequest = (request as NSURLRequest).mutableCopy() as? NSMutableURLRequest else {
            return request
        }

        mutableRequest.setValue("ios", forHTTPHeaderField: "x-client-type")

        return mutableRequest as URLRequest
    }
}
