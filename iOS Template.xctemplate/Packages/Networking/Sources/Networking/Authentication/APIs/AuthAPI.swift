//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-03-04.
//

import Foundation

struct AuthAPI: RequestProviding {
    var baseURL: URL { BaseUrl.api.url }
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/login" }
    var bodyParameters: [String: Any]?

    init(request: AuthLoginDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
