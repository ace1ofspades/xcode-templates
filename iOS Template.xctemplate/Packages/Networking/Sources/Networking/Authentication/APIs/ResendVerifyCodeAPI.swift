//
//  ResendVerifyCodeAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct ResendVerifyCodeAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String = "Account/resend_verification_code"
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ResendVerifyCodeDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
