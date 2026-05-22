//
//  AuthLogin.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum AuthLogin {
    public struct Request {
        var email: String
        var password: String
        
        public init(email: String, password: String) {
            self.email = email
            self.password = password
        }
    }

    public struct Response {
        public var codeExpirationTime: Date
        public var sessionToken: String
    }
}

extension AuthLogin.Response {
    init(_ response: AuthLoginDTO.Data) {
        self.init(
            codeExpirationTime: Date(from: response.codeExpirationTime),
            sessionToken: response.sessionToken
        )
    }
}
