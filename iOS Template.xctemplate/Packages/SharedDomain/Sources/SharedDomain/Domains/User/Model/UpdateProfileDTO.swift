//
//  UpdateProfileDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum UpdateProfileDTO {
    struct Request: Encodable {
        let email: String
        let firstName: String
        let lastName: String

        enum CodingKeys: String, CodingKey {
            case email
            case firstName = "first_name"
            case lastName = "last_name"
        }
    }
}

extension UpdateProfileDTO.Request {
    init(_ request: UpdateProfile.Request) {
        self.init(
            email: request.email,
            firstName: request.firstName,
            lastName: request.lastName
        )
    }
}
