//
//  ActivateCode.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ActivateCode {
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

extension ActivateCode.Response {
    init(_ response: ActivateCodeDTO.Data) {
        self.init(
            accessToken: response.accessToken
        )
    }
}
