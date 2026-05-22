//
//  ForgetPasswordSend.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ForgetPasswordSend {
    public struct Request {
        var email: String
        
        public init(email: String) {
            self.email = email
        }
    }

    public struct Response {
        public var codeExpirationTime: Date
        public var sessionToken: String
    }
}

extension ForgetPasswordSend.Response {
    init(_ response: ForgetPasswordSendDTO.Data) {
        self.init(
            codeExpirationTime: Date(from: response.codeExpirationTime),
            sessionToken: response.sessionToken
        )
    }
}
