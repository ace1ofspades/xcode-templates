//
//  NoSequentialNumbersRule.swift
//  UtilityHelper
//
//  Created by Yusuf Tekin on 19.03.2025.
//

import Foundation
import Localization

public struct NoSequentialNumbersRule: ValidationRule {
    public var errorMessage: String = Localization.Error.noSequentialNumbersError

    public init() {
    }
    
    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return true }
        let digits = "0123456789"
        let reversedDigits = String(digits.reversed())

        for i in 0 ..< (digits.count - 2) {
            let startIndex = digits.index(digits.startIndex, offsetBy: i)
            let endIndex = digits.index(startIndex, offsetBy: 3)
            let sequence = String(digits[startIndex ..< endIndex])

            if value.contains(sequence) {
                return false
            }
        }

        for i in 0 ..< (reversedDigits.count - 2) {
            let startIndex = reversedDigits.index(reversedDigits.startIndex, offsetBy: i)
            let endIndex = reversedDigits.index(startIndex, offsetBy: 3)
            let sequence = String(reversedDigits[startIndex ..< endIndex])

            if value.contains(sequence) {
                return false
            }
        }

        return true
    }
}
