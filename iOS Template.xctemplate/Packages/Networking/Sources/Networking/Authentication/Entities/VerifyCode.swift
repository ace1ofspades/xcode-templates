//
//  VerifyCode.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum VerifyCode {
    public struct Request {
        var email: String
        var code: String
        
        public init(email: String, code: String) {
            self.email = email
            self.code = code
        }
    }

    public struct Response {
        public var accessToken: String
    }
}

extension VerifyCode.Response {
    init(_ response: VerifyCodeDTO.Data) {
        self.init(
            accessToken: response.accessToken
        )
    }
}
