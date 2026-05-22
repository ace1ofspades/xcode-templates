//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-02-28.
//

import Combine
import Foundation
import SwiftUI

public class ValidationManager: ObservableObject {
    public init() {}

    @Published public var validationResult: ValidationResult = .success
    public var onValidationChanged: ((ValidationResult) -> Void)?
    private var validationCancellable: AnyCancellable?

    public func setRules<T: Hashable>(for text: Published<T>.Publisher, rules: [ValidationRule]) {
        validationCancellable = text
            .debounce(for: 0.2, scheduler: RunLoop.main)
            .removeDuplicates()
            .map { inputValue in
                self.validateValue(inputValue, rules: rules)
            }
            .sink(receiveValue: { result in
                self.validationResult = result
                self.onValidationChanged?(result)
            })
    }

    public func setRules<T, Value: Hashable>(
        in model: Published<T>.Publisher,
        for keyPath: KeyPath<T, Value>,
        rules: [ValidationRule]
    ) {
        validationCancellable = model
            .debounce(for: 0.2, scheduler: RunLoop.main)
            .removeDuplicates(by: { $0[keyPath: keyPath] == $1[keyPath: keyPath] })
            .map { inputValue in
                self.validateValue(inputValue[keyPath: keyPath], rules: rules)
            }
            .sink(receiveValue: { result in
                self.validationResult = result
                self.onValidationChanged?(result)
            })
    }
    
    public func setOptionalRules<T, Value: Hashable>(
        in model: Published<T>.Publisher,
        for keyPath: KeyPath<T, Value?>,
        rules: [ValidationRule]
    ) {
        validationCancellable = model
            .debounce(for: 0.2, scheduler: RunLoop.main)
            .removeDuplicates(by: { $0[keyPath: keyPath] == $1[keyPath: keyPath] })
            .map { inputValue in
                self.validateValue(inputValue[keyPath: keyPath], rules: rules)
            }
            .sink(receiveValue: { result in
                self.validationResult = result
                self.onValidationChanged?(result)
            })
    }

    private func validateValue<T: Hashable>(_ value: T?, rules: [ValidationRule]) -> ValidationResult {
        for rule in rules {
            if !rule.validate(value) {
                return .failure(rule.errorMessage)
            }
        }
        return .success
    }

    public func isValidated() -> Bool {
        validationResult.isSuccess
    }
}
