//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-06-11.
//

import Foundation
import Networking
import UtilityHelper

public struct User: Identifiable {
    public var id: String
    public var firstName: String
    public var lastName: String
    public var email: String
    public var canUpdatePassword: Bool

    public mutating func updateEmail(email: String) {
        self.email = email
    }
    
    public var fullName: String {
        return PersonNameComponentsFormatter().string(from: PersonNameComponents(givenName: firstName, familyName: lastName))
    }
}

extension User {
    init(_ response: GetAccountInfoDTO.Data) {
        self.init(
            id: response.id,
            firstName: response.firstName.orEmpty,
            lastName: response.lastName.orEmpty,
            email: response.email,
            canUpdatePassword: response.canUpdatePassword
        )
    }
}
