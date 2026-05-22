//
//  ChangePasswordAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

struct ChangePasswordAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/change_password" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: ChangePasswordDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
