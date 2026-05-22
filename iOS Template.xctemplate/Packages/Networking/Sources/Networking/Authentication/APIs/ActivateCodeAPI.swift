//
//  ActivateCodeAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct ActivateCodeAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String = "Account/activation_code"
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ActivateCodeDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
