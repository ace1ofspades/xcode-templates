//
//  ChangePasswordDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum ChangePasswordDTO {
    struct Request: Encodable {
        let sessionToken: String
        let newPassword: String

        enum CodingKeys: String, CodingKey {
            case sessionToken = "session_token"
            case newPassword = "new_password"
        }
    }
}

extension ChangePasswordDTO.Request {
    init(_ request: ChangePassword.Request) {
        self.init(
            sessionToken: request.sessionToken,
            newPassword: request.newPassword
        )
    }
}
