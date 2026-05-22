//
//  File.swift
//
//
//  Created by Yusuf Tekin on 10.06.2024.
//

import Foundation
import Localization

public class AllowedCharRule: ValidationRule {
    var charset: CharacterSet
    public var errorMessage: String

    public init(
        charset: CharacterSet,
        errorMessage: String = String.empty
    ) {
        self.charset = charset
        self.errorMessage = errorMessage
    }

    func findInvalidCharacters(in text: String, allowedCharacterSet: CharacterSet) -> String? {
        let invalidCharacters = text.unicodeScalars.filter { !allowedCharacterSet.contains($0) }

        if !invalidCharacters.isEmpty {
            let invalidString = String(String.UnicodeScalarView(invalidCharacters))
            return String(format: "Bu karakterleri kullanamazsınız: %@", invalidString)
        }

        return nil
    }

    public func validate<T>(_ value: T?) -> Bool where T: Hashable {
        guard let value = value as? String else { return true }
        if let error = findInvalidCharacters(in: value, allowedCharacterSet: charset) {
            errorMessage = error
            return false
        }
        return true
    }
}
