//
//  ActivateCodeDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum ActivateCodeDTO {
    struct Request: Encodable {
        var email: String
        var code: String
    }

    struct Response: Decodable {
        var data: Data
    }

    struct Data: Decodable {
        var accessToken: String

        enum CodingKeys: String, CodingKey {
            case accessToken = "access_token"
        }
    }
}

extension ActivateCodeDTO.Request {
    init(_ request: ActivateCode.Request) {
        self.init(
            email: request.email,
            code: request.code
        )
    }
}
