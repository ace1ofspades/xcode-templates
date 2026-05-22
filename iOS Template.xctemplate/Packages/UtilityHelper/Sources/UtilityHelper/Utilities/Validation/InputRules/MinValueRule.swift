//
//  File.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation

public class MinValueRule: ValidationRule {
    let minValue: Double
    public var errorMessage: String

    public init(
        minValue: Double,
        errorMessage: String = String.empty
    ) {
        self.minValue = minValue
        self.errorMessage = errorMessage
    }

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let str = (value as? String)?.cleanNumber,
              let value = Double(str) else { return false }
        if minValue > value {
            return false
        }
        return true
    }
}
