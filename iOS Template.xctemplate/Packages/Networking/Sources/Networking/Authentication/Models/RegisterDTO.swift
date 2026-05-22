//
//  RegisterDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum RegisterDTO {
    struct Request: Encodable {
        let email: String
        let firstName: String
        let lastName: String
        let password: String
        let subscribeToEmails: Bool

        enum CodingKeys: String, CodingKey {
            case email, password
            case firstName = "first_name"
            case lastName = "last_name"
            case subscribeToEmails = "subscribe_to_emails"
        }
    }

    struct Response: Decodable {
        let data: Data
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

extension RegisterDTO.Request {
    init(_ request: Register.Request) {
        self.init(
            email: request.email,
            firstName: request.firstName,
            lastName: request.lastName,
            password: request.password,
            subscribeToEmails: request.subscribeToEmails
        )
    }
}
