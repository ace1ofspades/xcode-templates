//
//  UpdateProfileAPI.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation
import Networking

struct UpdateProfileAPI: RequestProviding {
    var method: String { HTTPMethod.post.rawValue }
    var path: String { "Account/update_profile" }
    var bodyParameters: [String: Any]?
    var baseURL: URL { BaseUrl.api.url }

    init(request: UpdateProfileDTO.Request) {
        bodyParameters = request.asDictionary()
    }
}
