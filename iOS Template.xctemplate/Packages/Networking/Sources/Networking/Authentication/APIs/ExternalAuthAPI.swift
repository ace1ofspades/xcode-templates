//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-04-25.
//

import Foundation

struct ExternalAuthAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/external_authorization" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ExternalAuthDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
