//
//  VerifyCodeDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum VerifyCodeDTO {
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

extension VerifyCodeDTO.Request {
    init(_ request: VerifyCode.Request) {
        self.init(
            email: request.email,
            code: request.code
        )
    }
}
