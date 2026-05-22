//
//  ForgetPasswordConfirm.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ForgetPasswordConfirm {
    public struct Request {
        let sessionToken: String
        let resetCode: String
        
        public init(sessionToken: String, resetCode: String) {
            self.sessionToken = sessionToken
            self.resetCode = resetCode
        }
    }
}
