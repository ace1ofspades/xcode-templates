//
//  UpdateProfile.swift
//  Networking
//
//  Created by Yusuf Tekin on 10.03.2025.
//

import Foundation

public enum UpdateProfile {
    public struct Request {
        let email: String
        let firstName: String
        let lastName: String

        public init(email: String, firstName: String, lastName: String) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
