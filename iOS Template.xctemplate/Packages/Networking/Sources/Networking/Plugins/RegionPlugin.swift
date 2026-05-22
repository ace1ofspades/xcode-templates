//
//  RegionPlugin.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation

public struct RegionPlugin: PluginType {
    public let languageClosure: () -> String?
    public let countryClosure: () -> String?

    private let defaultLang = "en"
    private let defaultCountry = "US"

    public init(
        languageClosure: @escaping () -> String?,
        countryClosure: @escaping () -> String?
    ) {
        self.languageClosure = languageClosure
        self.countryClosure = countryClosure
    }

    public func prepare(_ request: URLRequest) -> URLRequest {
        let mutableRequest = (request as NSURLRequest).mutableCopy() as? NSMutableURLRequest
        guard let mutableRequest else { return request }

        let language = languageClosure() ?? defaultLang
        let country = countryClosure() ?? defaultCountry

        mutableRequest.setValue(String(format: "%@-%@", language, country), forHTTPHeaderField: "Accept-Language")

        return mutableRequest as URLRequest
    }
}
