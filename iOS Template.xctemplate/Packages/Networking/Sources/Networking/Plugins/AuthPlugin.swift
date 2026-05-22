//
//  AuthPlugin.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public struct AuthPlugin: PluginType {
    public let tokenClosure: () -> String?

    public init(tokenClosure: @escaping () -> String?) {
        self.tokenClosure = tokenClosure
    }

    public func prepare(_ request: URLRequest) -> URLRequest {
        guard let mutableRequest = (request as NSURLRequest).mutableCopy() as? NSMutableURLRequest else {
            return request
        }

        if let token = tokenClosure() {
            mutableRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        return mutableRequest as URLRequest
    }
}
