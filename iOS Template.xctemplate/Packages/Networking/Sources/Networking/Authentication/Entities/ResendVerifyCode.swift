//
//  ResendVerifyCode.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ResendVerifyCode {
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

extension ResendVerifyCode.Response {
    init(_ response: ResendVerifyCodeDTO.Data) {
        self.init(
            codeExpirationTime: Date(from: response.codeExpirationTime)
        )
    }
}
