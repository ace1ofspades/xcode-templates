//
//  ResendActivateCode.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ResendActivateCode {
    public struct Request {
        let sessionToken: String
        
        public init(sessionToken: String) {
            self.sessionToken = sessionToken
        }
    }

    public struct Response {
        public var codeExpirationTime: Date
    }
}

extension ResendActivateCode.Response {
    init(_ response: ResendActivateCodeDTO.Data) {
        self.init(
            codeExpirationTime: Date(from: response.codeExpirationTime)
        )
    }
}
