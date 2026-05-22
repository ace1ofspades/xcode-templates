//
//  File.swift
//
//
//  Created by Yusuf Tekin on 25.03.2024.
//

import Foundation
import Networking

struct GetAccountInfoAPI: RequestProviding {
    var baseURL: URL { BaseUrl.api.url }
    var method: String { HTTPMethod.get.rawValue }
    var path: String { "Account/detail" }

    init() {}
}
