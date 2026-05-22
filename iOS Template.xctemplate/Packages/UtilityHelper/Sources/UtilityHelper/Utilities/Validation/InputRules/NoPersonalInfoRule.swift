//
//  NoPersonalInfoRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

public struct NoPersonalInfoRule: ValidationRule {
    public var errorMessage: String = Localization.Error.noPersonalInfoError
    var email: String
    var name: String
    
    public init(email: String, name: String) {
        self.email = email
        self.name = name
    }

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return true }
        let lowercaseValue = value.lowercased()
        let lowercaseEmail = email.lowercased()
        let lowercaseName = name.lowercased()

        if let atIndex = lowercaseEmail.firstIndex(of: "@") {
            let username = lowercaseEmail[..<atIndex]
            if username.count >= 3 && lowercaseValue.contains(username) {
                return false
            }
        }

        if lowercaseEmail.count >= 3 && lowercaseValue.contains(lowercaseEmail) {
            return false
        }

        let nameComponents = lowercaseName.components(separatedBy: " ")
        for component in nameComponents {
            if component.count >= 3 && lowercaseValue.contains(component) {
                return false
            }
        }

        return true
    }
}
