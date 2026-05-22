//
//  ResendActivateCodeAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct ResendActivateCodeAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String = "Account/resend_activation_code"
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ResendActivateCodeDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
