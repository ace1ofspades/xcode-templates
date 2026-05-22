//
//  File 2.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation
import Localization

public class MinLenghtRule: ValidationRule {
    let minLenght: Int
    public var errorMessage: String

    public init(
        minLenght: Int,
        errorMessage: String = String.empty
    ) {
        self.minLenght = minLenght
        self.errorMessage = errorMessage
    }

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return true }
        let trimmedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)
        if minLenght > trimmedValue.count {
            errorMessage = String(format: "En az '%@' karakter olmalıdır", minLenght.description)
            return false
        }
        return true
    }
}
