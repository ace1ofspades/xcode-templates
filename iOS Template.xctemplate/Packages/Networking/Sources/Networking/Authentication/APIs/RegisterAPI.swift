//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-03-04.
//

import Foundation

struct RegisterAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/register" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: RegisterDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
