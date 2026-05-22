//
//  ChangePassword.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum ChangePassword {
    public struct Request {
        let sessionToken: String
        let newPassword: String
        
        public init(sessionToken: String, newPassword: String) {
            self.sessionToken = sessionToken
            self.newPassword = newPassword
        }
    }
}
