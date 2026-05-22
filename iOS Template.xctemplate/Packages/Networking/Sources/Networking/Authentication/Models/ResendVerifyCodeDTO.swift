//
//  ResendVerifyCodeDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum ResendVerifyCodeDTO {
    struct Request: Encodable {
        let sessionToken: String

        enum CodingKeys: String, CodingKey {
            case sessionToken = "session_token"
        }
    }

    struct Response: Decodable {
        let data: Data
    }

    struct Data: Decodable {
        var codeExpirationTime: String

        enum CodingKeys: String, CodingKey {
            case codeExpirationTime = "code_expiration_time"
        }
    }
}

extension ResendVerifyCodeDTO.Request {
    init(_ request: ResendVerifyCode.Request) {
        self.init(
            sessionToken: request.sessionToken
        )
    }
}
