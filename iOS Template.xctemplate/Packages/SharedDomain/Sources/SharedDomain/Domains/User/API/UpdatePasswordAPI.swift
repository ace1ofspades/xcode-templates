//
//  UpdatePasswordAPI.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation
import Networking

struct UpdatePasswordAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/update/change_password" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: UpdatePasswordDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
