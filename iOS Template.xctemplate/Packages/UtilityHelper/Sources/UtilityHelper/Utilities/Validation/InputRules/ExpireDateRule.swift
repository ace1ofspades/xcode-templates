//
//  ExpireDateRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

public struct ExpireDateRule: ValidationRule {
    public var errorMessage: String = Localization.Error.invalidExpireDate

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return false }
        let datePattern = "^(0[1-9]|1[0-2]) / ([0-9]{2})$"
        let dateRegex = try? NSRegularExpression(pattern: datePattern)

        guard let regex = dateRegex,
              regex.firstMatch(in: value, range: NSRange(location: 0, length: value.count)) != nil else {
            return false
        }

        let components = value.components(separatedBy: " / ")
        guard components.count == 2,
              let month = Int(components[0]),
              let year = Int(components[1]) else {
            return false
        }

        let currentDate = Date()
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: currentDate) % 100
        let currentMonth = calendar.component(.month, from: currentDate)

        if year < currentYear || (year == currentYear && month < currentMonth) {
            return false
        }

        if year > currentYear + 10 {
            return false
        }

        return true
    }
}
