//
//  VerifyCodeAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct VerifyCodeAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String = "Account/verification_code"
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: VerifyCodeDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
