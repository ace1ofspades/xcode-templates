//
//  ForgetPasswordConfirmAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct ForgetPasswordConfirmAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/forget_password/code/confirm" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ForgetPasswordConfirmDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
