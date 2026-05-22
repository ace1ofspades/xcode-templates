//
//  ExternalProvider.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation
import Authentication

public enum ExternalAuth {
    public struct Request {
        var provider: Authentication.Provider
        var idToken: String
        var firstName: String?
        var lastName: String?

        public init(
            provider: Authentication.Provider,
            idToken: String,
            firstName: String?,
            lastName: String?
        ) {
            self.provider = provider
            self.idToken = idToken
            self.firstName = firstName
            self.lastName = lastName
        }
    }

    public struct Response {
        public var token: String
    }
}

extension ExternalAuth.Response {
    init(_ response: ExternalAuthDTO.Data) {
        self.init(token: response.token)
    }
}
