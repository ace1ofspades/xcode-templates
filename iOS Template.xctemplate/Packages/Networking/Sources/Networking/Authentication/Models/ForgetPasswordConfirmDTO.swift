//
//  ForgetPasswordConfirmDTO.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

enum ForgetPasswordConfirmDTO {
    struct Request: Encodable {
        let sessionToken: String
        let resetCode: String

        enum CodingKeys: String, CodingKey {
            case sessionToken = "session_token"
            case resetCode = "reset_code"
        }
    }
}

extension ForgetPasswordConfirmDTO.Request {
    init(_ request: ForgetPasswordConfirm.Request) {
        self.init(
            sessionToken: request.sessionToken,
            resetCode: request.resetCode
        )
    }
}
