//
//  Register.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum Register {
    public struct Request {
        let email: String
        let firstName: String
        let lastName: String
        let password: String
        let subscribeToEmails: Bool
        
        public init(
            email: String,
            firstName: String,
            lastName: String,
            password: String,
            subscribeToEmails: Bool
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.password = password
            self.subscribeToEmails = subscribeToEmails
        }
    }

    public struct Response {
        public var codeExpirationTime: Date
        public var sessionToken: String
    }
}

extension Register.Response {
    init(_ response: RegisterDTO.Data) {
        self.init(
            codeExpirationTime: Date(from: response.codeExpirationTime),
            sessionToken: response.sessionToken
        )
    }
}
