//
//  File.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation
import Localization

public class RegexpRule: ValidationRule {
    var pattern: String
    public var errorMessage: String

    public init(
        pattern: String,
        errorMessage: String = String.empty
    ) {
        self.pattern = pattern
        self.errorMessage = errorMessage
    }

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return true }
        let predicate = NSPredicate(format: "SELF MATCHES %@", pattern)
        if predicate.evaluate(with: value) == false {
            errorMessage = "Geçersiz format"
            return false
        }
        return true
    }
}
