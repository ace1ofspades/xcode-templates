//
//  UpdatePasswordDTO.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation

enum UpdatePasswordDTO {
    struct Request: Encodable {
        let newPassword: String?
        let oldPassword: String?

        enum CodingKeys: String, CodingKey {
            case newPassword = "new_password"
            case oldPassword = "old_password"
        }
    }
}

extension UpdatePasswordDTO.Request {
    init(_ request: UpdatePassword.Request) {
        self.init(
            newPassword: request.newPassword,
            oldPassword: request.oldPassword
        )
    }
}
