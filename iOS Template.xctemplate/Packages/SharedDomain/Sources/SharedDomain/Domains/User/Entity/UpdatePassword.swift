//
//  UpdatePassword.swift
//  SharedDomain
//
//  Created by Yusuf Tekin on 18.03.2025.
//

import Foundation

public enum UpdatePassword {
    public struct Request {
        let newPassword: String?
        let oldPassword: String?

        public init(newPassword: String?, oldPassword: String?) {
            self.newPassword = newPassword
            self.oldPassword = oldPassword
        }
    }
}
