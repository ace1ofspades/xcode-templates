//
//  GetAccountInfoDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum GetAccountInfoDTO {
    struct Response: Decodable {
        public var data: Data
    }

    struct Data: Decodable {
        var id: String
        var email: String
        var firstName: String?
        var lastName: String?
        var canUpdatePassword: Bool

        enum CodingKeys: String, CodingKey {
            case id, email
            case firstName = "first_name"
            case lastName = "last_name"
            case canUpdatePassword = "can_update_password"
        }
    }
}
