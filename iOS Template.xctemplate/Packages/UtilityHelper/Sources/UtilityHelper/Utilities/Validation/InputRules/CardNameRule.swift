//
//  CardNameRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

struct CardNameRule: ValidationRule {
    var errorMessage: String = Localization.Error.invalidCardName

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return false }
        let trimmedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedValue.isEmpty else {
            return false
        }

        let nameParts = trimmedValue.components(separatedBy: .whitespaces).filter { !$0.isEmpty }
        guard nameParts.count >= 2 else {
            return false
        }

        for part in nameParts {
            if part.count < 2 || !part.allSatisfy({ $0.isLetter }) {
                return false
            }
        }

        return true
    }
}
