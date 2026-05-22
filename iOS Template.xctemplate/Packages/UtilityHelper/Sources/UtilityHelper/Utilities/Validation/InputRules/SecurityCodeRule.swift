//
//  SecurityCodeRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

struct SecurityCodeRule: ValidationRule {
    var errorMessage: String = Localization.Error.invalidSecurityCode

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return false }
        guard value.allSatisfy({ $0.isNumber }) else {
            return false
        }
        return value.count >= 3 && value.count <= 4
    }
}
