//
//  ExternalAuthDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum ExternalAuthDTO {
    struct Request: Encodable {
        var provider: String
        var idToken: String
        var firstName: String?
        var lastName: String?

        enum CodingKeys: String, CodingKey {
            case provider
            case idToken = "id_token"
            case firstName = "first_name"
            case lastName = "last_name"
        }
    }

    struct Response: Decodable {
        var data: Data
    }

    struct Data: Decodable {
        var token: String
    }
}

extension ExternalAuthDTO.Request {
    init(_ request: ExternalAuth.Request) {
        self.init(
            provider: request.provider.rawValue,
            idToken: request.idToken,
            firstName: request.firstName,
            lastName: request.lastName
        )
    }
}
