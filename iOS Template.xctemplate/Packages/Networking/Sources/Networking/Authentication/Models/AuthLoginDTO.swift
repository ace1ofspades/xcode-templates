//
//  AuthLoginDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum AuthLoginDTO {
    struct Request: Encodable {
        var email: String
        var password: String
    }

    struct Response: Decodable {
        var data: Data
    }

    struct Data: Decodable {
        var codeExpirationTime: String
        var sessionToken: String

        enum CodingKeys: String, CodingKey {
            case codeExpirationTime = "code_expiration_time"
            case sessionToken = "session_token"
        }
    }
}

extension AuthLoginDTO.Request {
    init(_ request: AuthLogin.Request) {
        self.init(
            email: request.email,
            password: request.password
        )
    }
}
